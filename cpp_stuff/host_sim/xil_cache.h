#pragma once
#include <cstddef>
#include <cstdint>
inline void Xil_DCacheFlushRange(std::uintptr_t, std::size_t) {}
inline void Xil_DCacheInvalidateRange(std::uintptr_t, std::size_t) {}
