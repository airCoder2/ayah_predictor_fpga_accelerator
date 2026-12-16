#pragma once

// Memory map, registers and basic control of the 64 MAC accelerator.
//
// Filter and output buffers are double buffered: DMA always reaches the bank the accelerator is NOT using.
// The input buffer is single buffered: DMA can only reach it while conv_idle is 1.
// MAC n uses filter slot n and produces output row n.

#include <xil_io.h>

#include <cstddef>
#include <cstdint>

namespace ML {
namespace Accel {

constexpr std::size_t NUM_MACS = 64;

// --- BRAMs (reached by DMA) ---
// DMA address map: 1 << 17 of filters, then 1 << 17 of outputs, then 1 << 18 of inputs
constexpr std::uintptr_t BRAM_BASE = 0x40000000;
constexpr std::uintptr_t OUTPUT_ADDR = BRAM_BASE + (1 << 17);
constexpr std::uintptr_t INPUT_ADDR = BRAM_BASE + (1 << 18);
constexpr std::size_t INPUT_BYTES = 36864 * 4;  // size of the input BRAM (needs 18 bit input addresses)
constexpr std::size_t OUTPUT_BYTES = 49152;     // one bank
constexpr std::size_t FILTER_SLOT_BYTES = 1 << 11;
constexpr std::uintptr_t filterAddr(std::size_t mac) { return BRAM_BASE + mac * FILTER_SLOT_BYTES; }

// --- Registers ---
constexpr std::uintptr_t REG_BASE = 0x4C000000;

enum Reg : std::uintptr_t {
    CONV_IDLE = 0x00,  // write 1: hold idle, write 0: start. Reads 1 once the tile is done
    CTRL = 0x04,
    FILTER_W = 0x0C,
    FILTER_H = 0x10,
    OUTPUT_W = 0x18,
    INPUT_END_DIFF_FW = 0x20,
    INPUT_END_DIFF_FH = 0x24,
    OUTPUT_ELEMENTS_PER_CHANNEL = 0x30,
    INITIAL_INPUT_OFFSET = 0x34,
    MAC_BIAS0 = 0x38,  // one register per MAC, 4 bytes apart
    Q_SCALE = 0x138,
    Q_ZERO = 0x13C,
};

// --- CTRL bits ---
constexpr std::uint32_t CTRL_INVERT_FILTER_BANKS = 1 << 0;
constexpr std::uint32_t CTRL_INVERT_OUTPUT_BANKS = 1 << 1;
constexpr std::uint32_t CTRL_RELU = 1 << 3;
constexpr std::uint32_t CTRL_TIMER_START = 1 << 4;
constexpr std::uint32_t CTRL_LAYER_DONE = 1 << 5;
constexpr std::uint32_t CTRL_SKIP_REQUANT = 1 << 6;  // store the full 32 bit (RELUd) results

// Values that stay the same while one output tile is computed
struct TileConfig {
    std::uint32_t filterW;
    std::uint32_t filterH;
    std::uint32_t outputW;
    std::int32_t inputEndDiffFw;
    std::int32_t inputEndDiffFh;
    std::uint32_t outputElementsPerChannel;
    std::uint32_t initialInputOffset;
};

inline void write(std::uintptr_t reg, std::uint32_t value) { Xil_Out32(REG_BASE + reg, value); }
inline std::uint32_t read(std::uintptr_t reg) { return Xil_In32(REG_BASE + reg); }

inline void configureTile(const TileConfig& cfg) {
    write(FILTER_W, cfg.filterW);
    write(FILTER_H, cfg.filterH);
    write(OUTPUT_W, cfg.outputW);
    write(INPUT_END_DIFF_FW, static_cast<std::uint32_t>(cfg.inputEndDiffFw));
    write(INPUT_END_DIFF_FH, static_cast<std::uint32_t>(cfg.inputEndDiffFh));
    write(OUTPUT_ELEMENTS_PER_CHANNEL, cfg.outputElementsPerChannel);
    write(INITIAL_INPUT_OFFSET, cfg.initialInputOffset);
}

inline void setBias(std::size_t mac, std::int32_t bias) { write(MAC_BIAS0 + 4 * mac, static_cast<std::uint32_t>(bias)); }

// qScale is a 32 bit fraction: multiplier * 2^32
inline void setRequantization(std::uint32_t qScale, std::int32_t qZero) {
    write(Q_SCALE, qScale);
    write(Q_ZERO, static_cast<std::uint32_t>(qZero));
}

inline void holdIdle() { write(CONV_IDLE, 1); }
inline void startTile() { write(CONV_IDLE, 0); }
inline void waitTileDone() {
    while (!read(CONV_IDLE)) {}
}

}  // namespace Accel
}  // namespace ML
