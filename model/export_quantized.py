"""Export the quantized ayah model as one self-contained TorchScript file.

    python export_quantized.py          writes ayah_int8_v3.pt

Scheme (same as quantize.py, applied to both convs and all 4 blocks):
  int8 weights (one scale per tensor), int32 biases with the zero point folded
  in, int8 activations; (Q K^T) >> 3; fp32 positional embedding, LayerNorms,
  softmax, P @ V, residual adds, pooling and classifier.
Integer sums are computed in float64, which holds them exactly.

Loading it needs only torch:
    model = torch.jit.load("ayah_int8_v3.pt")
    logits = model(input_features, valid_lengths)    # [B,80,3000], [B]
"""

import json
from typing import List

import torch
import torch.nn as nn
import torch.nn.functional as F
from transformers import WhisperProcessor

import quantize as q
from inference_ayah import AyahClassifier, MAPPING_PATH, MODEL_ID
from run_inference_tlog import HERE, download_samples, load_audio

OUTPUT = HERE / "ayah_int8_v3.pt"


def quantize_input(x: torch.Tensor, scale: float, zero: int) -> torch.Tensor:
    """fp32 -> int8 values (held in float64)."""
    return torch.clamp(torch.round(scale * x.double()) + zero, -128.0, 127.0)


class Block(nn.Module):
    def __init__(self, sd, index, act):
        super().__init__()
        prefix = f"encoder.layers.{index}."
        names = {"q_proj": "self_attn.q_proj", "k_proj": "self_attn.k_proj",
                 "v_proj": "self_attn.v_proj", "out_proj": "self_attn.out_proj",
                 "fc1": "fc1", "fc2": "fc2"}
        inputs = {"q_proj": "ln1_out", "k_proj": "ln1_out", "v_proj": "ln1_out",
                  "out_proj": "attn_out", "fc1": "ln2_out", "fc2": "fc2_in"}
        s_w = {}
        for short, long in names.items():
            weight = sd[prefix + long + ".weight"]
            s_w[short] = 127 / weight.abs().max().item()
            w = torch.clamp(torch.round(s_w[short] * weight), -127, 127).to(torch.int8).t().contiguous()
            self.register_buffer(short + "_w", w)                 # [in][out]
            if short != "k_proj":
                s_in, z_in = act[inputs[short]][2:]
                bias = sd[prefix + long + ".bias"].double()
                b = torch.round(s_w[short] * s_in * bias) - z_in * w.sum(0, dtype=torch.int64)
                assert b.abs().max() < 2**31
                self.register_buffer(short + "_b", b.to(torch.int32))
        for short, long in (("ln1", "self_attn_layer_norm"), ("ln2", "final_layer_norm")):
            self.register_buffer(short + "_w", sd[prefix + long + ".weight"].clone())
            self.register_buffer(short + "_b", sd[prefix + long + ".bias"].clone())

        s = {name: values[2] for name, values in act.items()}
        self.s_ln1 = s["ln1_out"]
        self.m_q = s["q"] / (s_w["q_proj"] * s["ln1_out"])
        self.m_k = s["k"] / (s_w["k_proj"] * s["ln1_out"])
        self.m_v = s["v"] / (s_w["v_proj"] * s["ln1_out"])
        self.s_qk = s["q"] * s["k"]
        self.m_attn = s["attn_out"] / s["v"]
        self.s_out_proj = s_w["out_proj"] * s["attn_out"]
        self.s_ln2 = s["ln2_out"]
        self.m_fc1 = s["fc2_in"] / (s_w["fc1"] * s["ln2_out"])
        self.z_fc2 = int(act["fc2_in"][3])
        self.s_fc2 = s_w["fc2"] * s["fc2_in"]

    def forward(self, h: torch.Tensor) -> torch.Tensor:
        """h: fp32 [frames][384]."""
        x = quantize_input(F.layer_norm(h, [384], self.ln1_w, self.ln1_b, 1e-5), self.s_ln1, 0)
        query = torch.clamp(torch.round((x @ self.q_proj_w.double() + self.q_proj_b.double()) * self.m_q), -128.0, 127.0)
        key = torch.clamp(torch.round((x @ self.k_proj_w.double()) * self.m_k), -128.0, 127.0)
        value = torch.clamp(torch.round((x @ self.v_proj_w.double() + self.v_proj_b.double()) * self.m_v), -128.0, 127.0)

        heads: List[torch.Tensor] = []
        for head in range(6):
            a, b = 64 * head, 64 * head + 64
            scores = (query[:, a:b] @ key[:, a:b].t()).to(torch.int32) >> 3
            prob = torch.softmax((scores.double() / self.s_qk).float(), dim=1)
            heads.append(prob @ value[:, a:b].float())
        attn = torch.clamp(torch.round(torch.cat(heads, dim=1).double() * self.m_attn), -128.0, 127.0)

        acc = attn @ self.out_proj_w.double() + self.out_proj_b.double()
        h = h + (acc / self.s_out_proj).float()

        x = quantize_input(F.layer_norm(h, [384], self.ln2_w, self.ln2_b, 1e-5), self.s_ln2, 0)
        acc = torch.clamp(x @ self.fc1_w.double() + self.fc1_b.double(), min=0.0)      # ReLU
        hidden = torch.clamp(torch.round(acc * self.m_fc1) + self.z_fc2, -128.0, 127.0)
        acc = hidden @ self.fc2_w.double() + self.fc2_b.double()
        return h + (acc / self.s_fc2).float()


class QuantizedAyahModel(nn.Module):
    def __init__(self, sd, conv_act, block_acts):
        super().__init__()
        s_w = {}
        for i, name in ((1, "conv1"), (2, "conv2")):
            weight = sd[f"encoder.conv{i}.weight"]
            s_w[name] = 127 / weight.abs().max().item()
            w = torch.clamp(torch.round(s_w[name] * weight), -127, 127).to(torch.int8)
            s_in, z_in = conv_act[name + "_in"][2:]
            b = torch.round(s_w[name] * s_in * sd[f"encoder.conv{i}.bias"].double())
            b = b - z_in * w.flatten(1).sum(1, dtype=torch.int64)
            assert b.abs().max() < 2**31
            self.register_buffer(name + "_w", w)                  # [out][in][tap]
            self.register_buffer(name + "_b", b.to(torch.int32))

        self.s_conv1, self.z_conv1 = conv_act["conv1_in"][2], int(conv_act["conv1_in"][3])
        self.s_conv2, self.z_conv2 = conv_act["conv2_in"][2], int(conv_act["conv2_in"][3])
        self.m_conv1 = self.s_conv2 / (s_w["conv1"] * self.s_conv1)
        self.s_conv2_out = s_w["conv2"] * self.s_conv2

        self.register_buffer("positions", sd["encoder.embed_positions.weight"].clone())
        self.blocks = nn.ModuleList([Block(sd, i, act) for i, act in enumerate(block_acts)])
        self.register_buffer("final_w", sd["encoder.layer_norm.weight"].clone())
        self.register_buffer("final_b", sd["encoder.layer_norm.bias"].clone())
        self.register_buffer("classifier_w", sd["classifier.weight"].clone())
        self.register_buffer("classifier_b", sd["classifier.bias"].clone())

    @torch.jit.export
    def encode(self, features: torch.Tensor, num_blocks: int = 4) -> torch.Tensor:
        """One clip: fp32 [80][3000] -> fp32 [1500][384] after num_blocks blocks."""
        x = quantize_input(features, self.s_conv1, self.z_conv1)
        x = F.pad(x, [1, 1], value=float(self.z_conv1))
        acc = F.conv1d(x.unsqueeze(0), self.conv1_w.double(), self.conv1_b.double())
        acc = torch.clamp(acc, min=0.0)                                              # ReLU
        x = torch.clamp(torch.round(acc * self.m_conv1) + self.z_conv2, -128.0, 127.0)
        x = F.pad(x, [1, 1], value=float(self.z_conv2))
        acc = F.conv1d(x, self.conv2_w.double(), self.conv2_b.double(), stride=[2])
        acc = torch.clamp(acc, min=0.0)[0]                                           # ReLU
        h = (acc / self.s_conv2_out).float().t() + self.positions

        for index, block in enumerate(self.blocks):
            if index < num_blocks:
                h = block(h)
        return h

    def forward(self, input_features: torch.Tensor, valid_lengths: torch.Tensor) -> torch.Tensor:
        """Same inputs and output as AyahClassifier: logits [B][6236]."""
        logits: List[torch.Tensor] = []
        for i in range(input_features.size(0)):
            h = self.encode(input_features[i], 4)
            h = F.layer_norm(h, [384], self.final_w, self.final_b, 1e-5)
            length = min(int(valid_lengths[i]), h.size(0))
            pooled = F.adaptive_avg_pool1d(h[:length].t().unsqueeze(0), 4)
            pooled = pooled.transpose(1, 2).flatten()
            logits.append(F.linear(pooled, self.classifier_w, self.classifier_b))
        return torch.stack(logits)


def calibrate(sd):
    """quantize.py's calibration, collected for all 4 blocks."""
    files = download_samples(
        q.NUM_CALIB, q.CALIB_SEED,
        HERE / "test_samples" / f"calib_n{q.NUM_CALIB}_seed{q.CALIB_SEED}",
    )
    eval_names = {p.name for p in q.EVAL_DIR.glob("*.flac")}
    processor = WhisperProcessor.from_pretrained(MODEL_ID)
    model = AyahClassifier(sd["classifier.weight"].size(0))
    model.load_state_dict(sd)
    model.eval()

    conv_stats, block_stats = {}, [{} for _ in range(4)]

    for name, module in (("conv1_in", model.encoder.conv1), ("conv2_in", model.encoder.conv2)):
        _register(module, conv_stats, name, False)
    for stats, block in zip(block_stats, model.encoder.layers):
        attention = block.self_attn
        for name, module, use_output in (
                ("ln1_out", attention.q_proj, False), ("q", attention.q_proj, True),
                ("k", attention.k_proj, True), ("v", attention.v_proj, True),
                ("attn_out", attention.out_proj, False), ("ln2_out", block.fc1, False),
                ("fc2_in", block.fc2, False)):
            _register(module, stats, name, use_output)

    used = 0
    for path in files:
        if path.name in eval_names:
            continue
        try:
            waveform = load_audio(path)
        except Exception as error:
            print(f"skipped unreadable clip {path.name} ({type(error).__name__})")
            continue
        features = processor(waveform, sampling_rate=16000, return_tensors="pt").input_features
        with torch.inference_mode():
            model.encode(features)
        used += 1
    print(f"Calibrated on {used} clips")
    return q.activation_scales(conv_stats), [q.activation_scales(s) for s in block_stats]


def _register(module, stats, name, use_output):
    def hook(mod, inputs, output):
        values = (output if use_output else inputs[0]).flatten()
        limits = tuple(values.kthvalue(max(1, int(p * values.numel())))[0].item()
                       for p in (q.LOW_Q, q.HIGH_Q))
        stats.setdefault(name, []).append(limits)
    module.register_forward_hook(hook)


def main():
    sd = q.load_state_dict()
    conv_act, block_acts = calibrate(sd)
    model = torch.jit.script(QuantizedAyahModel(sd, conv_act, block_acts).eval())
    mapping = json.dumps(json.load(open(HERE / MAPPING_PATH)))
    model.save(str(OUTPUT), _extra_files={"ayah_class_mapping.json": mapping})
    print(f"{OUTPUT}: {OUTPUT.stat().st_size / 1e6:.1f} MB")


if __name__ == "__main__":
    main()
