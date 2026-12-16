#pragma once

// AXI CDMA through the Xilinx driver (xaxicdma), interrupt driven. Transfers are queued and the
// interrupt routine starts the next one, so the CPU is free while a queue of them runs.
// Cache: DDR sources are flushed when queued, DDR destinations are invalidated when done. BRAM is not cached.
// Needs cdma_introut connected to the processor's IRQ_F2P[0].

#include <cstddef>
#include <cstdint>
#include <cstdlib>
#include <malloc.h>
#include <new>
#include <vector>

#include "Background.h"

namespace ML {

// Destination buffers must start on a cache line, or invalidating them would hit neighbouring data
template <typename T>
struct CacheAligned {
    using value_type = T;
    CacheAligned() = default;
    template <typename U>
    CacheAligned(const CacheAligned<U>&) {}
    T* allocate(std::size_t n) {
        const std::size_t bytes = (n * sizeof(T) + 31) / 32 * 32;
        void* p = memalign(32, bytes);
        if (p == nullptr) throw std::bad_alloc();
        return static_cast<T*>(p);
    }
    void deallocate(T* p, std::size_t) { std::free(p); }
};
template <typename T, typename U>
bool operator==(const CacheAligned<T>&, const CacheAligned<U>&) { return true; }
template <typename T, typename U>
bool operator!=(const CacheAligned<T>&, const CacheAligned<U>&) { return false; }
template <typename T>
using DmaBuffer = std::vector<T, CacheAligned<T>>;

namespace Dma {

using Ticket = std::uint32_t;

void init();
void shutdown();  // turns the interrupt off again

// Queues a transfer and returns right away. Neither buffer may be touched until it is done.
Ticket start(std::uintptr_t dest, std::uintptr_t src, std::size_t bytes);
bool done(Ticket ticket);

// Waits for that transfer (and all queued before it), doing background work meanwhile. Throws on errors.
void wait(Ticket ticket, Background* background = nullptr);

inline void copy(std::uintptr_t dest, std::uintptr_t src, std::size_t bytes) { wait(start(dest, src, bytes)); }

inline std::uintptr_t address(const void* ptr) { return reinterpret_cast<std::uintptr_t>(ptr); }

}  // namespace Dma
}  // namespace ML
