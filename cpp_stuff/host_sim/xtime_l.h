#pragma once
#include <chrono>
typedef long long XTime;
#define COUNTS_PER_SECOND 1000000
void mockPoll();  // every clock read gives the DMA a chance to finish
inline void XTime_GetTime(XTime* t) {
    mockPoll();
    *t = std::chrono::duration_cast<std::chrono::microseconds>(std::chrono::steady_clock::now().time_since_epoch()).count();
}
