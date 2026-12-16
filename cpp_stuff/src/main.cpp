#include <xil_cache.h>

#include <cmath>
#include <stdexcept>

#include "Utils.h"
#include "file_transfer/file_transfer.h"
#include "hw/Dma.h"
#include "io/FileIO.h"
#include "layers/Layers.h"
#include "layers/scales.h"

namespace ML {

// Contents of cpp_stuff/data/, uploaded with: ./scripts/upload_data
static const std::string DATA = "/data";

// fp32 -> int8: round(scale * x) + zero, saturated
static std::vector<std::int8_t> quantize(const std::vector<float>& values, double scale, int zero) {
    std::vector<std::int8_t> result(values.size());
    for (std::size_t i = 0; i < values.size(); i++) {
        double q = std::nearbyint(scale * values[i]) + zero;
        result[i] = static_cast<std::int8_t>(q < -128 ? -128 : (q > 127 ? 127 : q));
    }
    return result;
}

// Length weighted cosine similarity: dot(a, b) / max(|a|^2, |b|^2), on the values minus their zero point.
// (Without removing a zero point of -128 the offset dominates and everything looks similar.)
static double cosineSimilarity(const std::vector<std::int8_t>& a, const std::vector<std::int8_t>& b, int zero) {
    double dot = 0, aSq = 0, bSq = 0;
    for (std::size_t i = 0; i < a.size(); i++) {
        const double x = a[i] - zero, y = b[i] - zero;
        dot += x * y;
        aSq += x * x;
        bSq += y * y;
    }
    const double largest = aSq > bSq ? aSq : bSq;
    return largest > 0 ? dot / largest : 1.0;  // both all zero: identical
}

// Cosine similarity and byte by byte comparison against the expected feature map
static void compare(const std::string& name, const std::vector<std::int8_t>& actual,
                    const std::vector<std::int8_t>& expected, int zero) {
    logInfo(name + ": cosine similarity " + std::to_string(cosineSimilarity(actual, expected, zero)));
    std::size_t mismatches = 0, first = 0;
    for (std::size_t i = 0; i < expected.size(); i++) {
        if (actual[i] != expected[i] && mismatches++ == 0) first = i;
    }
    if (mismatches == 0) {
        logInfo(name + ": all " + std::to_string(expected.size()) + " values match");
        return;
    }
    logError(name + ": " + std::to_string(mismatches) + " mismatches, first at index " + std::to_string(first) +
             " (expected " + std::to_string(expected[first]) + ", got " + std::to_string(actual[first]) + ")");
}

static void testConv1() {
    constexpr std::size_t IN = Conv1Data::IN_H * Conv1Data::IN_W;
    constexpr std::size_t OUT = Conv1Data::FILTERS * Conv1Data::IN_W;

    Conv1Data data;
    data.input = quantize(loadBinary<float>(DATA + "/model_input_fp32.bin", IN), SI_VALS[0], SZ_VALS[0]);
    data.weights = loadBinary<std::int8_t>(DATA + "/quantized_weights/conv1_weights.bin",
                                           Conv1Data::FILTERS * Conv1Data::FILTER_H * Conv1Data::FILTER_W);
    data.biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/conv1_biases.bin", Conv1Data::FILTERS);
    const auto expected = loadBinary<std::int8_t>(DATA + "/feature_maps/01_conv1_features/conv1_output_int8.bin", OUT);

    std::vector<std::int8_t> output(OUT);
    Timer timer("conv1");
    timer.start();
    const bool ran = runConv1(data, output);
    timer.stop();

    if (!ran) return;
    logInfo("conv1 took " + std::to_string(timer.milliseconds) + " ms");
    compare("conv1", output, expected, SZ_VALS[1]);
}

}  // namespace ML

int main() {
    Xil_DCacheDisable();
    try {
        ML::mountSdCard();
        ML::Dma::init();
        ML::testConv1();
    } catch (const std::exception& e) {
        ML::logError(e.what());
        // lets us upload the data files that are missing
        ML::logInfo("Starting file transfer server");
        FileServer::start_file_transfer_server();
    }
    return 0;
}
