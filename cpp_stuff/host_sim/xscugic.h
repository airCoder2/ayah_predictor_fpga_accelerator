#pragma once
#include <cstdint>
typedef void (*Xil_InterruptHandler)(void*);
struct XScuGic {};
struct XScuGic_Config { std::uintptr_t CpuBaseAddress; };
extern Xil_InterruptHandler mockIsr;
inline XScuGic_Config* XScuGic_LookupConfig(int) { static XScuGic_Config c{0}; return &c; }
inline int XScuGic_CfgInitialize(XScuGic*, XScuGic_Config*, std::uintptr_t) { return 0; }
inline void XScuGic_InterruptHandler(void*) {}
inline void XScuGic_SetPriorityTriggerType(XScuGic*, int, int, int) {}
inline int XScuGic_Connect(XScuGic*, int, Xil_InterruptHandler h, void*) { mockIsr = h; return 0; }
inline void XScuGic_Enable(XScuGic*, int) {}
