#pragma once

// One function per layer. Each lives in its own .cpp in this folder.

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <vector>

#include "../hw/Background.h"
#include "../hw/Dma.h"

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

// Data of conv2: stride 2, padding 1
struct Conv2Data {
    static constexpr std::size_t IN_H = 384, IN_W = 3000, OUT_W = 1500;
    static constexpr std::size_t FILTERS = 384, FILTER_H = 384, FILTER_W = 3;

    std::vector<std::int8_t> input;    // IN_H x IN_W (conv1's output), not padded
    std::vector<std::int8_t> weights;  // FILTERS x FILTER_H x FILTER_W
    std::vector<std::int32_t> biases;  // FILTERS
};

// Fills output (FILTERS x OUT_W, int32 after ReLU, not requantized).
// `background` is worked on whenever the CPU would otherwise wait, and told when columns are complete
bool runConv2(const Conv2Data& data, std::vector<std::int32_t>& output, Background* background = nullptr);

// One of q_proj, k_proj, v_proj
struct ProjectionData {
    static constexpr std::size_t ROWS = 1500, FEATURES = 384;

    DmaBuffer<std::int8_t> input;      // ROWS x FEATURES, zero point 0
    DmaBuffer<std::int8_t> weights;    // FEATURES x FEATURES, [output][input]
    std::vector<std::int32_t> biases;  // one per output column, empty for k_proj
    double multiplier;                 // S_out / (S_w * S_in)
};

// Fills output (ROWS x FEATURES, int8, zero point 0)
bool runProjection(const ProjectionData& data, std::vector<std::int8_t>& output);

// Attention of one encoder block
struct AttentionData {
    static constexpr std::size_t FRAMES = 1500, HEAD = 64, HEADS = 6;

    DmaBuffer<std::int8_t> q, k;  // FRAMES x (HEADS * HEAD), outputs of q_proj and k_proj
};

// Q * K^T scores of a group of rows: `rows` query rows x all FRAMES keys, not yet >> 3. They are stored as
// the accelerator's tiles, one after another: each is SCORE_TILE_W keys wide (the last may be narrower)
// and takes SCORE_ROWS rows of memory. rows is a multiple of 4
constexpr std::size_t SCORE_TILE_W = 192, SCORE_ROWS = 64;
struct ScoreTiles {
    const std::int32_t* values;
    std::size_t firstRow, rows;
};

// Works through one group of rows at a time. The values stay valid until the next submit
class TileConsumer : public Background {
   public:
    virtual void submit(const ScoreTiles& scores) = 0;
    void finish() {
        while (step()) {}
    }
};

// softmax((scores >> 3) / scoreScale) * V of one head, requantized with `multiplier` into the head's columns
// of `output` (FRAMES x 384)
class AttentionV : public TileConsumer {
   public:
    // v is the output of v_proj (FRAMES x 384)
    AttentionV(const std::vector<std::int8_t>& v, std::size_t head, double scoreScale, double multiplier,
               std::vector<std::int8_t>& output);

    void submit(const ScoreTiles& scores) override;
    bool step() override;  // 4 rows of the group

    std::vector<float> pv;  // FRAMES x HEAD, P * V before requantization

   private:
    std::size_t head;
    std::vector<float> values;  // V of this head, FRAMES x HEAD
    std::vector<std::int8_t>& output;
    float inverseScale;
    double multiplier;
    ScoreTiles job{};
    std::size_t done = 0;  // rows of the job
};

// Computes Q * K^T of one head tile by tile and hands the scores of each group of rows to `consumer`,
// which may be null
bool runQKt(const AttentionData& data, std::size_t head, TileConsumer* consumer);

// out_proj and what follows it
struct OutProjData {
    static constexpr std::size_t ROWS = 1500, FEATURES = 384;

    DmaBuffer<std::int8_t> input;    // ROWS x FEATURES, the joined attention output
    DmaBuffer<std::int8_t> weights;  // FEATURES x FEATURES, [output][input]
};

// Software after out_proj, one row per step: add the column biases, residual = previous + y / scale, LayerNorm
class ResidualNorm : public Background {
   public:
    // previous is the positional embedding output, scale is S_w * S_in
    ResidualNorm(std::vector<std::int32_t>& output, const std::vector<std::int32_t>& biases,
                 const std::vector<float>& previous, const std::vector<float>& weight, const std::vector<float>& bias,
                 double scale)
        : residual(OutProjData::ROWS * OutProjData::FEATURES), normed(OutProjData::ROWS * OutProjData::FEATURES),
          output(output), biases(biases), previous(previous), weight(weight), bias(bias), inverseScale(1.0 / scale) {}

    void rowsReady(std::size_t rows) { ready = rows; }
    bool step() override;
    // Processes whatever is left
    void finish() {
        while (step()) {}
    }

    std::vector<float> residual, normed;  // ROWS x FEATURES

   private:
    std::vector<std::int32_t>& output;  // gets the biases added
    const std::vector<std::int32_t>& biases;
    const std::vector<float>&previous, &weight, &bias;
    double inverseScale;
    std::size_t ready = 0, next = 0;
};

// Fills output (ROWS x FEATURES, int32 without bias). `software` works while tiles compute, may be null
bool runOutProj(const OutProjData& data, std::vector<std::int32_t>& output, ResidualNorm* software);

// --- Classifier head ---
struct ClassifierData {
    static constexpr std::size_t CLASSES = 6236, FEATURES = 4 * 384;

    DmaBuffer<std::int8_t> weights;    // CLASSES x FEATURES, [output][input]
    std::vector<std::int32_t> biases;  // CLASSES
    double inputScale;                 // of the pooled vector, zero point 0
};

// Mean of the first `frames` rows of h (1500 x 384) in 4 equal time segments (software), then the linear
// layer on the accelerator. Returns the int32 logits, one per class
std::vector<std::int32_t> runClassifier(const ClassifierData& data, const std::vector<float>& h, std::size_t frames);

// --- MLP of a block: fc1 and fc2 ---
constexpr std::size_t MlpRows = 1500;
// How much coarser fc1's hardware output has to be so that no value saturates before the bias is added, see
// Mlp.cpp. Depends on the block's most negative bias
inline int fc1Step(const std::vector<std::int32_t>& biases, double multiplier) {
    double lowest = 0;
    for (std::int32_t b : biases) lowest = std::min(lowest, b * multiplier);
    return std::max(1, static_cast<int>(std::ceil((255 - lowest) / 128)));
}

// Software after a matmul, one row of one finished tile per step
class MlpSoftware : public Background {
   public:
    void tilesReady(std::size_t tiles) { ready = tiles; }
    bool step() override;
    // Processes whatever is left
    void finish() {
        while (step()) {}
    }

   private:
    virtual void processRow(std::size_t row, std::size_t part) = 0;  // part: which quarter of the columns
    std::size_t ready = 0, nextTile = 0, nextRow = 0;
};

// Adds the column biases and does the ReLU on fc1's output, in place
class Fc1Software : public MlpSoftware {
   public:
    // multiplier is fc1's S_out / (S_w * S_in)
    Fc1Software(std::vector<std::int8_t>& output, const std::vector<std::int32_t>& biases, double multiplier);


   private:
    void processRow(std::size_t row, std::size_t part) override;
    std::vector<std::int8_t>& output;
    int offset[1536];  // the biases, scaled like the output
    int step_;
};

// Adds the column biases to fc2's output and then the residual: residual = previous + y / scale
class Fc2Software : public MlpSoftware {
   public:
    // previous is the first residual, scale is S_w * S_in
    Fc2Software(std::vector<std::int32_t>& output, const std::vector<std::int32_t>& biases,
                const std::vector<float>& previous, double scale)
        : residual(previous.size()), output(output), biases(biases), previous(previous), inverseScale(1.0 / scale) {}

    // Also LayerNorm each row of the residual once it is complete (the input of the next block)
    void normalizeWith(const std::vector<float>& weight, const std::vector<float>& bias) {
        normed.resize(residual.size());
        normWeight = &weight;
        normBias = &bias;
    }

    std::vector<float> residual;  // 1500 x 384, the output of the block
    std::vector<float> normed;    // LayerNorm of it, only with normalizeWith

   private:
    void processRow(std::size_t row, std::size_t part) override;
    std::vector<std::int32_t>& output;  // gets the biases added
    const std::vector<std::int32_t>& biases;
    const std::vector<float>& previous;
    double inverseScale;
    const std::vector<float>*normWeight = nullptr, *normBias = nullptr;
};

// multiplier is fc1's, step is fc1Step(biases, multiplier).
// input 1500 x 384, weights 1536 x 384. output (1500 x 1536) still needs Fc1Software
bool runFc1(const DmaBuffer<std::int8_t>& input, const DmaBuffer<std::int8_t>& weights, double multiplier, int step,
            std::vector<std::int8_t>& output, Fc1Software* software);
// input 1500 x 1536, weights 384 x 1536. output (1500 x 384, int32) still needs Fc2Software
bool runFc2(const DmaBuffer<std::int8_t>& input, const DmaBuffer<std::int8_t>& weights,
            std::vector<std::int32_t>& output, Fc2Software* software);

}  // namespace ML
