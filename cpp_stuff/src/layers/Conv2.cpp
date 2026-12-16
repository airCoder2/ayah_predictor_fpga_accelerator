// conv2: 384 x 3000 input, 384 filters of 384 x 3, stride 2, padding 1, ReLU, int32 output (not requantized).
//
// The padded input is cut into tiles that are 2 * TILE_W + 1 columns wide and overlap by 1 column, which
// gives TILE_W output columns each (the last tile is narrower). Each input tile runs 6 filter batches.

#include <algorithm>

#include "Layers.h"
#include "Tiling.h"
#include "scales.h"

namespace ML {
namespace {

constexpr std::size_t H = Conv2Data::IN_H;
constexpr std::size_t W = Conv2Data::IN_W;
constexpr std::size_t OUT_W = Conv2Data::OUT_W;
constexpr std::size_t KH = Conv2Data::FILTER_H;
constexpr std::size_t KW = Conv2Data::FILTER_W;
constexpr std::size_t STRIDE = 2;
constexpr std::size_t FILTER_BYTES = KH * KW;

constexpr std::size_t MACS = Accel::NUM_MACS;
constexpr std::size_t BATCHES = Conv2Data::FILTERS / MACS;

// Output columns per tile (383 input columns), 8 input tiles x 6 filter batches as in pics/conv2_tile.png.
// A 384 x 383 input tile is 147072 bytes, which needs 18 bit input addresses in the hardware.
constexpr std::size_t TILE_W = 191;
constexpr std::size_t INPUT_TILES = (OUT_W + TILE_W - 1) / TILE_W;

static_assert(H * (STRIDE * (TILE_W - 1) + KW) <= Accel::INPUT_BYTES, "input tile does not fit");
static_assert(MACS * TILE_W * sizeof(std::int32_t) <= Accel::OUTPUT_BYTES, "output tile does not fit in one bank");
static_assert(FILTER_BYTES <= Accel::FILTER_SLOT_BYTES, "filter does not fit");

}  // namespace

bool runConv2(const Conv2Data& data, std::vector<std::int32_t>& output, Background* background) {
    DmaBuffer<std::int32_t> staging(MACS * TILE_W);
    std::uint32_t ctrl = Accel::CTRL_RELU | Accel::CTRL_SKIP_REQUANT | Accel::CTRL_TIMER_START;
    OutputTile pending{};
    bool havePending = false;
    Dma::Ticket filtersLoaded = 0;

    Accel::holdIdle();
    Accel::write(Accel::CTRL, ctrl);

    for (std::size_t inputTile = 0; inputTile < INPUT_TILES; inputTile++) {
        const std::size_t column = inputTile * TILE_W;
        const std::size_t width = std::min(TILE_W, OUT_W - column);
        const std::size_t inputW = STRIDE * (width - 1) + KW;
        const std::vector<std::int8_t> input =
            buildInputTile(data.input, H, W, STRIDE * column, inputW, SZ_VALS[1]);

        // the input BRAM is only reachable while the accelerator is idle
        waitForTile(background);
        Dma::wait(Dma::start(Accel::INPUT_ADDR, Dma::address(input.data()), input.size()), background);
        if (inputTile == 0) filtersLoaded = loadFilters(data.weights, 0, FILTER_BYTES);

        for (std::size_t batch = 0; batch < BATCHES; batch++) {
            waitForTile(background);
            Dma::wait(filtersLoaded, background);
            ctrl ^= Accel::CTRL_INVERT_FILTER_BANKS;                    // use the filters just loaded
            if (havePending) ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;  // hand the finished output to DMA
            Accel::write(Accel::CTRL, ctrl);

            Accel::TileConfig config;
            config.filterW = KW;
            config.filterH = KH;
            config.outputW = width;
            config.inputEndDiffFw = static_cast<std::int32_t>(inputW - KW + 1);
            // next window starts STRIDE (= 2) columns further
            config.inputEndDiffFh = -static_cast<std::int32_t>(inputW * (KH - 1));
            config.outputElementsPerChannel = width;
            config.initialInputOffset = 0;
            Accel::configureTile(config);

            for (std::size_t mac = 0; mac < MACS; mac++) Accel::setBias(mac, data.biases[batch * MACS + mac]);
            Accel::startTile();

            // while this tile computes: read the previous output and load the next filters
            const Dma::Ticket outputRead = havePending ? readOutputTile(pending, staging) : 0;
            const bool lastTile = inputTile == INPUT_TILES - 1 && batch == BATCHES - 1;
            if (!lastTile) filtersLoaded = loadFilters(data.weights, (batch + 1) % BATCHES, FILTER_BYTES);
            if (havePending) {
                Dma::wait(outputRead, background);
                placeOutputTile(pending, OUT_W, staging, output);
                // the last filter batch completes these columns for all channels
                if (background != nullptr && pending.batch == BATCHES - 1)
                    background->columnsReady(pending.column + pending.width);
            }
            pending = {batch, column, width};
            havePending = true;
        }
    }

    waitForTile(background);
    ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
    Accel::write(Accel::CTRL, ctrl | Accel::CTRL_LAYER_DONE);
    Dma::wait(readOutputTile(pending, staging), background);
    placeOutputTile(pending, OUT_W, staging, output);
    if (background != nullptr) background->columnsReady(OUT_W);
    return true;
}

}  // namespace ML
