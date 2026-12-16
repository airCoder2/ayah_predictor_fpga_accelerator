#include <stdexcept>

#include "Utils.h"
#include "file_transfer/file_transfer.h"
#include "hw/Dma.h"
#include "io/FileIO.h"

namespace ML {
void runInference();   // Encoder.cpp: the layers chained
void runLayerTests();  // LayerTests.cpp: each layer on its own
}  // namespace ML

constexpr bool RUN_LAYER_TESTS = false;

int main() {
    try {
        ML::mountSdCard();
        ML::Dma::init();
        if (RUN_LAYER_TESTS)
            ML::runLayerTests();
        else
            ML::runInference();
    } catch (const std::exception& e) {
        ML::logError(e.what());
        // lets us upload the data files that are missing
        ML::Dma::shutdown();
        ML::logInfo("Starting file transfer server");
        FileServer::start_file_transfer_server();
    }
    return 0;
}
