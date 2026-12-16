"""Quantize the ayah encoder, up to the end of the first transformer block.

    python quantize.py                  print the scales and zero points
    python quantize.py weights conv1    write int8 weights to ../quantized_data/
    python quantize.py block_weights    weights of blocks 1-3 (files end _blockN)
    python quantize.py classifier       int8 classifier + fp32 final LayerNorm
    python quantize.py biases conv1     write int32 effective biases b'
    python quantize.py pos_embedding    write the fp32 positional embedding
    python quantize.py ln_weights       write the fp32 LayerNorm weights
    python quantize.py ln_biases        write the fp32 LayerNorm biases
    python quantize.py model_input [f]  write the fp32 log-mel input of one clip
    python quantize.py conv1_features   run conv1 in integers on model_input_fp32.bin
    python quantize.py conv2_features   run conv2 in integers on the conv1 output
    python quantize.py pos_features     dequantize conv2, transpose, add positions
    python quantize.py first_LN_features  first LayerNorm of block 1
    python quantize.py qkv_features     int8 Q, K and V of block 1
    python quantize.py qkt_features     int32 (Q K^T) >> 3, one file per head
    python quantize.py softmax_features fp32 attention probabilities per head
    python quantize.py attn_v_features  fp32 P @ V per head, before requantizing
    python quantize.py attn_concat_features  join the heads, requantize to int8
    python quantize.py out_proj_features     int32 out_proj, not requantized
    python quantize.py first_residual_features  fp32 residual add after attention
    python quantize.py second_LN_features    second LayerNorm of block 1
    python quantize.py fc1_features          int8 fc1 output after ReLU
    python quantize.py fc2_features          int32 fc2 output, not requantized

Weights:      w = round(S_w * W),  S_w = 127 / max|W|          (no zero point)
Activations:  i = clamp(round(S_i * I + z_i), -128, 127)
  - conv1, conv2 and fc2 inputs: min/max,  S_i = 255 / (hi - lo)
  - all other inputs:            z_i = 0,  S_i = 127 / max(|lo|, |hi|)
lo / hi are the 0.1% / 99.9% points of each clip, averaged over the clips,
collected from the float model with ReLU.
"""

import sys

import torch
from transformers import WhisperProcessor

from inference_ayah import AyahClassifier, MODEL_ID, MODEL_PATH
from run_inference_tlog import HERE, download_samples, load_audio

NUM_CALIB = 100
CALIB_SEED = 1
EVAL_DIR = HERE / "test_samples" / "n100_seed42"   # never calibrate on these
LOW_Q, HIGH_Q = 0.001, 0.999                        # outlier clipping
OUT_DIR = HERE.parent / "quantized_data" / "quantized_weights"
BIAS_DIR = HERE.parent / "quantized_data" / "quantized_biases"

# activation point that feeds each layer
INPUT_OF = {
    "conv1": "conv1_in", "conv2": "conv2_in",
    "q_proj": "ln1_out", "v_proj": "ln1_out", "out_proj": "attn_out",
    "fc1": "ln2_out", "fc2": "fc2_in",
}

# Activation points that need a shifted zero point; all others use z = 0
SHIFTED = ("conv1_in", "conv2_in", "fc2_in")

# Weight tensors up to the end of transformer block 1
WEIGHTS = {
    "conv1": "encoder.conv1.weight",
    "conv2": "encoder.conv2.weight",
    "q_proj": "encoder.layers.0.self_attn.q_proj.weight",
    "k_proj": "encoder.layers.0.self_attn.k_proj.weight",
    "v_proj": "encoder.layers.0.self_attn.v_proj.weight",
    "out_proj": "encoder.layers.0.self_attn.out_proj.weight",
    "fc1": "encoder.layers.0.fc1.weight",
    "fc2": "encoder.layers.0.fc2.weight",
}


def load_state_dict():
    return torch.load(HERE / MODEL_PATH, map_location="cpu", weights_only=True)


def weight_scales(state_dict):
    """name -> (max|W|, S_w)"""
    peaks = {name: state_dict[key].abs().max().item() for name, key in WEIGHTS.items()}
    return {name: (peak, 127 / peak) for name, peak in peaks.items()}


def quantize_weight(state_dict, name):
    scale = weight_scales(state_dict)[name][1]
    quantized = torch.clamp(torch.round(scale * state_dict[WEIGHTS[name]]), -127, 127)
    return quantized.to(torch.int8), scale


def write_biases(name, activations):
    """Write b' = round(S_w * S_i * B) - z_i * sum(w) as little-endian int32.

    One value per output channel (filter); sum(w) runs over all its int8 weights.
    """
    state_dict = load_state_dict()
    weight, s_w = quantize_weight(state_dict, name)
    s_i, z_i = activations[INPUT_OF[name]][2:]
    bias = state_dict[WEIGHTS[name].replace(".weight", ".bias")].double()

    effective = torch.round(s_w * s_i * bias) - z_i * weight.flatten(1).sum(1, dtype=torch.int64)
    assert effective.abs().max() < 2**31
    effective = effective.to(torch.int32)

    BIAS_DIR.mkdir(parents=True, exist_ok=True)
    path = BIAS_DIR / f"{name}_biases.bin"
    path.write_bytes(effective.numpy().astype("<i4").tobytes())
    print(f"{path}: {effective.numel()} x int32, {path.stat().st_size} bytes, "
          f"S_w = {s_w:.4f}, S_i = {s_i:.4f}, z_i = {z_i}, "
          f"range {effective.min().item()} to {effective.max().item()}")


def write_weights(name):
    """Write one weight tensor as raw int8, row-major.

    Conv weights are [filter][height = input channel][width = kernel tap].
    Linear weights are [height = output][width = input] (PyTorch's order), so
    rows 0-63 of q/k/v_proj produce head 0.
    The last index changes fastest.
    """
    quantized, scale = quantize_weight(load_state_dict(), name)
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    path = OUT_DIR / f"{name}_weights.bin"
    path.write_bytes(quantized.contiguous().numpy().tobytes())
    print(f"{path}: shape {tuple(quantized.shape)}, {path.stat().st_size} bytes, S_w = {scale:.4f}")


def write_pos_embedding():
    """fp32, [height = frame 1500][width = feature 384], row-major, not quantized."""
    table = load_state_dict()["encoder.embed_positions.weight"]
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    path = OUT_DIR / "pos_embedding.bin"
    path.write_bytes(table.contiguous().numpy().astype("<f4").tobytes())
    print(f"{path}: shape {tuple(table.shape)}, {path.stat().st_size} bytes")


# LayerNorm tensors (kept fp32), file name -> checkpoint prefix
LAYER_NORMS = {
    "first_LN": "encoder.layers.0.self_attn_layer_norm",    # before attention
    "second_LN": "encoder.layers.0.final_layer_norm",       # before the MLP
}


def write_ln_weights():
    """fp32, one value per column (384)."""
    state_dict = load_state_dict()
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    for name, prefix in LAYER_NORMS.items():
        values = state_dict[prefix + ".weight"]
        path = OUT_DIR / f"{name}.bin"
        path.write_bytes(values.contiguous().numpy().astype("<f4").tobytes())
        print(f"{path}: {values.numel()} x float32, {path.stat().st_size} bytes")


def write_ln_biases():
    """fp32, one value per column (384). Same file names as the weights."""
    state_dict = load_state_dict()
    BIAS_DIR.mkdir(parents=True, exist_ok=True)
    for name, prefix in LAYER_NORMS.items():
        values = state_dict[prefix + ".bias"]
        path = BIAS_DIR / f"{name}.bin"
        path.write_bytes(values.contiguous().numpy().astype("<f4").tobytes())
        print(f"{path}: {values.numel()} x float32, {path.stat().st_size} bytes")


INPUT_DIR = HERE.parent / "quantized_data"
PROJ_DIRS = {"q": "05_q_proj_features", "k": "06_k_proj_features", "v": "07_v_proj_features"}
SAMPLE_CLIP = "everyayah_dataset/002145.mp3"   # 29.98 s, surah 2 ayah 145


def write_model_input(clip=SAMPLE_CLIP):
    """fp32 log-mel, [height = 80 mel bins][width = 3000 frames], row-major."""
    processor = WhisperProcessor.from_pretrained(MODEL_ID)
    features = processor(
        load_audio(HERE / clip), sampling_rate=16000, return_tensors="pt"
    ).input_features[0]
    INPUT_DIR.mkdir(parents=True, exist_ok=True)
    path = INPUT_DIR / "model_input_fp32.bin"
    path.write_bytes(features.contiguous().numpy().astype("<f4").tobytes())
    print(f"{path}: {clip}, shape {tuple(features.shape)}, {path.stat().st_size} bytes")


def write_conv1_features():
    """Integer reference for conv1, using only the .bin files and the scales.

    Output: int8, [height = 384 filters][width = 3000 frames], row-major,
    after ReLU and requantization to conv2's input scale and zero point.
    """
    activations = activation_scales(calibration_stats())
    s_in, z_in = activations["conv1_in"][2:]
    s_out, z_out = activations["conv2_in"][2:]
    s_w = weight_scales(load_state_dict())["conv1"][1]
    multiplier = s_out / (s_w * s_in)

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    x = read(INPUT_DIR / "model_input_fp32.bin", torch.float32).reshape(80, 3000)
    weights = read(OUT_DIR / "conv1_weights.bin", torch.int8).reshape(384, 80, 3)
    biases = read(BIAS_DIR / "conv1_biases.bin", torch.int32)

    # input to int8, padded with its zero point on both sides of the time axis
    q_in = torch.clamp(torch.round(s_in * x.double()) + z_in, -128, 127)
    q_in = torch.nn.functional.pad(q_in, (1, 1), value=z_in)
    # float64 holds these integers exactly
    acc = torch.nn.functional.conv1d(q_in[None], weights.double(), biases.double())[0]
    assert acc.abs().max() < 2**31
    acc = torch.clamp(acc, min=0)                                   # ReLU
    out = torch.clamp(torch.round(acc * multiplier) + z_out, -128, 127).to(torch.int8)

    path = INPUT_DIR / "feature_maps" / "01_conv1_features" / "conv1_output_int8.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes")
    print(f"S_in {s_in!r} z_in {z_in} S_w {s_w!r} S_out {s_out!r} z_out {z_out}")
    print(f"multiplier {multiplier!r}")


def write_conv2_features():
    """Integer reference for conv2: int32, after ReLU, not requantized.

    [height = 384 filters][width = 1500 frames], row-major.
    Real value = output / (S_w * S_i). Needs no calibration: z = -128 is fixed.
    """
    z_in = -128
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    q_in = read(features / "01_conv1_features" / "conv1_output_int8.bin", torch.int8).reshape(384, 3000)
    weights = read(OUT_DIR / "conv2_weights.bin", torch.int8).reshape(384, 384, 3)
    biases = read(BIAS_DIR / "conv2_biases.bin", torch.int32)

    padded = torch.nn.functional.pad(q_in.double(), (1, 1), value=z_in)
    acc = torch.nn.functional.conv1d(padded[None], weights.double(), biases.double(), stride=2)[0]
    assert acc.abs().max() < 2**31
    out = torch.clamp(acc, min=0).to(torch.int32)                    # ReLU

    path = features / "02_conv2_features" / "conv2_output_int32.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().astype("<i4").tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, max {out.max().item()}")


def write_pos_features():
    """fp32 residual stream before block 1.

    [height = 1500 frames][width = 384 features], row-major.
    value[t][f] = float(conv2[f][t] / (S_w * S_i)) + pos[t][f]
    """
    s_in = activation_scales(calibration_stats())["conv2_in"][2]
    scale = weight_scales(load_state_dict())["conv2"][1] * s_in
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    conv2 = read(features / "02_conv2_features" / "conv2_output_int32.bin", torch.int32).reshape(384, 1500)
    positions = read(OUT_DIR / "pos_embedding.bin", torch.float32).reshape(1500, 384)
    out = (conv2.double() / scale).float().t() + positions

    path = features / "03_pos_embedding_features" / "pos_embedding_output_fp32.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().astype("<f4").tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
          f"range {out.min().item():.4f} to {out.max().item():.4f}, S_w*S_i = {scale!r}")


def write_first_ln_features():
    """fp32 LayerNorm of the positional embedding output, [1500][384].

    Each row (frame) is normalized over its 384 values, eps = 1e-5.
    """
    features = INPUT_DIR / "feature_maps"

    def read(path):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=torch.float32)

    h = read(features / "03_pos_embedding_features" / "pos_embedding_output_fp32.bin").reshape(1500, 384)
    weight = read(OUT_DIR / "first_LN.bin")
    bias = read(BIAS_DIR / "first_LN.bin")
    out = torch.nn.functional.layer_norm(h, (384,), weight, bias, 1e-5)

    path = features / "04_first_LN_features" / "first_LN_output_fp32.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().astype("<f4").tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
          f"range {out.min().item():.4f} to {out.max().item():.4f}")


def write_qkv_features():
    """Integer reference for q/k/v_proj: int8, [1500 frames][384], row-major.

    Input is the first LayerNorm output quantized with z = 0. Each output is
    requantized with multiplier S_out / (S_w * S_in), also z = 0.
    """
    activations = activation_scales(calibration_stats())
    s_in = activations["ln1_out"][2]
    scales = weight_scales(load_state_dict())
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    x = read(features / "04_first_LN_features" / "first_LN_output_fp32.bin",
             torch.float32).reshape(1500, 384)
    q_in = torch.clamp(torch.round(s_in * x.double()), -128, 127)
    print(f"S_in {s_in!r}")

    for name in ("q", "k", "v"):
        weights = read(OUT_DIR / f"{name}_proj_weights.bin", torch.int8).reshape(384, 384)
        acc = q_in @ weights.double()               # [in][out] layout: Y = X @ W
        if name != "k":                             # k_proj has no bias
            acc += read(BIAS_DIR / f"{name}_proj_biases.bin", torch.int32).double()
        assert acc.abs().max() < 2**31
        multiplier = activations[name][2] / (scales[f"{name}_proj"][1] * s_in)
        out = torch.clamp(torch.round(acc * multiplier), -128, 127).to(torch.int8)

        path = features / PROJ_DIRS[name] / f"{name}_proj_output_int8.bin"
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(out.contiguous().numpy().tobytes())
        print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
              f"S_out {activations[name][2]!r}, multiplier {multiplier!r}, "
              f"clamped {100 * (acc * multiplier).abs().gt(127.5).double().mean().item():.3f}%")


def write_qkt_features():
    """int32 attention scores (Q K^T) >> 3, i.e. divided by sqrt(64) = 8.

    One file per head, [query frame 1500][key frame 1500], row-major. The shift
    rounds toward minus infinity. Float score = value / (S_q * S_k).
    """
    features = INPUT_DIR / "feature_maps"

    def read(name, head):
        data = bytearray((features / PROJ_DIRS[name] / f"{name}_proj_output_int8.bin").read_bytes())
        matrix = torch.frombuffer(data, dtype=torch.int8).reshape(1500, 384)
        return matrix[:, 64 * head:64 * head + 64].double()    # head = 64 columns

    out_dir = features / "08_QKt_features"
    out_dir.mkdir(parents=True, exist_ok=True)
    for head in range(6):
        acc = (read("q", head) @ read("k", head).T).to(torch.int32)    # exact in float64
        out = acc >> 3
        path = out_dir / f"QKt_output_int32_head{head}.bin"
        path.write_bytes(out.numpy().astype("<i4").tobytes())
        print(f"{path}: 1500 x 1500 int32, {path.stat().st_size} bytes, "
              f"range {out.min().item()} to {out.max().item()}")


def write_softmax_features():
    """fp32 attention probabilities P, one file per head.

    [query frame 1500][key frame 1500], row-major; each row sums to 1.
    score = float(value / (S_q * S_k)), then softmax over the key frames.
    """
    activations = activation_scales(calibration_stats())
    scale = activations["q"][2] * activations["k"][2]
    features = INPUT_DIR / "feature_maps"
    out_dir = features / "09_softmax_features"
    out_dir.mkdir(parents=True, exist_ok=True)
    print(f"S_q*S_k = {scale!r}")

    for head in range(6):
        data = bytearray((features / "08_QKt_features" / f"QKt_output_int32_head{head}.bin").read_bytes())
        values = torch.frombuffer(data, dtype=torch.int32).reshape(1500, 1500)
        out = torch.softmax((values.double() / scale).float(), dim=1)
        path = out_dir / f"softmax_output_fp32_head{head}.bin"
        path.write_bytes(out.contiguous().numpy().astype("<f4").tobytes())
        sums = out.double().sum(1)
        print(f"{path}: {path.stat().st_size} bytes, largest P {out.max().item():.4f}, "
              f"row sums {sums.min().item():.6f} to {sums.max().item():.6f}")


def write_attn_v_features():
    """fp32 P @ V, one file per head: [frame 1500][feature 64], row-major.

    P is fp32 and V is the raw int8, so this is the accumulator before
    requantization. Real value = output / S_v.
    """
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    v = read(features / PROJ_DIRS["v"] / "v_proj_output_int8.bin", torch.int8).reshape(1500, 384)
    out_dir = features / "10_attn_V_features"
    out_dir.mkdir(parents=True, exist_ok=True)
    for head in range(6):
        prob = read(features / "09_softmax_features" / f"softmax_output_fp32_head{head}.bin",
                    torch.float32).reshape(1500, 1500)
        out = prob @ v[:, 64 * head:64 * head + 64].float()
        path = out_dir / f"attn_V_output_fp32_head{head}.bin"
        path.write_bytes(out.contiguous().numpy().astype("<f4").tobytes())
        print(f"{path.name}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
              f"range {out.min().item():.3f} to {out.max().item():.3f}")


def write_attn_concat_features():
    """int8 input of out_proj: [frame 1500][feature 384], row-major.

    Head h fills columns 64h .. 64h+63; value = round(P@V * S_o / S_v).
    """
    activations = activation_scales(calibration_stats())
    s_v, s_o = activations["v"][2], activations["attn_out"][2]
    multiplier = s_o / s_v
    folder = INPUT_DIR / "feature_maps" / "10_attn_V_features"
    heads = [
        torch.frombuffer(bytearray((folder / f"attn_V_output_fp32_head{h}.bin").read_bytes()),
                         dtype=torch.float32).reshape(1500, 64)
        for h in range(6)
    ]
    joined = torch.cat(heads, dim=1).double() * multiplier
    out = torch.clamp(torch.round(joined), -128, 127).to(torch.int8)

    path = folder / "attn_V_output_int8.bin"
    path.write_bytes(out.contiguous().numpy().tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes")
    print(f"S_v {s_v!r} S_o {s_o!r} multiplier {multiplier!r}")
    print(f"clamped {100 * ((joined > 127.5) | (joined < -128.5)).double().mean().item():.3f}%")


def write_out_proj_features():
    """int32 out_proj: [frame 1500][feature 384], row-major.

    acc = o @ W + b', with [in][out] weights. Real value = acc / (S_w * S_o).
    """
    s_o = activation_scales(calibration_stats())["attn_out"][2]
    s_w = weight_scales(load_state_dict())["out_proj"][1]
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    x = read(features / "10_attn_V_features" / "attn_V_output_int8.bin", torch.int8).reshape(1500, 384)
    weights = read(OUT_DIR / "out_proj_weights.bin", torch.int8).reshape(384, 384)
    biases = read(BIAS_DIR / "out_proj_biases.bin", torch.int32)

    acc = x.double() @ weights.double() + biases.double()     # exact integers
    assert acc.abs().max() < 2**31
    out = acc.to(torch.int32)

    path = features / "11_out_proj_features" / "out_proj_output_int32.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().astype("<i4").tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
          f"range {out.min().item()} to {out.max().item()}")
    print(f"S_w {s_w!r} S_o {s_o!r} S_w*S_o {s_w * s_o!r}")


def write_first_residual_features():
    """fp32 [1500][384]: positional embedding output + dequantized out_proj."""
    s_o = activation_scales(calibration_stats())["attn_out"][2]
    scale = weight_scales(load_state_dict())["out_proj"][1] * s_o
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype).reshape(1500, 384)

    h = read(features / "03_pos_embedding_features" / "pos_embedding_output_fp32.bin", torch.float32)
    acc = read(features / "11_out_proj_features" / "out_proj_output_int32.bin", torch.int32)
    out = h + (acc.double() / scale).float()

    path = features / "12_first_residual_features" / "first_residual_output_fp32.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().astype("<f4").tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
          f"range {out.min().item():.4f} to {out.max().item():.4f}, S_w*S_o = {scale!r}")


def write_second_ln_features():
    """fp32 LayerNorm of the first residual output, [1500][384], eps = 1e-5."""
    features = INPUT_DIR / "feature_maps"

    def read(path):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=torch.float32)

    r = read(features / "12_first_residual_features" / "first_residual_output_fp32.bin").reshape(1500, 384)
    weight = read(OUT_DIR / "second_LN.bin")
    bias = read(BIAS_DIR / "second_LN.bin")
    out = torch.nn.functional.layer_norm(r, (384,), weight, bias, 1e-5)

    path = features / "13_second_LN_features" / "second_LN_output_fp32.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().astype("<f4").tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
          f"range {out.min().item():.4f} to {out.max().item():.4f}")


def write_fc1_features():
    """int8 fc1: [frame 1500][feature 1536], row-major.

    Input is the second LayerNorm output quantized with z = 0. After ReLU the
    result is requantized to fc2's input scale and zero point (-128).
    """
    activations = activation_scales(calibration_stats())
    s_in = activations["ln2_out"][2]
    s_out, z_out = activations["fc2_in"][2:]
    s_w = weight_scales(load_state_dict())["fc1"][1]
    multiplier = s_out / (s_w * s_in)
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    x = read(features / "13_second_LN_features" / "second_LN_output_fp32.bin",
             torch.float32).reshape(1500, 384)
    q_in = torch.clamp(torch.round(s_in * x.double()), -128, 127)
    weights = read(OUT_DIR / "fc1_weights.bin", torch.int8).reshape(384, 1536)
    biases = read(BIAS_DIR / "fc1_biases.bin", torch.int32)

    acc = q_in @ weights.double() + biases.double()           # exact integers
    assert acc.abs().max() < 2**31
    acc = torch.clamp(acc, min=0)                             # ReLU
    out = torch.clamp(torch.round(acc * multiplier) + z_out, -128, 127).to(torch.int8)

    path = features / "14_fc1_features" / "fc1_output_int8.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes")
    print(f"S_in {s_in!r} S_w {s_w!r} S_out {s_out!r} z_out {z_out} multiplier {multiplier!r}")
    print(f"clamped at 127: {100 * (torch.round(acc * multiplier) + z_out > 127).double().mean().item():.3f}%")


def write_fc2_features():
    """int32 fc2: [frame 1500][feature 384], row-major.

    acc = fc1 @ W + b' (b' already contains the z = -128 correction).
    Real value = acc / (S_w * S_in).
    """
    s_in = activation_scales(calibration_stats())["fc2_in"][2]
    s_w = weight_scales(load_state_dict())["fc2"][1]
    features = INPUT_DIR / "feature_maps"

    def read(path, dtype):
        return torch.frombuffer(bytearray(path.read_bytes()), dtype=dtype)

    x = read(features / "14_fc1_features" / "fc1_output_int8.bin", torch.int8).reshape(1500, 1536)
    weights = read(OUT_DIR / "fc2_weights.bin", torch.int8).reshape(1536, 384)
    biases = read(BIAS_DIR / "fc2_biases.bin", torch.int32)

    acc = x.double() @ weights.double() + biases.double()     # exact integers
    assert acc.abs().max() < 2**31
    out = acc.to(torch.int32)

    path = features / "15_fc2_features" / "fc2_output_int32.bin"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(out.contiguous().numpy().astype("<i4").tobytes())
    print(f"{path}: shape {tuple(out.shape)}, {path.stat().st_size} bytes, "
          f"range {out.min().item()} to {out.max().item()}")
    print(f"S_w {s_w!r} S_in {s_in!r} S_w*S_in {s_w * s_in!r}")


def write_block_weights(blocks=(1, 2, 3)):
    """Same format as block 0: int8 [output][input] and fp32 LayerNorm weights."""
    state_dict = load_state_dict()
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    for block in blocks:
        for name in ("q_proj", "k_proj", "v_proj", "out_proj", "fc1", "fc2"):
            key = WEIGHTS[name].replace("layers.0.", f"layers.{block}.")
            weight = state_dict[key]
            scale = 127 / weight.abs().max().item()
            quantized = torch.clamp(torch.round(scale * weight), -127, 127).to(torch.int8)
            path = OUT_DIR / f"{name}_weights_block{block}.bin"
            path.write_bytes(quantized.contiguous().numpy().tobytes())
            print(f"{path.name}: shape {tuple(quantized.shape)}, {path.stat().st_size} bytes, S_w = {scale!r}")
        for name, prefix in LAYER_NORMS.items():
            values = state_dict[prefix.replace("layers.0.", f"layers.{block}.") + ".weight"]
            path = OUT_DIR / f"{name}_block{block}.bin"
            path.write_bytes(values.contiguous().numpy().astype("<f4").tobytes())
            print(f"{path.name}: {values.numel()} x float32, {path.stat().st_size} bytes")


def write_classifier():
    """int8 classifier weights [6236 classes][1536], int32 biases.

    Input: pooled vector, quantized with S_in and z = 0, calibrated like the
    other signed activations. acc = W @ x + b'; argmax(acc) is the prediction.
    The final LayerNorm stays fp32 (runs in software).
    """
    state_dict = load_state_dict()
    weight = state_dict["classifier.weight"]
    s_w = 127 / weight.abs().max().item()
    quantized = torch.clamp(torch.round(s_w * weight), -127, 127).to(torch.int8)

    limits = []
    processor = WhisperProcessor.from_pretrained(MODEL_ID)
    model = AyahClassifier(weight.size(0))
    model.load_state_dict(state_dict)
    model.eval()

    def record(module, inputs):
        values = inputs[0].flatten()
        limits.append(tuple(values.kthvalue(max(1, int(p * values.numel())))[0].item()
                            for p in (LOW_Q, HIGH_Q)))

    model.classifier.register_forward_pre_hook(record)
    files = download_samples(
        NUM_CALIB, CALIB_SEED,
        HERE / "test_samples" / f"calib_n{NUM_CALIB}_seed{CALIB_SEED}",
    )
    eval_names = {p.name for p in EVAL_DIR.glob("*.flac")}
    for path in files:
        if path.name in eval_names:
            continue
        try:
            waveform = load_audio(path)
        except Exception as error:
            print(f"skipped unreadable clip {path.name} ({type(error).__name__})")
            continue
        features = processor(waveform, sampling_rate=16000, return_tensors="pt").input_features
        length = torch.tensor([min(1500, max(1, (len(waveform) + 319) // 320))])
        with torch.inference_mode():
            model(features, length)

    low, high = (sum(column) / len(limits) for column in zip(*limits))
    s_in = 127 / max(abs(low), abs(high))
    bias = torch.round(s_w * s_in * state_dict["classifier.bias"].double())
    assert bias.abs().max() < 2**31

    for folder, name, data in (
        (OUT_DIR, "classifier_weights", quantized.contiguous().numpy()),
        (BIAS_DIR, "classifier_biases", bias.numpy().astype("<i4")),
        (OUT_DIR, "final_LN", state_dict["encoder.layer_norm.weight"].numpy().astype("<f4")),
        (BIAS_DIR, "final_LN", state_dict["encoder.layer_norm.bias"].numpy().astype("<f4")),
    ):
        folder.mkdir(parents=True, exist_ok=True)
        path = folder / f"{name}.bin"
        path.write_bytes(data.tobytes())
        print(f"{path}: shape {data.shape}, {data.dtype}, {path.stat().st_size} bytes")
    print(f"calibrated on {len(limits)} clips: lo {low:.4f} hi {high:.4f}")
    print(f"S_w {s_w!r} S_in {s_in!r} z_in 0")


def calibration_stats():
    """Per activation point: (low, high) percentiles for each clip."""
    files = download_samples(
        NUM_CALIB, CALIB_SEED,
        HERE / "test_samples" / f"calib_n{NUM_CALIB}_seed{CALIB_SEED}",
    )
    eval_names = {p.name for p in EVAL_DIR.glob("*.flac")}

    processor = WhisperProcessor.from_pretrained(MODEL_ID)
    model = AyahClassifier(6236)
    model.load_state_dict(load_state_dict())
    model.eval()

    stats = {}

    def record(name, tensor):
        values = tensor.flatten()

        def quantile(q):
            return values.kthvalue(max(1, int(q * values.numel())))[0].item()

        stats.setdefault(name, []).append((quantile(LOW_Q), quantile(HIGH_Q)))

    def on_input(module, name):
        module.register_forward_pre_hook(lambda mod, inputs: record(name, inputs[0]))

    def on_output(module, name):
        module.register_forward_hook(lambda mod, inputs, output: record(name, output))

    encoder = model.encoder
    block = encoder.layers[0]
    attention = block.self_attn
    on_input(encoder.conv1, "conv1_in")
    on_input(encoder.conv2, "conv2_in")
    on_input(attention.q_proj, "ln1_out")      # shared input of q, k, v
    on_output(attention.q_proj, "q")
    on_output(attention.k_proj, "k")
    on_output(attention.v_proj, "v")
    on_input(attention.out_proj, "attn_out")   # concatenated heads
    on_input(block.fc1, "ln2_out")
    on_input(block.fc2, "fc2_in")

    used = 0
    for path in files:
        if path.name in eval_names:
            continue
        try:
            waveform = load_audio(path)
        except Exception as error:
            print(f"skipped unreadable clip {path.name} ({type(error).__name__})")
            continue
        features = processor(
            waveform, sampling_rate=16000, return_tensors="pt"
        ).input_features
        with torch.inference_mode():
            model.encode(features)
        used += 1

    print(f"Calibrated on {used} clips")
    return stats


def activation_scales(stats):
    """name -> (lo, hi, S_i, z_i)"""
    result = {}
    for name, per_clip in stats.items():
        low, high = (sum(column) / len(per_clip) for column in zip(*per_clip))
        if name in SHIFTED:
            scale = 255 / (high - low)
            zero = -128 - round(scale * low)
        else:
            scale = 127 / max(abs(low), abs(high))
            zero = 0
        result[name] = (low, high, scale, zero)
    return result


def main():
    if sys.argv[1:] == ["classifier"]:
        write_classifier()
        return

    if sys.argv[1:] == ["block_weights"]:
        write_block_weights()
        return

    if sys.argv[1:] == ["fc2_features"]:
        write_fc2_features()
        return

    if sys.argv[1:] == ["fc1_features"]:
        write_fc1_features()
        return

    if sys.argv[1:] == ["second_LN_features"]:
        write_second_ln_features()
        return

    if sys.argv[1:] == ["first_residual_features"]:
        write_first_residual_features()
        return

    if sys.argv[1:] == ["out_proj_features"]:
        write_out_proj_features()
        return

    if sys.argv[1:] == ["attn_concat_features"]:
        write_attn_concat_features()
        return

    if sys.argv[1:] == ["attn_v_features"]:
        write_attn_v_features()
        return

    if sys.argv[1:] == ["softmax_features"]:
        write_softmax_features()
        return

    if sys.argv[1:] == ["qkt_features"]:
        write_qkt_features()
        return

    if sys.argv[1:] == ["qkv_features"]:
        write_qkv_features()
        return

    if sys.argv[1:] == ["first_LN_features"]:
        write_first_ln_features()
        return

    if sys.argv[1:] == ["pos_features"]:
        write_pos_features()
        return

    if sys.argv[1:] == ["conv2_features"]:
        write_conv2_features()
        return

    if sys.argv[1:] == ["conv1_features"]:
        write_conv1_features()
        return

    if sys.argv[1:2] == ["model_input"]:
        write_model_input(*sys.argv[2:3])
        return

    if sys.argv[1:] == ["ln_biases"]:
        write_ln_biases()
        return

    if sys.argv[1:] == ["ln_weights"]:
        write_ln_weights()
        return

    if sys.argv[1:] == ["pos_embedding"]:
        write_pos_embedding()
        return

    if sys.argv[1:2] == ["weights"]:
        for name in sys.argv[2:]:
            write_weights(name)
        return
    if sys.argv[1:2] == ["biases"]:
        activations = activation_scales(calibration_stats())
        for name in sys.argv[2:]:
            write_biases(name, activations)
        return

    for name, (peak, scale) in weight_scales(load_state_dict()).items():
        print(f"weight {name:9s} max|W| {peak:.4f}  ->  S_w = {scale:.4f}")

    for name, (low, high, scale, zero) in activation_scales(calibration_stats()).items():
        print(f"input  {name:9s} lo {low:8.4f}  hi {high:8.4f}  ->  S_i = {scale:.4f}  z_i = {zero}")


if __name__ == "__main__":
    main()
