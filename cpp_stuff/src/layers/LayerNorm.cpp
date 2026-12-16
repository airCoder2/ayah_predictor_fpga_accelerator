#include <cmath>

#include "EncoderFront.h"

namespace ML {

void layerNorm(const float* in, const float* weight, const float* bias, float* out) {
    float mean = 0;
    for (std::size_t i = 0; i < CHANNELS; i++) mean += in[i];
    mean /= CHANNELS;

    float variance = 0;
    for (std::size_t i = 0; i < CHANNELS; i++) variance += (in[i] - mean) * (in[i] - mean);
    variance /= CHANNELS;

    const float inverse = 1.0f / std::sqrt(variance + 1e-5f);
    for (std::size_t i = 0; i < CHANNELS; i++) out[i] = (in[i] - mean) * inverse * weight[i] + bias[i];
}

}  // namespace ML
