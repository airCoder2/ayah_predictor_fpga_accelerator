#pragma once

// The software layers after conv2, one frame (output column of conv2 = row after the transpose) at a time:
// dequantize + transpose + positional embedding (kept as the residual), then LayerNorm.

#include <cstdint>
#include <vector>

#include "../hw/Background.h"

namespace ML {

constexpr std::size_t FRAMES = 1500;
constexpr std::size_t CHANNELS = 384;

// residualRow[c] = conv2[c][frame] / scale + position[frame][c]
void addPositionalEmbedding(const std::int32_t* conv2, std::size_t frame, double scale, const float* position,
                            float* residualRow);

// Normalizes CHANNELS values to zero mean and unit variance, then applies weight and bias
void layerNorm(const float* in, const float* weight, const float* bias, float* out);

class EncoderFront : public Background {
   public:
    EncoderFront(const std::int32_t* conv2, const std::vector<float>& position, const std::vector<float>& weight,
                 const std::vector<float>& bias, double scale)
        : residual(FRAMES * CHANNELS), normed(FRAMES * CHANNELS), conv2(conv2), position(position), weight(weight),
          bias(bias), scale(scale) {}

    void columnsReady(std::size_t columns) override { ready = columns; }

    bool step() override {
        if (next >= ready) return false;
        float* row = &residual[next * CHANNELS];
        addPositionalEmbedding(conv2, next, scale, position.data(), row);
        layerNorm(row, weight.data(), bias.data(), &normed[next * CHANNELS]);
        next++;
        return true;
    }

    // Processes whatever is left
    void finish() {
        while (step()) {}
    }

    std::vector<float> residual;  // FRAMES x CHANNELS, positional embedding output
    std::vector<float> normed;    // FRAMES x CHANNELS, LayerNorm output

   private:
    const std::int32_t* conv2;  // CHANNELS x FRAMES
    const std::vector<float>&position, &weight, &bias;
    double scale;
    std::size_t ready = 0, next = 0;
};

}  // namespace ML
