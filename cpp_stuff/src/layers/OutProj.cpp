// out_proj, then the residual add and the second LayerNorm (pics/outProj.png).
//
// Y = X * W^T + b: X is the int8 joined attention output (1500 x 384), W is 384 x 384 stored [output][input].
// W stays in the input BRAM and each MAC holds one row of X as its 1 x 384 filter. The output is int32, so
// a 64 row group is two 64 x 192 tiles (the last group has 28 rows), 48 tiles in all.
// The biases are per output column and the hardware's are per row, so software adds them (exact in int32).
// Then, per row and while later tiles compute: residual = positional embedding output + y / (S_w * S_in),
// and LayerNorm of that.

#include <algorithm>

#include "EncoderFront.h"
#include "Layers.h"
#include "Tiling.h"

namespace ML {
namespace {

constexpr std::size_t ROWS = OutProjData::ROWS;
constexpr std::size_t N = OutProjData::FEATURES;
constexpr std::size_t MACS = Accel::NUM_MACS;
constexpr std::size_t TILE_W = 192;
constexpr std::size_t HALVES = N / TILE_W;
constexpr std::size_t ROW_TILES = (ROWS + MACS - 1) / MACS;

static_assert(N * N <= Accel::INPUT_BYTES, "weight matrix does not fit in the input BRAM");
static_assert(MACS * TILE_W * sizeof(std::int32_t) <= Accel::OUTPUT_BYTES, "output tile does not fit in one bank");
static_assert(N == CHANNELS, "LayerNorm works on rows of this length");

// The MACs get the rows of X starting at `first`
Dma::Ticket loadRows(const DmaBuffer<std::int8_t>& x, std::size_t first) {
    Dma::Ticket last = 0;
    for (std::size_t mac = 0; mac < std::min(MACS, ROWS - first); mac++)
        last = Dma::start(Accel::filterAddr(mac), Dma::address(&x[(first + mac) * N]), N);
    return last;
}

}  // namespace

bool ResidualNorm::step() {
    if (next >= ready) return false;
    std::int32_t* y = &output[next * N];
    float* sum = &residual[next * N];
    for (std::size_t c = 0; c < N; c++) {
        y[c] += biases[c];
        sum[c] = previous[next * N + c] + static_cast<float>(y[c] * inverseScale);
    }
    layerNorm(sum, weight.data(), bias.data(), &normed[next * N]);
    next++;
    return true;
}

bool runOutProj(const OutProjData& data, std::vector<std::int32_t>& output, ResidualNorm* software) {
    DmaBuffer<std::int32_t> staging(MACS * TILE_W);
    std::uint32_t ctrl = Accel::CTRL_SKIP_REQUANT | Accel::CTRL_TIMER_START;
    OutputTile pending{};  // batch is the row group here
    bool havePending = false;

    Accel::holdIdle();
    Accel::write(Accel::CTRL, ctrl);
    for (std::size_t mac = 0; mac < MACS; mac++) Accel::setBias(mac, 0);
    Dma::copy(Accel::INPUT_ADDR, Dma::address(data.weights.data()), N * N);
    Dma::Ticket rowsLoaded = loadRows(data.input, 0);

    const auto readTile = [&] {
        return Dma::start(Dma::address(staging.data()), Accel::OUTPUT_ADDR, MACS * TILE_W * sizeof(std::int32_t));
    };
    // puts the pending tile, once read, into the output
    const auto collect = [&](Dma::Ticket ticket) {
        Dma::wait(ticket, software);
        const std::size_t first = pending.batch * MACS;
        const std::size_t rows = std::min(MACS, ROWS - first);
        for (std::size_t mac = 0; mac < rows; mac++)
            std::memcpy(&output[(first + mac) * N + pending.column], &staging[mac * TILE_W],
                        TILE_W * sizeof(std::int32_t));
        // the right half completes the rows
        if (software != nullptr && pending.column + TILE_W == N) software->rowsReady(first + rows);
    };

    for (std::size_t group = 0; group < ROW_TILES; group++) {
        for (std::size_t half = 0; half < HALVES; half++) {
            waitForTile(software);
            if (half == 0) {
                Dma::wait(rowsLoaded, software);
                ctrl ^= Accel::CTRL_INVERT_FILTER_BANKS;
            }
            if (havePending) ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
            Accel::write(Accel::CTRL, ctrl);

            Accel::TileConfig config;
            config.filterW = N;
            config.filterH = 1;
            config.outputW = TILE_W;
            config.inputEndDiffFw = 1;  // the next row of W follows directly
            config.inputEndDiffFh = 1;
            config.outputElementsPerChannel = TILE_W;
            config.initialInputOffset = half * TILE_W * N;
            Accel::configureTile(config);
            Accel::startTile();

            // while this tile computes: read the previous output and load the next rows
            const Dma::Ticket outputRead = havePending ? readTile() : 0;
            if (half == 0 && group + 1 < ROW_TILES) rowsLoaded = loadRows(data.input, (group + 1) * MACS);
            if (havePending) collect(outputRead);
            pending = {group, half * TILE_W, TILE_W};
            havePending = true;
        }
    }

    waitForTile(software);
    ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
    Accel::write(Accel::CTRL, ctrl | Accel::CTRL_LAYER_DONE);
    collect(readTile());
    return true;
}

}  // namespace ML
