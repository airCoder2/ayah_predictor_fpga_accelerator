#include "Dma.h"

#include <xaxicdma.h>
#include <xparameters.h>

#include <stdexcept>
#include <string>

namespace ML {
namespace Dma {

static XAxiCdma cdma;

void init() {
    XAxiCdma_Config* config = XAxiCdma_LookupConfig(XPAR_AXICDMA_0_DEVICE_ID);
    if (config == nullptr) throw std::runtime_error("CDMA: no config found");
    if (XAxiCdma_CfgInitialize(&cdma, config, config->BaseAddress) != XST_SUCCESS)
        throw std::runtime_error("CDMA: initialization failed");
    XAxiCdma_IntrDisable(&cdma, XAXICDMA_XR_IRQ_ALL_MASK);  // we poll
}

void start(std::uintptr_t dest, std::uintptr_t src, std::size_t bytes) {
    const u32 status = XAxiCdma_SimpleTransfer(&cdma, src, dest, bytes, nullptr, nullptr);
    if (status != XST_SUCCESS)
        throw std::runtime_error("CDMA: could not start transfer (status " + std::to_string(status) + ")");
}

void wait() {
    while (XAxiCdma_IsBusy(&cdma)) {}

    const u32 error = XAxiCdma_GetError(&cdma);
    if (error != 0) {
        XAxiCdma_Reset(&cdma);
        while (!XAxiCdma_ResetIsDone(&cdma)) {}
        throw std::runtime_error("CDMA: transfer error " + std::to_string(error));
    }
}

}  // namespace Dma
}  // namespace ML
