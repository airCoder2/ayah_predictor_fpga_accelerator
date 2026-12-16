#pragma once

// Quantizing inputs and comparing results with the expected feature maps

#include <cmath>
#include <cstdint>
#include <string>
#include <vector>

#include "Utils.h"

namespace ML {

// fp32 -> int8: round(scale * x) + zero, saturated
inline std::vector<std::int8_t> quantize(const std::vector<float>& values, double scale, int zero) {
    std::vector<std::int8_t> result(values.size());
    for (std::size_t i = 0; i < values.size(); i++) {
        double q = std::nearbyint(scale * values[i]) + zero;
        result[i] = static_cast<std::int8_t>(q < -128 ? -128 : (q > 127 ? 127 : q));
    }
    return result;
}

// Length weighted cosine similarity: dot(a, b) / max(|a|^2, |b|^2), on the values minus their zero point.
// (Without removing a zero point of -128 the offset dominates and everything looks similar.)
template <typename T>
inline double cosineSimilarity(const std::vector<T>& a, const std::vector<T>& b, int zero) {
    double dot = 0, aSq = 0, bSq = 0;
    for (std::size_t i = 0; i < a.size(); i++) {
        const double x = static_cast<double>(a[i]) - zero, y = static_cast<double>(b[i]) - zero;
        dot += x * y;
        aSq += x * x;
        bSq += y * y;
    }
    const double largest = aSq > bSq ? aSq : bSq;
    return largest > 0 ? dot / largest : 1.0;  // both all zero: identical
}

// Cosine similarity and value by value comparison against the expected feature map
template <typename T>
inline void compare(const std::string& name, const std::vector<T>& actual, const std::vector<T>& expected, int zero) {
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

// Float results are only compared to a tolerance
inline void compareFloat(const std::string& name, const std::vector<float>& actual, const std::vector<float>& expected) {
    double dot = 0, aSq = 0, bSq = 0, worst = 0;
    std::size_t outside = 0;
    for (std::size_t i = 0; i < expected.size(); i++) {
        dot += static_cast<double>(actual[i]) * expected[i];
        aSq += static_cast<double>(actual[i]) * actual[i];
        bSq += static_cast<double>(expected[i]) * expected[i];
        const double difference = std::fabs(static_cast<double>(actual[i]) - expected[i]);
        if (difference > worst) worst = difference;
        if (difference > 1e-3) outside++;
    }
    logInfo(name + ": cosine similarity " + std::to_string(dot / (aSq > bSq ? aSq : bSq)) + ", largest difference " +
            std::to_string(worst) + ", " + std::to_string(outside) + " values differ by more than 0.001");
}

}  // namespace ML
