#include "Dma.h"

#include <xaxicdma.h>
#include <xil_cache.h>
#include <xil_exception.h>
#include <xparameters.h>
#include <xscugic.h>

#include <stdexcept>
#include <string>

#include "../Utils.h"

#ifdef XPAR_FABRIC_AXI_CDMA_0_CDMA_INTROUT_INTR
#define CDMA_IRQ_ID XPAR_FABRIC_AXI_CDMA_0_CDMA_INTROUT_INTR
#else
#define CDMA_IRQ_ID 61  // IRQ_F2P[0]
#endif

namespace ML {
namespace Dma {
namespace {

struct Job {
    std::uintptr_t dest, src;
    std::size_t bytes;
};

constexpr std::uint32_t QUEUE_SIZE = 256;
constexpr std::uintptr_t DDR_END = 0x40000000;  // below this is cached DDR

XAxiCdma cdma;
XScuGic gic;
Job queue[QUEUE_SIZE];
volatile Ticket queued = 0;    // jobs added
volatile Ticket finished = 0;  // jobs completed
volatile std::uint32_t errors = 0;

// Starts the oldest unfinished job. Only called while the engine is idle
void startNext() {
    const Job& job = queue[finished % QUEUE_SIZE];
    if (XAxiCdma_SimpleTransfer(&cdma, job.src, job.dest, job.bytes, nullptr, nullptr) != XST_SUCCESS)
        errors |= 1;
}

void interrupt(void*) {
    const std::uint32_t failed = 
        XAxiCdma_ReadReg(cdma.BaseAddr, XAXICDMA_SR_OFFSET) & XAXICDMA_XR_IRQ_ERROR_MASK;
    XAxiCdma_IntrHandler(&cdma);  // acknowledges and marks the driver idle
    errors |= failed;

    const Job& job = queue[finished % QUEUE_SIZE];
    if (job.dest < DDR_END) Xil_DCacheInvalidateRange(job.dest, job.bytes);
    finished = finished + 1;
    if (finished != queued && errors == 0) startNext();
}

}  // namespace

void init() {
    XAxiCdma_Config* config = XAxiCdma_LookupConfig(XPAR_AXICDMA_0_DEVICE_ID);
    if (config == nullptr) throw std::runtime_error("CDMA: no config found");
    if (XAxiCdma_CfgInitialize(&cdma, config, config->BaseAddress) != XST_SUCCESS)
        throw std::runtime_error("CDMA: initialization failed");

    XScuGic_Config* gicConfig = XScuGic_LookupConfig(XPAR_SCUGIC_SINGLE_DEVICE_ID);
    if (gicConfig == nullptr || XScuGic_CfgInitialize(&gic, gicConfig, gicConfig->CpuBaseAddress) != XST_SUCCESS)
        throw std::runtime_error("interrupt controller initialization failed");
    Xil_ExceptionInit();
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT, (Xil_ExceptionHandler)XScuGic_InterruptHandler, &gic);
    XScuGic_SetPriorityTriggerType(&gic, CDMA_IRQ_ID, 0xA0, 0x1);  // level sensitive
    if (XScuGic_Connect(&gic, CDMA_IRQ_ID, (Xil_InterruptHandler)interrupt, nullptr) != XST_SUCCESS)
        throw std::runtime_error("CDMA: could not connect the interrupt");
    XScuGic_Enable(&gic, CDMA_IRQ_ID);
    XAxiCdma_IntrEnable(&cdma, XAXICDMA_XR_IRQ_IOC_MASK | XAXICDMA_XR_IRQ_ERROR_MASK);
    Xil_ExceptionEnable();
}

void shutdown() {
    XAxiCdma_IntrDisable(&cdma, XAXICDMA_XR_IRQ_ALL_MASK);
    Xil_ExceptionDisable();
}

Ticket start(std::uintptr_t dest, std::uintptr_t src, std::size_t bytes) {
    if (src < DDR_END) Xil_DCacheFlushRange(src, bytes);
    if (dest < DDR_END) Xil_DCacheFlushRange(dest, bytes);  // no dirty lines left to be written over the data
    while (queued - finished >= QUEUE_SIZE) {}

    Xil_ExceptionDisable();
    queue[queued % QUEUE_SIZE] = {dest, src, bytes};
    const bool idle = queued == finished;
    queued = queued + 1;
    if (idle) startNext();
    Xil_ExceptionEnable();
    return queued;
}

bool done(Ticket ticket) { return static_cast<std::int32_t>(finished - ticket) >= 0; }

void wait(Ticket ticket, Background* background) {
    Timer timer("dma");
    timer.start();
    while (!done(ticket) && errors == 0) {
        if (background != nullptr) background->step();
        timer.stop();
        if (timer.milliseconds > 100 && !done(ticket))
            throw std::runtime_error("CDMA: no interrupt. Is cdma_introut connected to IRQ_F2P?");
    }
    if (errors != 0) throw std::runtime_error("CDMA: transfer error " + std::to_string(errors));
}

}  // namespace Dma
}  // namespace ML
