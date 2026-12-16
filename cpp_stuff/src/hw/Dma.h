#pragma once

// AXI CDMA through the Xilinx driver (xaxicdma), simple transfers in polled mode.
// The data cache must be disabled (main does this), otherwise buffers in DDR need flushing/invalidating.

#include <cstddef>
#include <cstdint>

namespace ML {
namespace Dma {

void init();

// Starts a transfer and returns. Only one transfer can be in flight.
void start(std::uintptr_t dest, std::uintptr_t src, std::size_t bytes);

// Blocks until the current transfer is done. Throws on a DMA error.
void wait();

inline void copy(std::uintptr_t dest, std::uintptr_t src, std::size_t bytes) {
    start(dest, src, bytes);
    wait();
}

inline std::uintptr_t address(const void* ptr) { return reinterpret_cast<std::uintptr_t>(ptr); }

}  // namespace Dma
}  // namespace ML
