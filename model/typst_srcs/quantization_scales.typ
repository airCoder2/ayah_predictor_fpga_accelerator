// Scales and zero points: conv1, conv2 and transformer block 1 (values from quantize.py)
#set page(paper: "us-letter", flipped: true, margin: 1.1cm)
#set text(size: 10pt)
#set table(inset: 5pt, stroke: 0.6pt + luma(120), align: center + horizon,
  fill: (_, y) => if y == 0 { rgb("#dbe7f7") })

#align(center, text(size: 16pt, weight: "bold")[Scales and zero points: conv layers + transformer block 1])

== Weights (int8) and the input of each layer

#table(columns: 8,
  table.header([*Step*], [*Layer*], [*max|W|*], [*$S_w$*], [*Weight zero point*], [*Input $S_i$*], [*Input $z_i$*], [*Bias $S_b = S_w S_i$*]),
  [1], [conv1], [0.5489], [231.3549], [none], [144.1782], [-1], [33356.3391],
  [2], [conv2], [0.8836], [143.7297], [none], [78.7652], [-128], [11320.9029],
  [5], [q\_proj], [0.4477], [283.6495], [none], [13.9195], [0], [3948.2696],
  [5], [v\_proj], [0.2532], [501.5848], [none], [13.9195], [0], [6981.8271],
  [6], [k\_proj (no bias)], [0.6451], [196.8838], [none], [13.9195], [0], [--],
  [10], [out\_proj], [0.3481], [364.7950], [none], [40.0523], [0], [14610.8795],
  [13], [MLP1 (fc1)], [0.3820], [332.4191], [none], [21.2210], [0], [7054.2555],
  [14], [MLP2 (fc2)], [0.3365], [377.4412], [none], [135.4844], [-128], [51137.3860],
)

== All activation (input) scales

#table(columns: 7,
  table.header([*Tensor*], [*Used in step*], [*Method*], [*lo*], [*hi*], [*$S_i$*], [*$z_i$*]),
  [log-mel], [1 conv1], [min/max], [-0.8809], [0.8877], [144.1782], [-1],
  [conv1 out (ReLU)], [2 conv2], [min/max], [0.0000], [3.2375], [78.7652], [-128],
  [LN1 out], [5, 6 q/k/v\_proj], [symmetric], [-9.1239], [8.6849], [13.9195], [0],
  [Q], [7 Q·Kᵀ], [symmetric], [-7.3362], [4.9620], [17.3114], [0],
  [K], [7 Q·Kᵀ], [symmetric], [-5.7069], [5.7138], [22.2270], [0],
  [V], [9 attn·V], [symmetric], [-3.3656], [3.1282], [37.7345], [0],
  [attn·V out (concat)], [10 out\_proj], [symmetric], [-3.1709], [3.0544], [40.0523], [0],
  [LN2 out], [13 MLP1], [symmetric], [-5.7986], [5.9846], [21.2210], [0],
  [MLP1 out (ReLU)], [14 MLP2], [min/max], [0.0000], [1.8821], [135.4844], [-128],
)

*Formulas*
- Weights: $S_w = 127 \/ max|W|$, $w = "round"(S_w W)$. Weights are symmetric, so they have *no zero point*.
- min/max: $S_i = 255 \/ ("hi" - "lo")$, $z_i = -128 - "round"(S_i dot "lo")$.
- symmetric: $S_i = 127 \/ max(|"lo"|, |"hi"|)$, $z_i = 0$.
- Both: $i = "clamp"("round"(S_i I + z_i), -128, 127)$. Folded bias: $b' = "round"(S_b B) - z_i sum w$.

*Notes*
- lo / hi are the 0.1% / 99.9% points of each clip, averaged over 99 TLOG calibration clips, using the float model retrained with ReLU (checkpoint of 2026-12-13).
- Softmax output $P$ stays in fp32 (step 8 and the first operand of step 9), so it has no scale.
- LayerNorm, positional embedding and residual additions stay in fp32.
