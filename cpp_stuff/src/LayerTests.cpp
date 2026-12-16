// Each layer on its own, fed with the expected output of the layer before it

#include <algorithm>
#include <cmath>

#include "Compare.h"
#include "io/FileIO.h"
#include "layers/EncoderFront.h"
#include "layers/Layers.h"
#include "layers/scales.h"

namespace ML {

// Contents of cpp_stuff/data/, uploaded with: ./scripts/upload_data
static const std::string DATA = "/data";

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


// conv2 (from the expected conv1 output), then positional embedding and LayerNorm in software.
// Runs twice: software after conv2 has finished, then software alongside conv2.
static void testConv2AndSoftware() {
    constexpr std::size_t IN = Conv2Data::IN_H * Conv2Data::IN_W;
    constexpr std::size_t OUT = Conv2Data::FILTERS * Conv2Data::OUT_W;

    Conv2Data data;
    data.input = loadBinary<std::int8_t>(DATA + "/feature_maps/01_conv1_features/conv1_output_int8.bin", IN);
    data.weights = loadBinary<std::int8_t>(DATA + "/quantized_weights/conv2_weights.bin",
                                           Conv2Data::FILTERS * Conv2Data::FILTER_H * Conv2Data::FILTER_W);
    data.biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/conv2_biases.bin", Conv2Data::FILTERS);
    const auto position = loadBinary<float>(DATA + "/quantized_weights/pos_embedding.bin", FRAMES * CHANNELS);
    const auto weight = loadBinary<float>(DATA + "/quantized_weights/first_LN.bin", CHANNELS);
    const auto bias = loadBinary<float>(DATA + "/quantized_biases/first_LN.bin", CHANNELS);
    const auto expected =
        loadBinary<std::int32_t>(DATA + "/feature_maps/02_conv2_features/conv2_output_int32.bin", OUT);
    const auto expectedPosition = loadBinary<float>(
        DATA + "/feature_maps/03_pos_embedding_features/pos_embedding_output_fp32.bin", FRAMES * CHANNELS);
    const auto expectedNormed = loadBinary<float>(
        DATA + "/feature_maps/04_first_LN_features/first_LN_output_fp32.bin", FRAMES * CHANNELS);
    const double scale = SW_VALS[1] * SI_VALS[1];  // conv2 output = real value * scale

    float total[2];
    for (int parallel = 0; parallel < 2; parallel++) {
        const std::string mode = parallel ? "parallel" : "sequential";
        std::vector<std::int32_t> output(OUT);
        EncoderFront software(output.data(), position, weight, bias, scale);

        Timer timer(mode);
        Timer convTimer("conv2");
        timer.start();
        convTimer.start();
        runConv2(data, output, parallel ? &software : nullptr);
        convTimer.stop();
        software.columnsReady(FRAMES);
        software.finish();
        timer.stop();
        total[parallel] = timer.milliseconds;

        logInfo(mode + ": conv2 " + std::to_string(convTimer.milliseconds) + " ms, then software left over " +
                std::to_string(timer.milliseconds - convTimer.milliseconds) + " ms, total " +
                std::to_string(timer.milliseconds) + " ms");
        compare(mode + " conv2", output, expected, 0);
        compareFloat(mode + " positional embedding", software.residual, expectedPosition);
        compareFloat(mode + " LayerNorm", software.normed, expectedNormed);
    }
    logInfo("parallel is " + std::to_string(total[0] - total[1]) + " ms faster");
}

// q_proj, k_proj, v_proj, each from the expected output of the first LayerNorm
static void testProjections() {
    constexpr std::size_t N = ProjectionData::FEATURES, SIZE = ProjectionData::ROWS * N;
    const auto normed =
        loadBinary<float>(DATA + "/feature_maps/04_first_LN_features/first_LN_output_fp32.bin", SIZE);

    ProjectionData data;
    data.input.resize(SIZE);
    for (std::size_t i = 0; i < SIZE; i++) {
        const double value = std::nearbyint(SI_VALS[2] * normed[i]);
        data.input[i] = static_cast<std::int8_t>(std::max(-128.0, std::min(127.0, value)));
    }

    const struct {
        const char* name;
        const char* folder;
        std::size_t index;  // into scales.h
        bool bias;
    } layers[] = {{"q", "05_q_proj_features", 2, true},
                  {"k", "06_k_proj_features", 3, false},
                  {"v", "07_v_proj_features", 4, true}};

    for (const auto& layer : layers) {
        const std::string name = std::string(layer.name) + "_proj";
        const auto weights = loadBinary<std::int8_t>(DATA + "/quantized_weights/" + name + "_weights.bin", N * N);
        data.weights.assign(weights.begin(), weights.end());
        data.biases.clear();
        if (layer.bias) data.biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/" + name + "_biases.bin", N);
        // the output scale of q_proj is the input scale of Q (index + 3), same for k and v
        data.multiplier = SI_VALS[layer.index + 3] / (SW_VALS[layer.index] * SI_VALS[layer.index]);
        const auto expected = loadBinary<std::int8_t>(
            DATA + "/feature_maps/" + layer.folder + "/" + name + "_output_int8.bin", SIZE);

        std::vector<std::int8_t> output(SIZE);
        Timer timer(name);
        timer.start();
        runProjection(data, output);
        timer.stop();
        logInfo(name + " took " + std::to_string(timer.milliseconds) + " ms");
        compare(name, output, expected, 0);
        if (layer.bias) {  // adding the bias after requantization is not exact
            int worst = 0;
            for (std::size_t i = 0; i < SIZE; i++) worst = std::max(worst, std::abs(output[i] - expected[i]));
            logInfo(name + ": largest difference " + std::to_string(worst));
        }
    }
}

// Q * K^T in the accelerator, softmax and * V in software alongside, the heads joined into int8.
// Inputs are the expected outputs of the projections
static void testAttention() {
    constexpr std::size_t FRAMES = AttentionData::FRAMES, HEAD = AttentionData::HEAD;
    constexpr std::size_t IN = FRAMES * AttentionData::HEADS * HEAD;
    AttentionData data;
    const auto q = loadBinary<std::int8_t>(DATA + "/feature_maps/05_q_proj_features/q_proj_output_int8.bin", IN);
    const auto k = loadBinary<std::int8_t>(DATA + "/feature_maps/06_k_proj_features/k_proj_output_int8.bin", IN);
    const auto v = loadBinary<std::int8_t>(DATA + "/feature_maps/07_v_proj_features/v_proj_output_int8.bin", IN);
    data.q.assign(q.begin(), q.end());
    data.k.assign(k.begin(), k.end());
    const double scoreScale = SI_VALS[5] * SI_VALS[6];  // S_q * S_k
    const double multiplier = SI_VALS[8] / SI_VALS[7];  // S_o / S_v

    Timer alone("qkt");
    alone.start();
    runQKt(data, 0, nullptr);
    alone.stop();
    logInfo("Q K^T of one head with no software: " + std::to_string(alone.milliseconds) + " ms");

    std::vector<std::int8_t> output(IN);
    float total = 0;
    for (std::size_t head = 0; head < AttentionData::HEADS; head++) {
        const std::string name = "head " + std::to_string(head);
        AttentionV attention(v, head, scoreScale, multiplier, output);
        Timer timer(name);
        timer.start();
        runQKt(data, head, &attention);
        timer.stop();
        total += timer.milliseconds;
        logInfo(name + ": Q K^T, softmax and V " + std::to_string(timer.milliseconds) + " ms");
        compareFloat(name + " P*V", attention.pv,
                     loadBinary<float>(DATA + "/feature_maps/10_attn_V_features/attn_V_output_fp32_head" +
                                           std::to_string(head) + ".bin",
                                       FRAMES * HEAD));
    }
    logInfo("attention, all 6 heads: " + std::to_string(total) + " ms");

    const auto expected =
        loadBinary<std::int8_t>(DATA + "/feature_maps/10_attn_V_features/attn_V_output_int8.bin", IN);
    compare("joined int8", output, expected, 0);
}

// out_proj from the expected attention output, then residual and LayerNorm in software, after and alongside
static void testOutProj() {
    constexpr std::size_t N = OutProjData::FEATURES, SIZE = OutProjData::ROWS * N;
    OutProjData data;
    const auto input =
        loadBinary<std::int8_t>(DATA + "/feature_maps/10_attn_V_features/attn_V_output_int8.bin", SIZE);
    const auto weights = loadBinary<std::int8_t>(DATA + "/quantized_weights/out_proj_weights.bin", N * N);
    data.input.assign(input.begin(), input.end());
    data.weights.assign(weights.begin(), weights.end());
    const auto biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/out_proj_biases.bin", N);
    const auto weight = loadBinary<float>(DATA + "/quantized_weights/second_LN.bin", N);
    const auto bias = loadBinary<float>(DATA + "/quantized_biases/second_LN.bin", N);
    const auto previous = loadBinary<float>(
        DATA + "/feature_maps/03_pos_embedding_features/pos_embedding_output_fp32.bin", SIZE);
    const auto expected =
        loadBinary<std::int32_t>(DATA + "/feature_maps/11_out_proj_features/out_proj_output_int32.bin", SIZE);
    const auto expectedResidual = loadBinary<float>(
        DATA + "/feature_maps/12_first_residual_features/first_residual_output_fp32.bin", SIZE);
    const auto expectedNormed =
        loadBinary<float>(DATA + "/feature_maps/13_second_LN_features/second_LN_output_fp32.bin", SIZE);
    const double scale = SW_VALS[8] * SI_VALS[8];  // out_proj output = real value * scale

    for (int parallel = 0; parallel < 2; parallel++) {
        const std::string mode = parallel ? "parallel" : "sequential";
        std::vector<std::int32_t> output(SIZE);
        ResidualNorm software(output, biases, previous, weight, bias, scale);

        Timer timer(mode);
        Timer accelTimer("out_proj");
        timer.start();
        accelTimer.start();
        runOutProj(data, output, parallel ? &software : nullptr);
        accelTimer.stop();
        software.rowsReady(OutProjData::ROWS);
        software.finish();
        timer.stop();

        logInfo(mode + ": out_proj " + std::to_string(accelTimer.milliseconds) + " ms, then software left over " +
                std::to_string(timer.milliseconds - accelTimer.milliseconds) + " ms, total " +
                std::to_string(timer.milliseconds) + " ms");
        compare(mode + " out_proj", output, expected, 0);
        compareFloat(mode + " residual", software.residual, expectedResidual);
        compareFloat(mode + " second LayerNorm", software.normed, expectedNormed);
    }
}

static void loadInto(DmaBuffer<std::int8_t>& buffer, const std::string& path, std::size_t size) {
    const auto data = loadBinary<std::int8_t>(DATA + path, size);
    buffer.assign(data.begin(), data.end());
}

// fc1 from the expected second LayerNorm output, software after and alongside
static void testFc1() {
    constexpr std::size_t IN = MlpRows * 384, OUT = MlpRows * 1536;
    const auto normed =
        loadBinary<float>(DATA + "/feature_maps/13_second_LN_features/second_LN_output_fp32.bin", IN);
    DmaBuffer<std::int8_t> input(IN), weights;
    for (std::size_t i = 0; i < IN; i++) {
        const double value = std::nearbyint(SI_VALS[9] * normed[i]);
        input[i] = static_cast<std::int8_t>(std::max(-128.0, std::min(127.0, value)));
    }
    loadInto(weights, "/quantized_weights/fc1_weights.bin", 1536 * 384);
    const auto biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/fc1_biases.bin", 1536);
    const auto expected = loadBinary<std::int8_t>(DATA + "/feature_maps/14_fc1_features/fc1_output_int8.bin", OUT);
    const double multiplier = SI_VALS[10] / (SW_VALS[9] * SI_VALS[9]);

    for (int parallel = 0; parallel < 2; parallel++) {
        const std::string mode = parallel ? "parallel" : "sequential";
        std::vector<std::int8_t> output(OUT);
        Fc1Software software(output, biases, multiplier);

        Timer timer(mode);
        Timer accelTimer("fc1");
        timer.start();
        accelTimer.start();
        runFc1(input, weights, multiplier, fc1Step(biases, multiplier), output, parallel ? &software : nullptr);
        accelTimer.stop();
        software.tilesReady(4 * ((MlpRows + 63) / 64));
        software.finish();
        timer.stop();

        logInfo(mode + ": fc1 " + std::to_string(accelTimer.milliseconds) + " ms, then software left over " +
                std::to_string(timer.milliseconds - accelTimer.milliseconds) + " ms, total " +
                std::to_string(timer.milliseconds) + " ms");
        compare(mode + " fc1", output, expected, SZ_VALS[10]);
        int worst = 0;
        for (std::size_t i = 0; i < OUT; i++) worst = std::max(worst, std::abs(output[i] - expected[i]));
        logInfo(mode + " fc1: largest difference " + std::to_string(worst));
    }
}

// fc2 from the expected fc1 output, then the second residual
static void testFc2() {
    constexpr std::size_t IN = MlpRows * 1536, OUT = MlpRows * 384;
    DmaBuffer<std::int8_t> input, weights;
    loadInto(input, "/feature_maps/14_fc1_features/fc1_output_int8.bin", IN);
    loadInto(weights, "/quantized_weights/fc2_weights.bin", 384 * 1536);
    const auto biases = loadBinary<std::int32_t>(DATA + "/quantized_biases/fc2_biases.bin", 384);
    const auto previous = loadBinary<float>(
        DATA + "/feature_maps/12_first_residual_features/first_residual_output_fp32.bin", OUT);
    const auto expected =
        loadBinary<std::int32_t>(DATA + "/feature_maps/15_fc2_features/fc2_output_int32.bin", OUT);
    const double scale = SW_VALS[10] * SI_VALS[10];  // fc2 output = real value * scale
    // there is no reference file for the second residual, so it is derived from the fc2 reference
    std::vector<float> expectedResidual(OUT);
    for (std::size_t i = 0; i < OUT; i++) expectedResidual[i] = previous[i] + static_cast<float>(expected[i] / scale);

    for (int parallel = 0; parallel < 2; parallel++) {
        const std::string mode = parallel ? "parallel" : "sequential";
        std::vector<std::int32_t> output(OUT);
        Fc2Software software(output, biases, previous, scale);

        Timer timer(mode);
        Timer accelTimer("fc2");
        timer.start();
        accelTimer.start();
        runFc2(input, weights, output, parallel ? &software : nullptr);
        accelTimer.stop();
        software.tilesReady(4 * ((MlpRows + 63) / 64));
        software.finish();
        timer.stop();

        logInfo(mode + ": fc2 " + std::to_string(accelTimer.milliseconds) + " ms, then software left over " +
                std::to_string(timer.milliseconds - accelTimer.milliseconds) + " ms, total " +
                std::to_string(timer.milliseconds) + " ms");
        compare(mode + " fc2", output, expected, 0);
        compareFloat(mode + " second residual", software.residual, expectedResidual);
    }
}

void runLayerTests() {
    testConv1();
    testConv2AndSoftware();
    testProjections();
    testAttention();
    testOutProj();
    testFc1();
    testFc2();
}

}  // namespace ML
