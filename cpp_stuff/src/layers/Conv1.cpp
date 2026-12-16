// conv1: 80 x 3000 input (one channel), 384 filters of 80 x 3, padding 1, ReLU, requantized to int8.
//
// The padded input (80 x 3002) is split into two input tiles with 2 columns of overlap:
//   input tile 0: padded columns    0..1537 -> output columns    0..1535
//   input tile 1: padded columns 1536..3001 -> output columns 1536..2999
// Each input tile runs 6 filter batches (64 MACs) x 2 column tiles (768, then 768 or 696), so 24 output tiles.

#include <algorithm>
#include <cmath>
#include <cstring>
#include <stdexcept>

#include "../Utils.h"
#include "../hw/Accelerator.h"
#include "../hw/Dma.h"
#include "Layers.h"
#include "scales.h"

namespace ML {
namespace {

constexpr std::size_t H = Conv1Data::IN_H;
constexpr std::size_t W = Conv1Data::IN_W;
constexpr std::size_t KW = Conv1Data::FILTER_W;
constexpr std::size_t FILTER_BYTES = Conv1Data::FILTER_H * KW;

constexpr std::size_t MACS = Accel::NUM_MACS;
constexpr std::size_t BATCHES = Conv1Data::FILTERS / MACS;
constexpr std::size_t INPUT_TILES = 2;
constexpr std::size_t COLUMN_TILES = 2;                       // output tiles per input tile and filter batch
constexpr std::size_t TILE_W = 768;                           // output columns of a full tile
constexpr std::size_t TILE_STRIDE = TILE_W * COLUMN_TILES;    // output columns per input tile

static_assert(H * (TILE_STRIDE + KW - 1) <= Accel::INPUT_BYTES, "input tile does not fit");
static_assert(MACS * TILE_W <= Accel::OUTPUT_BYTES, "output tile does not fit");
static_assert(FILTER_BYTES <= Accel::FILTER_SLOT_BYTES, "filter does not fit");

// A finished output tile that still has to be read out of BRAM
struct OutputTile {
    std::size_t batch, column, width;
};

// Cuts `width` columns starting at padded column `first` out of the input, padding with the input zero point
std::vector<std::int8_t> buildInputTile(const std::vector<std::int8_t>& input, std::size_t first, std::size_t width) {
    std::vector<std::int8_t> tile(H * width, SZ_VALS[0]);
    const std::size_t begin = std::max<std::size_t>(first, 1);  // padded column 0 is padding
    const std::size_t end = std::min(first + width, W + 1);     // so is padded column W + 1
    for (std::size_t row = 0; row < H; row++)
        std::memcpy(&tile[row * width + (begin - first)], &input[row * W + (begin - 1)], end - begin);
    return tile;
}

// Goes to the filter bank the accelerator is not using
void loadFilters(const Conv1Data& data, std::size_t batch) {
    for (std::size_t mac = 0; mac < MACS; mac++) {
        const std::int8_t* filter = &data.weights[(batch * MACS + mac) * FILTER_BYTES];
        Dma::copy(Accel::filterAddr(mac), Dma::address(filter), FILTER_BYTES);
    }
}

// Reads a tile (MACS rows of tile.width) and places it in the FILTERS x W output
void readOutputTile(const OutputTile& tile, std::vector<std::int8_t>& staging, std::vector<std::int8_t>& output) {
    Dma::copy(Dma::address(staging.data()), Accel::OUTPUT_ADDR, MACS * tile.width);
    for (std::size_t mac = 0; mac < MACS; mac++)
        std::memcpy(&output[(tile.batch * MACS + mac) * W + tile.column], &staging[mac * tile.width], tile.width);
}

void waitForTile() {
    Timer timer("tile");
    timer.start();
    while (!Accel::read(Accel::CONV_IDLE)) {
        timer.stop();
        if (timer.milliseconds > 1000) throw std::runtime_error("conv1: accelerator never became idle");
    }
}

}  // namespace

bool runConv1(const Conv1Data& data, std::vector<std::int8_t>& output) {
    // q_scale = M * 2^32 with M = S_out / (S_w * S_in). The next layer's input scale and zero point are the output's
    const double multiplier = SI_VALS[1] / (SW_VALS[0] * SI_VALS[0]);
    const auto qScale = static_cast<std::uint32_t>(std::llround(multiplier * 4294967296.0));

    std::vector<std::int8_t> staging(MACS * TILE_W);
    std::uint32_t ctrl = Accel::CTRL_RELU | Accel::CTRL_TIMER_START;
    OutputTile pending{};
    bool havePending = false;

    Accel::holdIdle();
    Accel::write(Accel::CTRL, ctrl);
    Accel::setRequantization(qScale, SZ_VALS[1]);

    for (std::size_t inputTile = 0; inputTile < INPUT_TILES; inputTile++) {
        const std::size_t firstColumn = inputTile * TILE_STRIDE;
        const std::size_t outputColumns = std::min(TILE_STRIDE, W - firstColumn);
        const std::size_t inputW = outputColumns + KW - 1;
        const std::vector<std::int8_t> input = buildInputTile(data.input, firstColumn, inputW);

        // the input BRAM is only reachable while the accelerator is idle
        waitForTile();
        Dma::copy(Accel::INPUT_ADDR, Dma::address(input.data()), input.size());
        if (inputTile == 0) loadFilters(data, 0);

        for (std::size_t batch = 0; batch < BATCHES; batch++) {
            for (std::size_t column = 0; column < COLUMN_TILES; column++) {
                const std::size_t offset = column * TILE_W;
                const std::size_t width = std::min(TILE_W, outputColumns - offset);

                waitForTile();
                if (column == 0) ctrl ^= Accel::CTRL_INVERT_FILTER_BANKS;  // use the filters just loaded
                if (havePending) ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;  // hand the finished output to DMA
                Accel::write(Accel::CTRL, ctrl);

                Accel::TileConfig config;
                config.filterW = KW;
                config.filterH = Conv1Data::FILTER_H;
                config.outputW = width;
                config.inputEndDiffFw = static_cast<std::int32_t>(inputW - KW + 1);
                config.inputEndDiffFh = -static_cast<std::int32_t>(inputW * (Conv1Data::FILTER_H - 1) + 1);
                config.outputElementsPerChannel = width;
                config.initialInputOffset = offset;
                Accel::configureTile(config);

                if (column == 0) {
                    for (std::size_t mac = 0; mac < MACS; mac++)
                        Accel::setBias(mac, data.biases[batch * MACS + mac]);
                }
                Accel::startTile();

                // while this tile computes: read the previous output and load the next filters
                if (havePending) readOutputTile(pending, staging, output);
                pending = {batch, firstColumn + offset, width};
                havePending = true;

                const bool lastBatch = inputTile == INPUT_TILES - 1 && batch == BATCHES - 1;
                if (column == 0 && !lastBatch) loadFilters(data, (batch + 1) % BATCHES);
            }
        }
    }

    waitForTile();
    ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
    Accel::write(Accel::CTRL, ctrl | Accel::CTRL_LAYER_DONE);
    readOutputTile(pending, staging, output);
    return true;
}

}  // namespace ML
