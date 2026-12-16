// The classifier head. Software averages the valid encoder frames in 4 segments and quantizes that vector x to
// int8; the accelerator does W * x + b.
//
// Here the roles are the other way round than in the other matrix multiplications: x (1536 bytes) goes into
// the input BRAM once and each MAC holds one row of W, the weights of one class, as its filter. So there is
// one output per MAC and the MAC's bias register is exactly that class's bias. 6236 classes take 98 tiles
// of 64; the last has 28.

#include <algorithm>
#include <cmath>

#include "Layers.h"
#include "Tiling.h"

namespace ML {
namespace {

constexpr std::size_t CLASSES = ClassifierData::CLASSES, FEATURES = ClassifierData::FEATURES;
constexpr std::size_t CHANNELS = 384, SEGMENTS = 4;
constexpr std::size_t MACS = Accel::NUM_MACS;
constexpr std::size_t TILES = (CLASSES + MACS - 1) / MACS;

static_assert(FEATURES <= Accel::FILTER_SLOT_BYTES, "a class's weights do not fit in a filter slot");

DmaBuffer<std::int8_t> poolAndQuantize(const std::vector<float>& h, std::size_t frames, double scale) {
    DmaBuffer<std::int8_t> x(FEATURES);
    for (std::size_t s = 0; s < SEGMENTS; s++) {
        // the segment borders of PyTorch's adaptive_avg_pool1d
        const std::size_t begin = s * frames / SEGMENTS, end = ((s + 1) * frames + SEGMENTS - 1) / SEGMENTS;
        float mean[CHANNELS] = {};
        for (std::size_t t = begin; t < end; t++)
            for (std::size_t c = 0; c < CHANNELS; c++) mean[c] += h[t * CHANNELS + c];
        for (std::size_t c = 0; c < CHANNELS; c++) {
            const double q = std::nearbyint(mean[c] / (end - begin) * scale);
            x[s * CHANNELS + c] = static_cast<std::int8_t>(std::max(-128.0, std::min(127.0, q)));
        }
    }
    return x;
}

// The MACs get the weight rows of the classes starting at `first`
Dma::Ticket loadClasses(const DmaBuffer<std::int8_t>& weights, std::size_t first) {
    Dma::Ticket last = 0;
    for (std::size_t mac = 0; mac < std::min(MACS, CLASSES - first); mac++)
        last = Dma::start(Accel::filterAddr(mac), Dma::address(&weights[(first + mac) * FEATURES]), FEATURES);
    return last;
}

}  // namespace

std::vector<std::int32_t> runClassifier(const ClassifierData& data, const std::vector<float>& h, std::size_t frames) {
    const DmaBuffer<std::int8_t> x = poolAndQuantize(h, frames, data.inputScale);
    std::vector<std::int32_t> logits(CLASSES);
    DmaBuffer<std::int32_t> staging(MACS);
    std::uint32_t ctrl = Accel::CTRL_SKIP_REQUANT | Accel::CTRL_TIMER_START;

    Accel::holdIdle();
    Accel::write(Accel::CTRL, ctrl);
    Dma::copy(Accel::INPUT_ADDR, Dma::address(x.data()), FEATURES);
    Dma::Ticket classesLoaded = loadClasses(data.weights, 0);

    const auto readTile = [&] {
        return Dma::start(Dma::address(staging.data()), Accel::OUTPUT_ADDR, MACS * sizeof(std::int32_t));
    };
    const auto collect = [&](Dma::Ticket ticket, std::size_t tile) {
        Dma::wait(ticket);
        const std::size_t first = tile * MACS;
        std::memcpy(&logits[first], staging.data(), std::min(MACS, CLASSES - first) * sizeof(std::int32_t));
    };

    for (std::size_t tile = 0; tile < TILES; tile++) {
        waitForTile();
        Dma::wait(classesLoaded);
        ctrl ^= Accel::CTRL_INVERT_FILTER_BANKS;
        if (tile > 0) ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
        Accel::write(Accel::CTRL, ctrl);

        Accel::TileConfig config;
        config.filterW = FEATURES;
        config.filterH = 1;
        config.outputW = 1;
        config.inputEndDiffFw = 1;
        config.inputEndDiffFh = 1;
        config.outputElementsPerChannel = 1;
        config.initialInputOffset = 0;
        Accel::configureTile(config);
        const std::size_t first = tile * MACS;
        for (std::size_t mac = 0; mac < MACS; mac++)
            Accel::setBias(mac, first + mac < CLASSES ? data.biases[first + mac] : 0);
        Accel::startTile();

        // while this tile computes: read the previous output and load the next classes
        const Dma::Ticket outputRead = tile > 0 ? readTile() : 0;
        if (tile + 1 < TILES) classesLoaded = loadClasses(data.weights, (tile + 1) * MACS);
        if (tile > 0) collect(outputRead, tile - 1);
    }

    waitForTile();
    ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
    Accel::write(Accel::CTRL, ctrl | Accel::CTRL_LAYER_DONE);
    collect(readTile(), TILES - 1);
    return logits;
}

}  // namespace ML
