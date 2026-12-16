// Attention scores of one head: Q * K^T, Q and K are 1500 x 64, output 1500 x 1500 int32 (pics/KqT.png).
//
// The keys of the head (96000 bytes) stay in the input BRAM. Each MAC holds one query row as its 1 x 64
// filter, so a filter sliding down K gives that row of the scores. Output tiles are 64 x 192 (the last
// column of tiles is 156 wide, the last row of tiles has 28 rows), 8 x 24 = 192 tiles per head.
// The scores of a group of rows are handed on as soon as its 8 tiles have been read; the divide by sqrt(64) is left to the consumer (>> 3).

#include <algorithm>

#include "Layers.h"
#include "Tiling.h"

namespace ML {
namespace {

constexpr std::size_t FRAMES = AttentionData::FRAMES;
constexpr std::size_t HEAD = AttentionData::HEAD;
constexpr std::size_t FEATURES = AttentionData::HEADS * HEAD;
constexpr std::size_t MACS = Accel::NUM_MACS;
constexpr std::size_t TILE_W = 192;
constexpr std::size_t COL_TILES = (FRAMES + TILE_W - 1) / TILE_W;
constexpr std::size_t ROW_TILES = (FRAMES + MACS - 1) / MACS;

static_assert(FRAMES * HEAD <= Accel::INPUT_BYTES, "keys do not fit in the input BRAM");
static_assert(MACS * TILE_W * sizeof(std::int32_t) <= Accel::OUTPUT_BYTES, "output tile does not fit in one bank");

// The MACs get the query rows of this head starting at `first`
Dma::Ticket loadQueries(const DmaBuffer<std::int8_t>& q, std::size_t head, std::size_t first) {
    Dma::Ticket last = 0;
    for (std::size_t mac = 0; mac < std::min(MACS, FRAMES - first); mac++)
        last = Dma::start(Accel::filterAddr(mac), Dma::address(&q[(first + mac) * FEATURES + head * HEAD]), HEAD);
    return last;
}

}  // namespace

bool runQKt(const AttentionData& data, std::size_t head, TileConsumer* consumer) {
    DmaBuffer<std::int8_t> keys(FRAMES * HEAD);
    for (std::size_t frame = 0; frame < FRAMES; frame++)
        std::memcpy(&keys[frame * HEAD], &data.k[frame * FEATURES + head * HEAD], HEAD);

    // the next group's tiles are read into one buffer while the consumer works on the other
    DmaBuffer<std::int32_t> staging[2] = {DmaBuffer<std::int32_t>(MACS * TILE_W * COL_TILES),
                                          DmaBuffer<std::int32_t>(MACS * TILE_W * COL_TILES)};
    std::size_t buffer = 0;
    std::uint32_t ctrl = Accel::CTRL_SKIP_REQUANT | Accel::CTRL_TIMER_START;
    OutputTile pending{};  // batch is the row tile here
    bool havePending = false;
    Dma::Ticket queriesLoaded = 0;

    Accel::holdIdle();
    Accel::write(Accel::CTRL, ctrl);
    for (std::size_t mac = 0; mac < MACS; mac++) Accel::setBias(mac, 0);
    Dma::wait(Dma::start(Accel::INPUT_ADDR, Dma::address(keys.data()), keys.size()), consumer);
    queriesLoaded = loadQueries(data.q, head, 0);

    const auto readTile = [&] {
        return Dma::start(Dma::address(&staging[buffer][pending.column / TILE_W * MACS * TILE_W]), Accel::OUTPUT_ADDR,
                          MACS * pending.width * sizeof(std::int32_t));
    };
    // waits for the pending tile; the last one of a group of rows hands the group to the consumer
    const auto collect = [&](Dma::Ticket ticket) {
        Dma::wait(ticket, consumer);
        if (consumer == nullptr) return;
        if (pending.column + pending.width != FRAMES) return;
        consumer->finish();  // the group before this one
        const std::size_t first = pending.batch * MACS;
        consumer->submit({staging[buffer].data(), first, std::min(MACS, FRAMES - first)});
        buffer ^= 1;
    };

    for (std::size_t rowTile = 0; rowTile < ROW_TILES; rowTile++) {
        for (std::size_t colTile = 0; colTile < COL_TILES; colTile++) {
            const std::size_t column = colTile * TILE_W;
            const std::size_t width = std::min(TILE_W, FRAMES - column);

            waitForTile(consumer);
            if (colTile == 0) {
                Dma::wait(queriesLoaded, consumer);
                ctrl ^= Accel::CTRL_INVERT_FILTER_BANKS;
            }
            if (havePending) ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
            Accel::write(Accel::CTRL, ctrl);

            Accel::TileConfig config;
            config.filterW = HEAD;
            config.filterH = 1;
            config.outputW = width;
            config.inputEndDiffFw = 1;  // the next key follows directly
            config.inputEndDiffFh = 1;
            config.outputElementsPerChannel = width;
            config.initialInputOffset = column * HEAD;
            Accel::configureTile(config);
            Accel::startTile();

            // while this tile computes: read the previous output and load the next queries
            const Dma::Ticket outputRead = havePending ? readTile() : 0;
            if (colTile == 0 && rowTile + 1 < ROW_TILES)
                queriesLoaded = loadQueries(data.q, head, (rowTile + 1) * MACS);
            if (havePending) collect(outputRead);
            pending = {rowTile, column, width};
            havePending = true;
        }
    }

    waitForTile(consumer);
    ctrl ^= Accel::CTRL_INVERT_OUTPUT_BANKS;
    Accel::write(Accel::CTRL, ctrl | Accel::CTRL_LAYER_DONE);
    collect(readTile());
    if (consumer != nullptr) consumer->finish();  // before the buffers go away
    return true;
}

}  // namespace ML
