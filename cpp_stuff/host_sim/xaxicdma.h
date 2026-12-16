#pragma once
#include <cstdint>
typedef std::uint32_t u32;
#define XST_SUCCESS 0
#define XAXICDMA_SR_OFFSET 4
#define XAXICDMA_XR_IRQ_ERROR_MASK 0x4000
#define XAXICDMA_XR_IRQ_IOC_MASK 0x1000
#define XAXICDMA_XR_IRQ_ALL_MASK 0x7000
struct XAxiCdma { std::uintptr_t BaseAddr; };
struct XAxiCdma_Config { std::uintptr_t BaseAddress; };
typedef void (*XAxiCdma_CallBackFn)(void*, u32, int*);
inline XAxiCdma_Config* XAxiCdma_LookupConfig(int) { static XAxiCdma_Config c{0}; return &c; }
inline int XAxiCdma_CfgInitialize(XAxiCdma*, XAxiCdma_Config*, std::uintptr_t) { return 0; }
inline u32 XAxiCdma_ReadReg(std::uintptr_t, int) { return 0x1000; }
inline void XAxiCdma_IntrEnable(XAxiCdma*, u32) {}
inline void XAxiCdma_IntrDisable(XAxiCdma*, u32) {}
u32 XAxiCdma_SimpleTransfer(XAxiCdma*, std::uintptr_t src, std::uintptr_t dst, int len, XAxiCdma_CallBackFn, void*);
void XAxiCdma_IntrHandler(void*);
