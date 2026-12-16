"""Where does the board's difference from the int8 model come from? Applies the software/hardware
approximations to the Python model, one at a time. Run from model/: venv/bin/python ../cpp_stuff/host_sim/ablation.py
"""
import sys
import numpy as np
import torch

sys.path.insert(0, ".")
torch.set_grad_enabled(False)
m = torch.jit.load("ayah_int8_v3.pt")
ln = torch.nn.functional.layer_norm
quant = lambda x, s: torch.clamp(torch.round(x.double() * s), -128, 127)
clamp = lambda x: torch.clamp(x, -128, 127)


def block(b, h, qv, fc1):
    x = quant(ln(h, (384,), b.ln1_w, b.ln1_b, 1e-5), b.s_ln1)

    def project(w, bias, mult):
        if bias is None:
            return clamp(torch.round(x @ w.double() * mult))
        if qv:  # bias added after the hardware has requantized and saturated
            return clamp(clamp(torch.floor(x @ w.double() * mult + 0.5)) + torch.round(bias.double() * mult))
        return clamp(torch.round((x @ w.double() + bias.double()) * mult))

    query, key, value = project(b.q_proj_w, b.q_proj_b, b.m_q), project(b.k_proj_w, None, b.m_k), project(b.v_proj_w, b.v_proj_b, b.m_v)
    heads = []
    for i in range(6):
        p = slice(64 * i, 64 * i + 64)
        scores = (query[:, p] @ key[:, p].t()).to(torch.int32) >> 3
        heads.append(torch.softmax((scores.double() / b.s_qk).float(), dim=1) @ value[:, p].float())
    joined = clamp(torch.round(torch.cat(heads, 1).double() * b.m_attn))
    h = h + ((joined @ b.out_proj_w.double() + b.out_proj_b.double()) / b.s_out_proj).float()
    x = quant(ln(h, (384,), b.ln2_w, b.ln2_b, 1e-5), b.s_ln2)
    acc = x @ b.fc1_w.double()
    if fc1:  # coarser hardware step, then bias and ReLU in software
        scaled = b.fc1_b.double() * b.m_fc1
        step = max(1, int(np.ceil((255 - min(0.0, scaled.min().item())) / 128)))
        hw = clamp(torch.floor(acc * (b.m_fc1 / step) + 0.5))
        hidden = torch.clamp(hw * step + torch.round(scaled), min=0) - 128
        hidden = torch.clamp(hidden, max=127)
    else:
        hidden = clamp(torch.round(torch.clamp(acc + b.fc1_b.double(), min=0) * b.m_fc1) - 128)
    return h + ((hidden @ b.fc2_w.double() + b.fc2_b.double()) / b.s_fc2).float()


features = torch.from_numpy(np.fromfile("../quantized_data/model_input_fp32.bin", "<f4")).reshape(80, 3000)
start = m.encode(features, 0)
reference = [m.encode(features, n) for n in (1, 2, 3)]
for name, qv, fc1 in (("no approximation", False, False), ("q/v bias only", True, False),
                      ("fc1 step only", False, True), ("both, as on the board", True, True)):
    h = start
    line = []
    for i in range(3):
        h = block(getattr(m.blocks, str(i)), h, qv, fc1)
        a, e = h.double().ravel(), reference[i].double().ravel()
        line.append("block %d cosine %.6f, max %.3f" % (i, (a @ e / max(a @ a, e @ e)).item(), (a - e).abs().max().item()))
    print(f"{name:22s}", "; ".join(line))
print("largest value in the block 2 reference:", reference[2].abs().max().item())
