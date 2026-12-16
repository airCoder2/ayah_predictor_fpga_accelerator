// The MLP of a block: fc1 (pics/MLP1.png) and fc2 (pics/MLP2.png).
//
// Both are Y = X * W^T + b with W stored [output][input]. A 147456 byte part of W (some of its output
// columns) stays in the input BRAM while every 64 row group of X goes through the MACs, one row per filter.
//   fc1: X 1500 x 384,  W 1536 x 384, 4 parts of 384 columns, int8 output,  96 tiles of 64 x 384
//   fc2: X 1500 x 1536, W 384 x 1536, 4 parts of 96 columns,  int32 output, 96 tiles of 64 x 96
//
// The biases are per output column and the hardware's are per row, so software handles them, one row of a
// tile at a time while later tiles compute.
//   fc1: ReLU comes after the bias, so the hardware does neither: it requantizes to zero point 0 with a step
//        `step` times coarser (so large values do not saturate, see fc1Step). Software does
//        out = ReLU(step * hw + scaled bias) - 128. Not bit exact: off by at most step / 2.
//   fc2: int32 from the hardware, so adding the bias is exact. Then the second residual add.

#include <algorithm>
#include <cmath>

#include "EncoderFront.h"
#include "Layers.h"
#include "Tiling.h"

namespace ML {
namespace {

constexpr std::size_t ROWS = MlpRows;
constexpr std::size_t MACS = Accel::NUM_MACS;
constexpr std::size_t ROW_TILES = (ROWS + MACS - 1) / MACS;
constexpr std::size_t SMALL = 384, LARGE = 1536;
constexpr std::size_t PARTS = LARGE / SMALL;

// The MACs get the rows of X starting at `first`
Dma::Ticket loadRows(const DmaBuffer<std::int8_t>& x, std::size_t inputs, std::size_t first) {
    Dma::Ticket last = 0;
    for (std::size_t mac = 0; mac < std::min(MACS, ROWS - first); mac++)
        last = Dma::start(Accel::filterAddr(mac), Dma::address(&x[(first + mac) * inputs]), inputs);
    return last;
}

// X * W^T on the accelerator. `ctrl` chooses the output type T. `software` is told about finished tiles
template <typename T>
void matmul(const DmaBuffer<std::int8_t>& x, std::size_t inputs, const DmaBuffer<std::int8_t>& weights,
            std::size_t outputs, std::uint32_t ctrl, std::vector<T>& output, MlpSoftware* software) {
    const std::size_t width = outputs / PARTS;  // output columns of one part of W
    const std::size_t partBytes = width * inputs;
    DmaBuffer<T> staging(MACS * width);
    std::size_t pendingPart = 0, pendingGroup = 0, finished = 0;
    bool havePending = false;

    Accel::holdIdle();
    Accel::write(Accel::CTRL, ctrl);
    for (std::size_t mac = 0; mac < MACS; mac++) Accel::setBias(mac, 0);
    Dma::Ticket rowsLoaded = loadRows(x, inputs, 0);

    const auto readTile = [&] {
        return Dma::start(Dma::address(staging.data()), Accel::OUTPUT_ADDR, MACS * width * sizeof(T));
    };
    // puts the pending tile, once read, into the output
    const auto collect = [&](Dma::Ticket ticket) {
        Dma::wait(ticket, software);
        const std::size_t first = pendingGroup * MACS;
        for (std::size_t mac = 0; mac < std::min(MACS, ROWS - first); mac++)
            std::memcpy(&output[(first + mac) * outputs + pendingPart * width], &staging[mac * width],
                        width * sizeof(T));
        finished++;
        if (software != nullptr) software->tilesReady(finished);
    };

    for (std::size_t part = 0; part < PARTS; part++) {
        // the input BRAM is only reachable while the accelerator is idle
        waitForTile(software);
        Dma::wait(Dma::start(Accel::INPUT_ADDR, Dma::address(&weights[part * partBytes]), partBytes), software);

        for (std::size_t group = 0; group < ROW_TILES; group++) {
            waitForTile(software);
            Dma::wait(rowsLoaded, software);
            ctrl ^= Accel::CTRL_INVERT_FILTER_BANKS;
            if (havePending) ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
            Accel::write(Accel::CTRL, ctrl);

            Accel::TileConfig config;
            config.filterW = inputs;
            config.filterH = 1;
            config.outputW = width;
            config.inputEndDiffFw = 1;  // the next row of W follows directly
            config.inputEndDiffFh = 1;
            config.outputElementsPerChannel = width;
            config.initialInputOffset = 0;
            Accel::configureTile(config);
            Accel::startTile();

            // while this tile computes: read the previous output and load the next rows
            const Dma::Ticket outputRead = havePending ? readTile() : 0;
            if (group + 1 < ROW_TILES || part + 1 < PARTS)
                rowsLoaded = loadRows(x, inputs, (group + 1) % ROW_TILES * MACS);
            if (havePending) collect(outputRead);
            pendingPart = part, pendingGroup = group;
            havePending = true;
        }
    }

    waitForTile(software);
    ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
    Accel::write(Accel::CTRL, ctrl | Accel::CTRL_LAYER_DONE);
    collect(readTile());
}

}  // namespace

bool MlpSoftware::step() {
    if (nextTile >= ready) return false;
    // tiles finish part by part, and row group by row group within a part
    const std::size_t part = nextTile / ROW_TILES, first = nextTile % ROW_TILES * MACS;
    processRow(first + nextRow, part);
    if (++nextRow == std::min(MACS, ROWS - first)) {
        nextRow = 0;
        nextTile++;
    }
    return true;
}

Fc1Software::Fc1Software(std::vector<std::int8_t>& output, const std::vector<std::int32_t>& biases, double multiplier)
    : output(output), step_(fc1Step(biases, multiplier)) {
    for (std::size_t c = 0; c < LARGE; c++) offset[c] = static_cast<int>(std::nearbyint(biases[c] * multiplier));
}

void Fc1Software::processRow(std::size_t row, std::size_t part) {
    std::int8_t* y = &output[row * LARGE + part * SMALL];
    const int* bias = &offset[part * SMALL];
    for (std::size_t c = 0; c < SMALL; c++) {
        const int value = std::max(0, y[c] * step_ + bias[c]);        // ReLU
        y[c] = static_cast<std::int8_t>(std::min(127, value - 128));  // zero point of fc2's input
    }
}

void Fc2Software::processRow(std::size_t row, std::size_t part) {
    constexpr std::size_t WIDTH = SMALL / PARTS;
    for (std::size_t c = part * WIDTH; c < (part + 1) * WIDTH; c++) {
        std::int32_t& y = output[row * SMALL + c];
        y += biases[c];
        residual[row * SMALL + c] = previous[row * SMALL + c] + static_cast<float>(y * inverseScale);
    }
    // the last quarter of the columns completes the row
    if (part == PARTS - 1 && normWeight != nullptr)
        layerNorm(&residual[row * SMALL], normWeight->data(), normBias->data(), &normed[row * SMALL]);
}

bool runFc1(const DmaBuffer<std::int8_t>& input, const DmaBuffer<std::int8_t>& weights, double multiplier, int step,
            std::vector<std::int8_t>& output, Fc1Software* software) {
    Accel::setRequantization(static_cast<std::uint32_t>(std::llround(multiplier / step * 4294967296.0)), 0);
    matmul(input, SMALL, weights, LARGE, Accel::CTRL_TIMER_START, output, software);
    return true;
}

bool runFc2(const DmaBuffer<std::int8_t>& input, const DmaBuffer<std::int8_t>& weights,
            std::vector<std::int32_t>& output, Fc2Software* software) {
    matmul(input, LARGE, weights, SMALL, Accel::CTRL_SKIP_REQUANT | Accel::CTRL_TIMER_START, output, software);
    return true;
}

}  // namespace ML
