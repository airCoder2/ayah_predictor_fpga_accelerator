#ifndef ACC_H_
#define ACC_H_

#ifdef ZEDBOARD
#include <xil_io.h>
#include <xaxicdma_hw.h>
#include <xil_cache.h>
#include <xparameters.h>
#endif


// NEW STUFF END
#define CHANNEL_NUM_TO_COMPUTE_AT_ONCE 4


namespace ML
{


} 

using namespace ML;

#define MLP_BRAM_BASEADDR (0x40000000)
#define MLP_CONV_BASEADDR (0x4C000000)

#define MLP_INPUTS  ((ui8*)MLP_BRAM_BASEADDR + (0 << 17))

#define MLP_OUTPUTS ((ui8*)MLP_BRAM_BASEADDR + (1 << 17))

#define MLP_FILTER00 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (0 << 11))
#define MLP_FILTER01 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (1 << 11))
#define MLP_FILTER02 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (2 << 11))
#define MLP_FILTER03 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (3 << 11))
#define MLP_FILTER04 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (4 << 11))
#define MLP_FILTER05 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (5 << 11))
#define MLP_FILTER06 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (6 << 11))
#define MLP_FILTER07 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (7 << 11))
#define MLP_FILTER08 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (8 << 11))
#define MLP_FILTER09 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (9 << 11))
#define MLP_FILTER10 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (10 << 11))
#define MLP_FILTER11 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (11 << 11))
#define MLP_FILTER12 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (12 << 11))
#define MLP_FILTER13 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (13 << 11))
#define MLP_FILTER14 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (14 << 11))
#define MLP_FILTER15 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (15 << 11))
#define MLP_FILTER16 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (16 << 11))
#define MLP_FILTER17 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (17 << 11))
#define MLP_FILTER18 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (18 << 11))
#define MLP_FILTER19 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (19 << 11))
#define MLP_FILTER20 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (20 << 11))
#define MLP_FILTER21 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (21 << 11))
#define MLP_FILTER22 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (22 << 11))
#define MLP_FILTER23 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (23 << 11))
#define MLP_FILTER24 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (24 << 11))
#define MLP_FILTER25 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (25 << 11))
#define MLP_FILTER26 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (26 << 11))
#define MLP_FILTER27 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (27 << 11))
#define MLP_FILTER28 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (28 << 11))
#define MLP_FILTER29 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (29 << 11))
#define MLP_FILTER30 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (30 << 11))
#define MLP_FILTER31 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (31 << 11))
#define MLP_FILTER32 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (32 << 11))
#define MLP_FILTER33 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (33 << 11))
#define MLP_FILTER34 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (34 << 11))
#define MLP_FILTER35 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (35 << 11))
#define MLP_FILTER36 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (36 << 11))
#define MLP_FILTER37 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (37 << 11))
#define MLP_FILTER38 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (38 << 11))
#define MLP_FILTER39 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (39 << 11))
#define MLP_FILTER40 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (40 << 11))
#define MLP_FILTER41 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (41 << 11))
#define MLP_FILTER42 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (42 << 11))
#define MLP_FILTER43 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (43 << 11))
#define MLP_FILTER44 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (44 << 11))
#define MLP_FILTER45 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (45 << 11))
#define MLP_FILTER46 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (46 << 11))
#define MLP_FILTER47 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (47 << 11))
#define MLP_FILTER48 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (48 << 11))
#define MLP_FILTER49 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (49 << 11))
#define MLP_FILTER50 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (50 << 11))
#define MLP_FILTER51 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (51 << 11))
#define MLP_FILTER52 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (52 << 11))
#define MLP_FILTER53 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (53 << 11))
#define MLP_FILTER54 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (54 << 11))
#define MLP_FILTER55 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (55 << 11))
#define MLP_FILTER56 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (56 << 11))
#define MLP_FILTER57 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (57 << 11))
#define MLP_FILTER58 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (58 << 11))
#define MLP_FILTER59 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (59 << 11))
#define MLP_FILTER60 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (60 << 11))
#define MLP_FILTER61 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (61 << 11))
#define MLP_FILTER62 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (62 << 11))
#define MLP_FILTER63 ((ui8*)MLP_BRAM_BASEADDR + (1 << 18) + (63 << 11))

#define MLP_CONV_IDLE_REG               (MLP_CONV_BASEADDR + 0x00)
#define MLP_CONV_IDLE_ON_MASK           (1 << 0)
#define MLP_CONV_IDLE_OFF_MASK          (0 << 0)

#define MLP_CTRL                       (MLP_CONV_BASEADDR + 0x04)
#define MLP_CTRL_INVERT_FILTER_BANKS   (1 << 0)
#define MLP_CTRL_INVERT_OUTPUT_BANKS   (1 << 1)
#define MLP_CTRL_MAX_POOLING           (1 << 2) // ignored by the hardware, pooling must be done in software
#define MLP_CTRL_RELU                  (1 << 3)
#define MLP_CTRL_TIMER_START           (1 << 4)
#define MLP_CTRL_LAYER_DONE            (1 << 5)
#define MLP_CTRL_SKIP_REQUANT          (1 << 6) // store the full 32 bit (RELUd) results
// 0x08, 0x14, 0x1C, 0x28, 0x2C and 0x34 are reserved
#define MLP_FILTER_W                    (MLP_CONV_BASEADDR + 0x0C)
#define MLP_FILTER_H                    (MLP_CONV_BASEADDR + 0x10)
#define MLP_OUTPUT_W                    (MLP_CONV_BASEADDR + 0x18)
#define MLP_INPUT_END_DIFF_FW           (MLP_CONV_BASEADDR + 0x20)
#define MLP_INPUT_END_DIFF_FH           (MLP_CONV_BASEADDR + 0x24)
#define MLP_OUTPUT_ELEMENTS_PER_CHANNEL (MLP_CONV_BASEADDR + 0x30)
#define MLP_INITIAL_INPUT_OFFSET        (MLP_CONV_BASEADDR + 0x34)
#define MLP_MAC00_BIAS                  (MLP_CONV_BASEADDR + 0x38)
#define MLP_MAC01_BIAS                  (MLP_CONV_BASEADDR + 0x3C)
#define MLP_MAC02_BIAS                  (MLP_CONV_BASEADDR + 0x40)
#define MLP_MAC03_BIAS                  (MLP_CONV_BASEADDR + 0x44)
#define MLP_MAC04_BIAS                  (MLP_CONV_BASEADDR + 0x48)
#define MLP_MAC05_BIAS                  (MLP_CONV_BASEADDR + 0x4C)
#define MLP_MAC06_BIAS                  (MLP_CONV_BASEADDR + 0x50)
#define MLP_MAC07_BIAS                  (MLP_CONV_BASEADDR + 0x54)
#define MLP_MAC08_BIAS                  (MLP_CONV_BASEADDR + 0x58)
#define MLP_MAC09_BIAS                  (MLP_CONV_BASEADDR + 0x5C)
#define MLP_MAC10_BIAS                  (MLP_CONV_BASEADDR + 0x60)
#define MLP_MAC11_BIAS                  (MLP_CONV_BASEADDR + 0x64)
#define MLP_MAC12_BIAS                  (MLP_CONV_BASEADDR + 0x68)
#define MLP_MAC13_BIAS                  (MLP_CONV_BASEADDR + 0x6C)
#define MLP_MAC14_BIAS                  (MLP_CONV_BASEADDR + 0x70)
#define MLP_MAC15_BIAS                  (MLP_CONV_BASEADDR + 0x74)
#define MLP_MAC16_BIAS                  (MLP_CONV_BASEADDR + 0x78)
#define MLP_MAC17_BIAS                  (MLP_CONV_BASEADDR + 0x7C)
#define MLP_MAC18_BIAS                  (MLP_CONV_BASEADDR + 0x80)
#define MLP_MAC19_BIAS                  (MLP_CONV_BASEADDR + 0x84)
#define MLP_MAC20_BIAS                  (MLP_CONV_BASEADDR + 0x88)
#define MLP_MAC21_BIAS                  (MLP_CONV_BASEADDR + 0x8C)
#define MLP_MAC22_BIAS                  (MLP_CONV_BASEADDR + 0x90)
#define MLP_MAC23_BIAS                  (MLP_CONV_BASEADDR + 0x94)
#define MLP_MAC24_BIAS                  (MLP_CONV_BASEADDR + 0x98)
#define MLP_MAC25_BIAS                  (MLP_CONV_BASEADDR + 0x9C)
#define MLP_MAC26_BIAS                  (MLP_CONV_BASEADDR + 0xA0)
#define MLP_MAC27_BIAS                  (MLP_CONV_BASEADDR + 0xA4)
#define MLP_MAC28_BIAS                  (MLP_CONV_BASEADDR + 0xA8)
#define MLP_MAC29_BIAS                  (MLP_CONV_BASEADDR + 0xAC)
#define MLP_MAC30_BIAS                  (MLP_CONV_BASEADDR + 0xB0)
#define MLP_MAC31_BIAS                  (MLP_CONV_BASEADDR + 0xB4)
#define MLP_MAC32_BIAS                  (MLP_CONV_BASEADDR + 0xB8)
#define MLP_MAC33_BIAS                  (MLP_CONV_BASEADDR + 0xBC)
#define MLP_MAC34_BIAS                  (MLP_CONV_BASEADDR + 0xC0)
#define MLP_MAC35_BIAS                  (MLP_CONV_BASEADDR + 0xC4)
#define MLP_MAC36_BIAS                  (MLP_CONV_BASEADDR + 0xC8)
#define MLP_MAC37_BIAS                  (MLP_CONV_BASEADDR + 0xCC)
#define MLP_MAC38_BIAS                  (MLP_CONV_BASEADDR + 0xD0)
#define MLP_MAC39_BIAS                  (MLP_CONV_BASEADDR + 0xD4)
#define MLP_MAC40_BIAS                  (MLP_CONV_BASEADDR + 0xD8)
#define MLP_MAC41_BIAS                  (MLP_CONV_BASEADDR + 0xDC)
#define MLP_MAC42_BIAS                  (MLP_CONV_BASEADDR + 0xE0)
#define MLP_MAC43_BIAS                  (MLP_CONV_BASEADDR + 0xE4)
#define MLP_MAC44_BIAS                  (MLP_CONV_BASEADDR + 0xE8)
#define MLP_MAC45_BIAS                  (MLP_CONV_BASEADDR + 0xEC)
#define MLP_MAC46_BIAS                  (MLP_CONV_BASEADDR + 0xF0)
#define MLP_MAC47_BIAS                  (MLP_CONV_BASEADDR + 0xF4)
#define MLP_MAC48_BIAS                  (MLP_CONV_BASEADDR + 0xF8)
#define MLP_MAC49_BIAS                  (MLP_CONV_BASEADDR + 0xFC)
#define MLP_MAC50_BIAS                  (MLP_CONV_BASEADDR + 0x100)
#define MLP_MAC51_BIAS                  (MLP_CONV_BASEADDR + 0x104)
#define MLP_MAC52_BIAS                  (MLP_CONV_BASEADDR + 0x108)
#define MLP_MAC53_BIAS                  (MLP_CONV_BASEADDR + 0x10C)
#define MLP_MAC54_BIAS                  (MLP_CONV_BASEADDR + 0x110)
#define MLP_MAC55_BIAS                  (MLP_CONV_BASEADDR + 0x114)
#define MLP_MAC56_BIAS                  (MLP_CONV_BASEADDR + 0x118)
#define MLP_MAC57_BIAS                  (MLP_CONV_BASEADDR + 0x11C)
#define MLP_MAC58_BIAS                  (MLP_CONV_BASEADDR + 0x120)
#define MLP_MAC59_BIAS                  (MLP_CONV_BASEADDR + 0x124)
#define MLP_MAC60_BIAS                  (MLP_CONV_BASEADDR + 0x128)
#define MLP_MAC61_BIAS                  (MLP_CONV_BASEADDR + 0x12C)
#define MLP_MAC62_BIAS                  (MLP_CONV_BASEADDR + 0x130)
#define MLP_MAC63_BIAS                  (MLP_CONV_BASEADDR + 0x134)
#define MLP_Q_SCALE                     (MLP_CONV_BASEADDR + 0x138)
#define MLP_Q_ZERO                      (MLP_CONV_BASEADDR + 0x13C)

static inline void memcpy_dma_start(void* dest, const void* src, ui32 len) {
    // std::cout << "MEMCPY FROM " << src << " TO " << dest << " OF LENGTH " << len << '\n';
    Xil_Out32(XPAR_AXI_CDMA_0_BASEADDR + XAXICDMA_DSTADDR_OFFSET, (ui32)dest);
    Xil_Out32(XPAR_AXI_CDMA_0_BASEADDR + XAXICDMA_SRCADDR_OFFSET, (ui32)src);
    Xil_Out32(XPAR_AXI_CDMA_0_BASEADDR + XAXICDMA_BTT_OFFSET, len); // len is the number of bytes
    // volatile ui8* udest = (volatile ui8*)dest;
    // volatile ui8* usrc = (volatile ui8*)src;
    // volatile ui8* end = udest + len;
    // while (udest != end)
    //     *udest++ = *usrc++;
}

static inline bool memcpy_dma_idle() {
    return !!(Xil_In32(XPAR_AXI_CDMA_0_BASEADDR + XAXICDMA_SR_OFFSET) & XAXICDMA_SR_IDLE_MASK);
}

static inline void memcpy_dma(void* dest, const void* src, ui32 len) {
    memcpy_dma_start(dest, src, len);
    while (!memcpy_dma_idle());
}

static inline void memcheck_write(void* baseaddr, ui32 length, ui32 seed) {
    ui32* data = (ui32*)malloc(length);
    ui32 word = seed;
    // oh I see, so it just does it like a word, rather than a byte. I guess that works
    // So we have to read it the same way as well then. But yeah, perfectly fine
    for (ui32 i = 0; i < length/4; i++) {
        data[i] = word++;
    }
    memcpy_dma(baseaddr, data, length);
    free(data);
}

static inline bool memcheck_verify(void* baseaddr, ui32 length, ui32 seed) {
    ui32* data = (ui32*)malloc(length);
    memcpy_dma(data, baseaddr, length);

    ui32 word = seed;
    for (ui32 i = 0; i < length/4; i++) {
        ui32 expected = word++;
        ui32 actual = data[i];
        if (actual != expected) {
            std::cout << "Address " << std::hex << i << " incorrect. Expected: " << expected << " actual: " << actual << std::dec << '\n';
            free(data);
            return false;
        }
    }
    free(data);
    std::cout << "MEMCHECK of " << std::hex << baseaddr << std::dec << " complete!" << '\n';
    return true;
}

static inline void memcheck(void* dest, const void* src, ui32 len) {
    ui8* data = (ui8*)malloc(len);
    memcpy_dma(data, dest, len);

    for (ui32 i = 0; i < len; i++) {
        u8 expected = ((ui8*)src)[i];
        u8 actual = data[i];
        if (actual != expected) {
            std::cout << "Address " << std::hex << i << " incorrect. Expected: " << (int)expected << " actual: " << (int)actual << std::dec << '\n';
            free(data);
            return;
        }
    }
    std::cout << "MEMCHECK of " << std::hex << dest << std::dec << " complete!" << '\n';
}

static inline void runMemoryTest() {
    Xil_DCacheDisable();
    std::cout << "Starting DMA Transfer Test!\n";
    memcheck_write(MLP_INPUTS, (1 << 17), 14);
    memcheck_write(MLP_OUTPUTS, (1 << 17), 15);
    memcheck_verify(MLP_INPUTS, (1 << 17), 14);
    memcheck_verify(MLP_OUTPUTS, (1 << 17), 15);

    std::cout << "Write to bank 0\n";
    memcheck_write(MLP_FILTER00, (1 << 11), 10);
    memcheck_write(MLP_FILTER01, (1 << 11), 11);
    memcheck_write(MLP_FILTER02, (1 << 11), 12);
    memcheck_write(MLP_FILTER03, (1 << 11), 13);

    std::cout << "Swapping filter banks 1\n";
    Xil_Out32(MLP_CTRL, MLP_CTRL_INVERT_FILTER_BANKS); // Swap filter banks

    std::cout << "Write to bank 1\n";
    memcheck_write(MLP_FILTER00, (1 << 11), 20);
    memcheck_write(MLP_FILTER01, (1 << 11), 21);
    memcheck_write(MLP_FILTER02, (1 << 11), 22);
    memcheck_write(MLP_FILTER03, (1 << 11), 23);
    memcheck_verify(MLP_INPUTS, (1 << 17), 14);
    memcheck_verify(MLP_OUTPUTS, (1 << 17), 15);

    std::cout << "Verify bank 1\n";
    memcheck_verify(MLP_FILTER00, (1 << 11), 20);
    memcheck_verify(MLP_FILTER01, (1 << 11), 21);
    memcheck_verify(MLP_FILTER02, (1 << 11), 22);
    memcheck_verify(MLP_FILTER03, (1 << 11), 23);

    std::cout << "Verify bank 0\n";
    Xil_Out32(MLP_CTRL, MLP_CTRL_INVERT_OUTPUT_BANKS); // Swap banks back
    memcheck_verify(MLP_FILTER00, (1 << 11), 10);
    memcheck_verify(MLP_FILTER01, (1 << 11), 11);
    memcheck_verify(MLP_FILTER02, (1 << 11), 12);
    memcheck_verify(MLP_FILTER03, (1 << 11), 13);
    memcheck_verify(MLP_INPUTS, (1 << 17), 15);
    memcheck_verify(MLP_OUTPUTS, (1 << 17), 14);
}
#endif