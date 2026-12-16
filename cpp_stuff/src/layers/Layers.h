#pragma once

// One function per layer. Each lives in its own .cpp in this folder.

#include <cstddef>
#include <cstdint>
#include <vector>

namespace ML {

// Data of conv1, all int8 except the biases. Matrices are row major (height x width).
struct Conv1Data {
    static constexpr std::size_t IN_H = 80, IN_W = 3000;
    static constexpr std::size_t FILTERS = 384, FILTER_H = 80, FILTER_W = 3;

    std::vector<std::int8_t> input;    // IN_H x IN_W, quantized, not padded
    std::vector<std::int8_t> weights;  // FILTERS x FILTER_H x FILTER_W
    std::vector<std::int32_t> biases;  // FILTERS
};

// Fills output (FILTERS x IN_W, int8) using the accelerator. Returns false if the layer did not run.
bool runConv1(const Conv1Data& data, std::vector<std::int8_t>& output);

}  // namespace ML
