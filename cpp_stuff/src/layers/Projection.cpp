// q_proj / k_proj / v_proj: Y = X * W^T + b, X is 1500 x 384, W is 384 x 384 stored [output][input], no ReLU.
// (pics/kqv_proj.png)
//
// W stays in the input BRAM. Each MAC holds one row of X as its 1 x 384 filter, so a filter sliding down W
// gives that row of Y. A tile is 64 rows; the last one has 28, the other MACs' results are never read.
//
// q_proj and v_proj have one bias per output column, but the hardware only has one per MAC (= per row).
// So the hardware requantizes without the bias and software adds the scaled bias to the int8 result while
// the next tile computes. This is not bit exact: the two roundings differ by 1 for about a quarter of the
// values, and a result the hardware already saturated can be off by more (rare).

#include <algorithm>
#include <cmath>

#include "Layers.h"
#include "Tiling.h"

namespace ML {
namespace {

constexpr std::size_t ROWS = ProjectionData::ROWS;
constexpr std::size_t N = ProjectionData::FEATURES;
constexpr std::size_t MACS = Accel::NUM_MACS;
constexpr std::size_t ROW_TILES = (ROWS + MACS - 1) / MACS;

static_assert(N * N <= Accel::INPUT_BYTES, "weight matrix does not fit in the input BRAM");
static_assert(N <= Accel::FILTER_SLOT_BYTES, "row does not fit in a filter slot");
static_assert(MACS * N <= Accel::OUTPUT_BYTES, "output tile does not fit in one bank");

// Adds the scaled bias to the rows that have been read back, one row per step
class BiasAdder : public Background {
   public:
    BiasAdder(const std::vector<std::int32_t>& biases, double multiplier, std::vector<std::int8_t>& output)
        : output(output) {
        for (std::size_t c = 0; c < N; c++)
            offset[c] = static_cast<std::int16_t>(std::nearbyint(biases[c] * multiplier));
    }

    void rowsReady(std::size_t rows) { ready = rows; }

    bool step() override {
        if (next >= ready) return false;
        std::int8_t* row = &output[next * N];
        for (std::size_t c = 0; c < N; c++) {
            const int value = row[c] + offset[c];
            row[c] = static_cast<std::int8_t>(std::max(-128, std::min(127, value)));
        }
        next++;
        return true;
    }

   private:
    std::int16_t offset[N];
    std::vector<std::int8_t>& output;
    std::size_t ready = 0, next = 0;
};

// The first `rows` MACs get the rows of X starting at `first`
Dma::Ticket loadRows(const DmaBuffer<std::int8_t>& x, std::size_t first, std::size_t rows) {
    Dma::Ticket last = 0;
    for (std::size_t mac = 0; mac < rows; mac++)
        last = Dma::start(Accel::filterAddr(mac), Dma::address(&x[(first + mac) * N]), N);
    return last;
}

}  // namespace

bool runProjection(const ProjectionData& data, std::vector<std::int8_t>& output) {
    BiasAdder adder(data.biases.empty() ? std::vector<std::int32_t>(N, 0) : data.biases, data.multiplier, output);
    BiasAdder* background = data.biases.empty() ? nullptr : &adder;

    DmaBuffer<std::int8_t> staging(MACS * N);
    std::uint32_t ctrl = Accel::CTRL_TIMER_START;
    std::size_t pending = 0;  // row tile still to be read out of BRAM
    bool havePending = false;

    Accel::holdIdle();
    Accel::write(Accel::CTRL, ctrl);
    Accel::setRequantization(static_cast<std::uint32_t>(std::llround(data.multiplier * 4294967296.0)), 0);
    for (std::size_t mac = 0; mac < MACS; mac++) Accel::setBias(mac, 0);

    // W stays for the whole projection
    Dma::copy(Accel::INPUT_ADDR, Dma::address(data.weights.data()), N * N);
    Dma::Ticket rowsLoaded = loadRows(data.input, 0, MACS);

    // waits for the read of the pending tile and puts it in the output
    const auto collect = [&](Dma::Ticket ticket) {
        Dma::wait(ticket, background);
        const std::size_t first = pending * MACS;
        const std::size_t rows = std::min(MACS, ROWS - first);
        std::memcpy(&output[first * N], staging.data(), rows * N);
        if (background != nullptr) background->rowsReady(first + rows);
    };
    const auto readTile = [&] { return Dma::start(Dma::address(staging.data()), Accel::OUTPUT_ADDR, MACS * N); };

    for (std::size_t tile = 0; tile < ROW_TILES; tile++) {
        waitForTile(background);
        Dma::wait(rowsLoaded, background);
        ctrl ^= Accel::CTRL_INVERT_FILTER_BANKS;
        if (havePending) ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
        Accel::write(Accel::CTRL, ctrl);

        Accel::TileConfig config;
        config.filterW = N;
        config.filterH = 1;
        config.outputW = N;
        config.inputEndDiffFw = 1;  // the next row of W follows directly
        config.inputEndDiffFh = 1;
        config.outputElementsPerChannel = N;
        config.initialInputOffset = 0;
        Accel::configureTile(config);
        Accel::startTile();

        // while this tile computes: read the previous output and load the next rows
        const Dma::Ticket outputRead = havePending ? readTile() : 0;
        if (tile + 1 < ROW_TILES) {
            const std::size_t next = (tile + 1) * MACS;
            rowsLoaded = loadRows(data.input, next, std::min(MACS, ROWS - next));
        }
        if (havePending) collect(outputRead);
        pending = tile;
        havePending = true;
    }

    waitForTile(background);
    ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
    Accel::write(Accel::CTRL, ctrl | Accel::CTRL_LAYER_DONE);
    collect(readTile());
    while (adder.step()) {}
    return true;
}

}  // namespace ML
