#include "EncoderFront.h"

namespace ML {

// Reading one column of conv2 per frame is the transpose
void addPositionalEmbedding(const std::int32_t* conv2, std::size_t frame, double scale, const float* position,
                            float* residualRow) {
    const double inverse = 1.0 / scale;
    for (std::size_t c = 0; c < CHANNELS; c++)
        residualRow[c] = static_cast<float>(conv2[c * FRAMES + frame] * inverse) + position[frame * CHANNELS + c];
}

}  // namespace ML
