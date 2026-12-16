// Inference: conv1 -> conv2 -> positional embedding -> 4 transformer blocks -> LayerNorm -> classifier, every
// layer fed with the real output of the one before. The expected values come from model/export_block_data.py, which
// runs the int8 Python model on the same input.

#include <algorithm>
#include <cmath>

#include "Compare.h"
#include "io/FileIO.h"
#include "layers/EncoderFront.h"
#include "layers/Layers.h"
#include "layers/block_scales.h"
#include "layers/scales.h"

namespace ML {
namespace {

constexpr std::size_t NUM_BLOCKS = 4;
constexpr std::size_t N = CHANNELS, SIZE = FRAMES * CHANNELS, HIDDEN = 1536;

const std::string DATA = "/data";
const std::string CHAIN = DATA + "/feature_maps/17_chain_features/";

struct Norm {
    std::vector<float> weight, bias;
};

struct BlockData {
    DmaBuffer<std::int8_t> q, k, v, out, fc1, fc2;  // [output][input]
    std::vector<std::int32_t> qBias, vBias, outBias, fc1Bias, fc2Bias;
    Norm first, second;  // the LayerNorms before the attention and before the MLP
};

std::string suffix(std::size_t block) { return block == 0 ? "" : "_block" + std::to_string(block); }

DmaBuffer<std::int8_t> loadWeights(const std::string& name, std::size_t block, std::size_t size) {
    const auto data = loadBinary<std::int8_t>(DATA + "/quantized_weights/" + name + "_weights" + suffix(block) + ".bin", size);
    return DmaBuffer<std::int8_t>(data.begin(), data.end());
}

std::vector<std::int32_t> loadBiases(const std::string& name, std::size_t block, std::size_t size) {
    return loadBinary<std::int32_t>(DATA + "/quantized_biases/" + name + "_biases" + suffix(block) + ".bin", size);
}

Norm loadNorm(const std::string& name, std::size_t block) {
    const std::string file = name + suffix(block) + ".bin";
    return {loadBinary<float>(DATA + "/quantized_weights/" + file, N),
            loadBinary<float>(DATA + "/quantized_biases/" + file, N)};
}

BlockData loadBlock(std::size_t b) {
    BlockData d;
    d.q = loadWeights("q_proj", b, N * N);
    d.k = loadWeights("k_proj", b, N * N);
    d.v = loadWeights("v_proj", b, N * N);
    d.out = loadWeights("out_proj", b, N * N);
    d.fc1 = loadWeights("fc1", b, HIDDEN * N);
    d.fc2 = loadWeights("fc2", b, N * HIDDEN);
    d.qBias = loadBiases("q_proj", b, N);
    d.vBias = loadBiases("v_proj", b, N);
    d.outBias = loadBiases("out_proj", b, N);
    d.fc1Bias = loadBiases("fc1", b, HIDDEN);
    d.fc2Bias = loadBiases("fc2", b, N);
    d.first = loadNorm("first_LN", b);
    d.second = loadNorm("second_LN", b);
    return d;
}

// fp32 -> int8 with zero point 0
DmaBuffer<std::int8_t> quantizeRows(const std::vector<float>& values, double scale) {
    const auto q = quantize(values, scale, 0);
    return DmaBuffer<std::int8_t>(q.begin(), q.end());
}

std::vector<std::int8_t> project(const DmaBuffer<std::int8_t>& input, const DmaBuffer<std::int8_t>& weights,
                                 const std::vector<std::int32_t>& biases, double multiplier) {
    ProjectionData data;
    data.input = input;
    data.weights = weights;
    data.biases = biases;
    data.multiplier = multiplier;
    std::vector<std::int8_t> output(SIZE);
    runProjection(data, output);
    return output;
}

// One transformer block. h is the residual stream (fp32) and normed its LayerNorm for this block; both are
// replaced by the block's output and its LayerNorm with `next`. secondNormed gets the LayerNorm before the MLP
void runBlock(const BlockData& w, const BlockScales& s, const Norm& next, std::vector<float>& h,
              std::vector<float>& normed, std::vector<float>& secondNormed) {
    Timer total("block"), stage("stage");
    total.start();
    const auto lap = [&](float& ms) {
        stage.stop();
        ms = stage.milliseconds;
        stage.start();
    };
    float projections, attention, outProj, fc1, fc2;
    stage.start();

    AttentionData heads;
    std::vector<std::int8_t> values;
    {
        const DmaBuffer<std::int8_t> x = quantizeRows(normed, s.sLn1);
        const auto q = project(x, w.q, w.qBias, s.mQ);
        const auto k = project(x, w.k, {}, s.mK);
        values = project(x, w.v, w.vBias, s.mV);
        heads.q.assign(q.begin(), q.end());
        heads.k.assign(k.begin(), k.end());
    }
    lap(projections);

    OutProjData out;
    {
        std::vector<std::int8_t> joined(SIZE);
        for (std::size_t head = 0; head < AttentionData::HEADS; head++) {
            AttentionV consumer(values, head, s.sQk, s.mAttn, joined);
            runQKt(heads, head, &consumer);
        }
        out.input.assign(joined.begin(), joined.end());
        out.weights = w.out;
    }
    lap(attention);

    std::vector<std::int32_t> accumulators(SIZE);
    ResidualNorm first(accumulators, w.outBias, h, w.second.weight, w.second.bias, s.sOutProj);
    runOutProj(out, accumulators, &first);
    first.finish();
    secondNormed = first.normed;
    lap(outProj);

    std::vector<std::int8_t> hidden(FRAMES * HIDDEN);
    {
        Fc1Software software(hidden, w.fc1Bias, s.mFc1);
        runFc1(quantizeRows(first.normed, s.sLn2), w.fc1, s.mFc1, fc1Step(w.fc1Bias, s.mFc1), hidden, &software);
        software.finish();
    }
    lap(fc1);

    Fc2Software second(accumulators, w.fc2Bias, first.residual, s.sFc2);
    second.normalizeWith(next.weight, next.bias);
    runFc2(DmaBuffer<std::int8_t>(hidden.begin(), hidden.end()), w.fc2, accumulators, &second);
    second.finish();
    h = std::move(second.residual);
    normed = std::move(second.normed);
    lap(fc2);

    total.stop();
    logInfo("  q/k/v " + std::to_string(projections) + " ms, attention " + std::to_string(attention) +
            " ms, out_proj " + std::to_string(outProj) + " ms, fc1 " + std::to_string(fc1) + " ms, fc2 " +
            std::to_string(fc2) + " ms; total " + std::to_string(total.milliseconds) + " ms");
}

void report(const std::string& name, const std::vector<float>& actual, const std::string& file) {
    compareFloat(name, actual, loadBinary<float>(CHAIN + file, actual.size()));
}

}  // namespace

void runInference() {
    Conv1Data conv1;
    conv1.input = quantize(
        loadBinary<float>(DATA + "/model_input_fp32.bin", Conv1Data::IN_H * Conv1Data::IN_W), SI_VALS[0], SZ_VALS[0]);
    conv1.weights = loadBinary<std::int8_t>(DATA + "/quantized_weights/conv1_weights.bin",
                                            Conv1Data::FILTERS * Conv1Data::FILTER_H * Conv1Data::FILTER_W);
    conv1.biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/conv1_biases.bin", Conv1Data::FILTERS);
    Conv2Data conv2;
    conv2.weights = loadBinary<std::int8_t>(DATA + "/quantized_weights/conv2_weights.bin",
                                            Conv2Data::FILTERS * Conv2Data::FILTER_H * Conv2Data::FILTER_W);
    conv2.biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/conv2_biases.bin", Conv2Data::FILTERS);
    const auto position = loadBinary<float>(DATA + "/quantized_weights/pos_embedding.bin", SIZE);
    std::vector<BlockData> blocks;
    for (std::size_t b = 0; b < NUM_BLOCKS; b++) blocks.push_back(loadBlock(b));
    const Norm last = loadNorm("final_LN", 0);  // LayerNorm after the last block
    ClassifierData head;
    {
        const auto weights = loadBinary<std::int8_t>(DATA + "/quantized_weights/classifier_weights.bin",
                                                     ClassifierData::CLASSES * ClassifierData::FEATURES);
        head.weights.assign(weights.begin(), weights.end());
    }
    head.biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/classifier_biases.bin", ClassifierData::CLASSES);
    head.inputScale = CLASSIFIER_S_IN;
    // surah and ayah of every class
    const auto ayahs = loadBinary<std::int32_t>(DATA + "/quantized_weights/class_ayahs.bin", 2 * ClassifierData::CLASSES);
    const auto validFrames = loadBinary<std::int32_t>(DATA + "/model_input_valid_length.bin", 1)[0];
    logInfo("Loaded the weights of " + std::to_string(NUM_BLOCKS) + " blocks");

    Timer all("inference"), stage("conv");
    float milliseconds = 0;
    std::vector<float> h, normed, secondNormed;

    all.start();
    stage.start();
    conv2.input.resize(Conv2Data::IN_H * Conv2Data::IN_W);
    runConv1(conv1, conv2.input);
    stage.stop();
    milliseconds += stage.milliseconds;
    logInfo("conv1 " + std::to_string(stage.milliseconds) + " ms");

    stage.start();
    {
        std::vector<std::int32_t> output(Conv2Data::FILTERS * Conv2Data::OUT_W);
        EncoderFront front(output.data(), position, blocks[0].first.weight, blocks[0].first.bias,
                           SW_VALS[1] * SI_VALS[1]);
        runConv2(conv2, output, &front);
        front.columnsReady(FRAMES);
        front.finish();
        h = std::move(front.residual);
        normed = std::move(front.normed);
    }
    stage.stop();
    milliseconds += stage.milliseconds;
    logInfo("conv2, positional embedding, LayerNorm " + std::to_string(stage.milliseconds) + " ms");

    // the expected values are read between the timed parts
    compare("conv1", conv2.input,
            loadBinary<std::int8_t>(DATA + "/feature_maps/01_conv1_features/conv1_output_int8.bin", conv2.input.size()),
            SZ_VALS[1]);

    for (std::size_t b = 0; b < NUM_BLOCKS; b++) {
        const Norm& next = b + 1 < NUM_BLOCKS ? blocks[b + 1].first : last;
        logInfo("block " + std::to_string(b));
        stage.start();
        runBlock(blocks[b], BLOCK_SCALES[b], next, h, normed, secondNormed);
        stage.stop();
        milliseconds += stage.milliseconds;
        report("block " + std::to_string(b) + " output", h, "block" + std::to_string(b) + "_output_fp32.bin");
    }
    report("last block, LayerNorm before the MLP", secondNormed, "last_block_second_LN_fp32.bin");
    report("LayerNorm after the last block", normed, "after_last_block_LN_fp32.bin");
    stage.start();
    const auto logits = runClassifier(head, normed, validFrames);
    const std::size_t best = std::max_element(logits.begin(), logits.end()) - logits.begin();
    stage.stop();
    milliseconds += stage.milliseconds;
    logInfo("classifier " + std::to_string(stage.milliseconds) + " ms");

    compare("logits", logits, loadBinary<std::int32_t>(CHAIN + "logits_int32.bin", logits.size()), 0);
    logInfo("predicted class " + std::to_string(best) + ": surah " + std::to_string(ayahs[2 * best]) + ", ayah " +
            std::to_string(ayahs[2 * best + 1]));
    logInfo("inference, conv1 to class: " + std::to_string(milliseconds) + " ms");
}

}  // namespace ML
