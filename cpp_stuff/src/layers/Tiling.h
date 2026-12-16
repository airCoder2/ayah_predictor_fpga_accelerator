#pragma once

// Helpers shared by the tiled layers

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <stdexcept>
#include <vector>

#include "../Utils.h"
#include "../hw/Accelerator.h"
#include "../hw/Dma.h"

namespace ML {

// A finished output tile that still has to be read out of BRAM
struct OutputTile {
    std::size_t batch, column, width;
};

// Cuts `width` columns starting at padded column `first` out of an H x W input that has one column of
// `pad` (the input zero point) on each side
inline std::vector<std::int8_t> buildInputTile(const std::vector<std::int8_t>& input, std::size_t H, std::size_t W,
                                               std::size_t first, std::size_t width, std::int8_t pad) {
    std::vector<std::int8_t> tile(H * width, pad);
    const std::size_t begin = std::max<std::size_t>(first, 1);  // padded column 0 is padding
    const std::size_t end = std::min(first + width, W + 1);     // so is padded column W + 1
    for (std::size_t row = 0; row < H; row++)
        std::memcpy(&tile[row * width + (begin - first)], &input[row * W + (begin - 1)], end - begin);
    return tile;
}

// One filter per MAC. Goes to the filter bank the accelerator is not using.
// Returns right away with the ticket of the last transfer
inline Dma::Ticket loadFilters(const std::vector<std::int8_t>& weights, std::size_t batch, std::size_t filterBytes) {
    Dma::Ticket last = 0;
    for (std::size_t mac = 0; mac < Accel::NUM_MACS; mac++) {
        const std::int8_t* filter = &weights[(batch * Accel::NUM_MACS + mac) * filterBytes];
        last = Dma::start(Accel::filterAddr(mac), Dma::address(filter), filterBytes);
    }
    return last;
}

// Starts reading a finished tile (NUM_MACS rows of tile.width) out of BRAM
template <typename T>
Dma::Ticket readOutputTile(const OutputTile& tile, DmaBuffer<T>& staging) {
    return Dma::start(Dma::address(staging.data()), Accel::OUTPUT_ADDR, Accel::NUM_MACS * tile.width * sizeof(T));
}

// Places a tile that has been read into the full output, which is outputW wide
template <typename T>
void placeOutputTile(const OutputTile& tile, std::size_t outputW, const DmaBuffer<T>& staging, std::vector<T>& output) {
    for (std::size_t mac = 0; mac < Accel::NUM_MACS; mac++)
        std::memcpy(&output[(tile.batch * Accel::NUM_MACS + mac) * outputW + tile.column], &staging[mac * tile.width],
                    tile.width * sizeof(T));
}

inline void waitForTile(Background* background = nullptr) {
    Timer timer("tile");
    timer.start();
    while (!Accel::read(Accel::CONV_IDLE)) {
        if (background != nullptr) background->step();
        timer.stop();
        if (timer.milliseconds > 100) throw std::runtime_error("accelerator never became idle");
    }
}

}  // namespace ML
