#pragma once
typedef void (*Xil_ExceptionHandler)(void*);
#define XIL_EXCEPTION_ID_INT 0
inline void Xil_ExceptionInit() {}
inline void Xil_ExceptionRegisterHandler(int, Xil_ExceptionHandler, void*) {}
inline void Xil_ExceptionEnable() {}
inline void Xil_ExceptionDisable() {}
