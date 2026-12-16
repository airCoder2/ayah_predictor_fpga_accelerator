// PC run of the real inference code, with a model of the accelerator and the DMA.
// Run from cpp_stuff:  ./host_sim/run.sh
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <map>
#include <string>
#include <vector>

#include <xaxicdma.h>
#include <xscugic.h>

#include "hw/Accelerator.h"
#include "hw/Dma.h"
#include "layers/Layers.h"
#include "layers/scales.h"
using namespace ML;
namespace ML { void runInference(); }

static std::map<std::uintptr_t, std::uint32_t> regs;
static std::int8_t inputMem[1 << 18], filterMem[2][64 << 11];
static std::uint8_t outMem[2][49152];
static int tiles = 0;

// What the accelerator computes for one tile (index_gen, MACs, dequantization, output_storage)
static void compute() {
    const int ctrl = regs[Accel::CTRL], fbank = ctrl & 1, obank = (ctrl >> 1) & 1;
    const bool skip = ctrl & Accel::CTRL_SKIP_REQUANT, relu = ctrl & Accel::CTRL_RELU;
    const long fw = regs[Accel::FILTER_W], fh = regs[Accel::FILTER_H], ow = regs[Accel::OUTPUT_W];
    const long mask = (1 << 18) - 1;  // input addresses are 18 bit
    const long endFw = regs[Accel::INPUT_END_DIFF_FW] & mask, endFh = regs[Accel::INPUT_END_DIFF_FH] & mask;
    const std::size_t elements = regs[Accel::OUTPUT_ELEMENTS_PER_CHANNEL];
    const std::int64_t qScale = static_cast<std::int32_t>(regs[Accel::Q_SCALE]);
    const std::int32_t qZero = static_cast<std::int8_t>(regs[Accel::Q_ZERO]);
    std::vector<long> starts;  // input address of every filter row of every output
    long address = regs[Accel::INITIAL_INPUT_OFFSET];
    for (long c = 0; c < ow; c++)
        for (long y = 0; y < fh; y++) {
            starts.push_back(address);
            address = (address + fw - 1 + (y < fh - 1 ? endFw : endFh)) & mask;
        }
    for (int mac = 0; mac < 64; mac++) {
        const std::int8_t* filter = &filterMem[fbank][mac << 11];
        for (long c = 0; c < ow; c++) {
            std::int32_t acc = static_cast<std::int32_t>(regs[Accel::MAC_BIAS0 + 4 * mac]);
            for (long y = 0; y < fh; y++) {
                const std::int8_t* in = inputMem + starts[c * fh + y];
                const std::int8_t* f = filter + y * fw;
                for (long x = 0; x < fw; x++) acc += f[x] * in[x];
            }
            if (relu && acc < 0) acc = 0;
            const std::size_t at = mac * elements + c;
            if (skip) {
                assert(at * 4 + 4 <= 49152);
                std::memcpy(&outMem[obank][at * 4], &acc, 4);
            } else {
                const std::int32_t s = static_cast<std::int32_t>((acc * qScale + (1LL << 31)) >> 32) + qZero;
                assert(at < 49152);
                outMem[obank][at] = static_cast<std::uint8_t>(std::max(-128, std::min(127, s)));
            }
        }
    }
    tiles++;
}
void Xil_Out32(std::uintptr_t a, std::uint32_t v) {
    const auto r = a - Accel::REG_BASE;
    regs[r] = v;
    if (r == Accel::CONV_IDLE && v == 0) compute();
}
std::uint32_t Xil_In32(std::uintptr_t a) {
    const auto r = a - Accel::REG_BASE;
    if (r == Accel::CONV_IDLE) regs[r] = 1;
    return regs[r];
}

Xil_InterruptHandler mockIsr = nullptr;
static bool busy = false, firing = false;
static std::uintptr_t pSrc, pDst;
static std::size_t pLen;
u32 XAxiCdma_SimpleTransfer(XAxiCdma*, std::uintptr_t src, std::uintptr_t dst, int len, XAxiCdma_CallBackFn, void*) {
    if (busy) return 1;
    busy = true, pSrc = src, pDst = dst, pLen = len;
    return 0;
}
void XAxiCdma_IntrHandler(void*) { busy = false; }
void mockPoll() {
    static long polls = 0;
    if (!busy || firing || ++polls % 3) return;  // finish a little later, not at once
    firing = true;
    const std::uintptr_t d = pDst, s = pSrc;
    const std::size_t n = pLen;
    const int ctrl = regs[Accel::CTRL], fbank = !(ctrl & 1), obank = !((ctrl >> 1) & 1);  // the DMA side banks
    if (d == Accel::INPUT_ADDR) {
        assert(regs[Accel::CONV_IDLE] == 1 && n <= Accel::INPUT_BYTES);
        std::memcpy(inputMem, reinterpret_cast<void*>(s), n);
    } else if (s == Accel::OUTPUT_ADDR) {
        assert(n <= 49152);
        std::memcpy(reinterpret_cast<void*>(d), outMem[obank], n);
    } else {
        std::memcpy(&filterMem[fbank][d - Accel::filterAddr(0)], reinterpret_cast<void*>(s), n);
    }
    mockIsr(nullptr);
    firing = false;
}

int main() {
    Dma::init();
    runInference();
    std::printf("accelerator tiles %d\n", tiles);
}
