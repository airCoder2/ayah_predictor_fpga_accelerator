// Quantizing  Q·Kᵀ  and  attn·V  (activation × activation matmuls)
// Same conventions as quantization.pdf:  i = S·I + z   (real I = (i - z)/S)

#set page(margin: 1.6cm, numbering: "1")
#set text(size: 11pt)
#set par(justify: false)

// ---- colors used like the pens in the handwritten notes ----
#let blue(x) = text(fill: rgb("#1f5fbf"), x)
#let red(x) = text(fill: rgb("#d02020"), x)
#let green(x) = text(fill: rgb("#1a7f37"), x)
#let purple(x) = text(fill: rgb("#7a3fb5"), x)
#let hl(x) = highlight(fill: rgb("#fff176"), extra: 2pt, x)

#let section(x) = block(above: 1.4em, below: 0.8em)[
  #text(fill: rgb("#1f5fbf"), weight: "bold", size: 13pt, x)
  #v(-0.6em)
  #line(length: 100%, stroke: 1.2pt + rgb("#1f5fbf"))
]
#let note(x) = block(inset: (left: 8pt, y: 2pt), stroke: (left: 2pt + rgb("#1a7f37")))[
  #green[*Note:* #x]
]
#let idea(x) = block(inset: (left: 8pt, y: 2pt), stroke: (left: 2pt + rgb("#7a3fb5")))[
  #purple[*Idea:* #x]
]
#let warn(x) = block(inset: (left: 8pt, y: 2pt), stroke: (left: 2pt + rgb("#d02020")))[
  #red[*Careful:* #x]
]
#let summary(body) = block(
  width: 100%, inset: 10pt, radius: 3pt,
  stroke: 1.2pt + rgb("#d02020"),
)[
  #red[*Summary:*] #v(0.3em) #body
]

#align(center)[
  #text(size: 20pt, weight: "bold")[Quantization of Q·Kᵀ and attn·V]
  #v(-0.4em)
  #line(length: 40%, stroke: 1pt)
]

// =====================================================================
#section[0. Why these two are different from a normal layer]

In a Linear / Conv layer one operand is a *weight* (known offline, symmetric,
$z_w = 0$) and the other is an *activation*. In attention there are two matmuls
where *both* operands are activations, so both come with their own zero point
and neither can be pre-processed offline:

$ "scores" = Q K^T / sqrt(d) quad quad quad "out" = P V quad "where" P = "softmax"("scores") $

Shapes for one head of Whisper-tiny encoder: $T = 1500$ (time frames),
$d = 64$ (head dim), 6 heads.

$ Q, K, V : [T times d] quad quad "scores", P : [T times T] quad quad "out" : [T times d] $

#note[
  Everything below is for *one dot product* (one row of the left matrix times one
  column of the right matrix). The full matmul is just this repeated.
]

// =====================================================================
#section[1. Q·Kᵀ — one score]

One score is the dot product of one query vector $q$ and one key vector $k$
(both length $d$). Quantize both exactly like the activations in the notes:

$ q_x = "round"(S_q Q_x + z_q) quad quad k_x = "round"(S_k K_x + z_k) $

Go back to float: $Q_x = (q_x - z_q)/S_q$ and $K_x = (k_x - z_k)/S_k$. Then

$ "Acc" = sum_(x=1)^d Q_x K_x = sum_x (q_x - z_q)/S_q dot (k_x - z_k)/S_k
  = 1/(S_q S_k) sum_x (q_x - z_q)(k_x - z_k) $

Expand the product inside the sum:

$ "Acc" = 1/(S_q S_k) [ sum_x q_x k_x - z_k sum_x q_x - z_q sum_x k_x + d dot z_q z_k ] $

#red[Compare with a weight layer:] there, $z_w = 0$ killed two of the four terms and
the rest was precomputed into $b'$. Here:

#table(
  columns: (auto, 1fr, auto),
  inset: 6pt,
  stroke: 0.6pt + luma(150),
  [*term*], [*what it is*], [*when computed*],
  [$sum q_x k_x$], [the int8 MAC, goes in the int32 accumulator], [runtime (the big cost)],
  [$z_k sum_x q_x$], [$z_k$ times the *row sum* of $q$], [runtime, once per query row],
  [$z_q sum_x k_x$], [$z_q$ times the *row sum* of $k$], [runtime, once per key row],
  [$d z_q z_k$], [constant], [offline],
)

#note[
  The sums $sum q_x$ and $sum k_x$ cannot be precomputed offline (unlike
  $sum w_x$) because $Q$ and $K$ depend on the input audio. But they are cheap:
  $O(T d)$ extra work, versus $O(T^2 d)$ for the matmul itself. Compute each
  row sum *once* and reuse it for all $T$ scores in that row/column.
]

Combine the three correction terms into one number per (query, key) pair:

$ "Acc" = 1/(S_q S_k) ( underbrace(sum_x q_x k_x, "int32 MAC") + underbrace(d z_q z_k - z_k sum_x q_x - z_q sum_x k_x, "correction (int32)") ) $

*Then the scale of the score* (the $1/sqrt(d)$ also lives here):

$ "score" = "Acc" dot 1/sqrt(d) = ("int32 result") dot underbrace(1/(S_q S_k sqrt(d)), "one float constant, precomputable") $

#idea[
  Make $Q$ and $K$ *symmetric* ($z_q = z_k = 0$). Both come out of a Linear layer
  and are roughly centered around 0 (like weights), so a zero point buys little.
  Then *all* correction terms vanish and
  $ "score" = (sum_x q_x k_x) / (S_q S_k sqrt(d)) $
  which is a plain int8 MAC, no runtime row sums at all. Try this first; only add
  zero points if calibration shows $Q$ or $K$ is clearly off-center.
]

// ---------------------------------------------------------------------
#section[2. Worked example (Q·Kᵀ, asymmetric)]

Take $d = 3$. Real values: $Q = [0.5, 1.0, 0.2]$, $K = [0.3, -0.2, 0.4]$.
True answer: $0.5 dot 0.3 + 1.0 dot (-0.2) + 0.2 dot 0.4 = 0.03$.

Say calibration gave $S_q = 20, z_q = -10$ and $S_k = 50, z_k = 5$.

$ q = "round"(20 Q - 10) = [0, 10, -6] quad quad k = "round"(50 K + 5) = [20, -5, 25] $

Pieces:

$ sum q_x k_x = 0 dot 20 + 10 dot (-5) + (-6) dot 25 = -200 $
$ sum q_x = 4 quad quad sum k_x = 40 $
$ d z_q z_k = 3 dot (-10) dot 5 = -150 $

Accumulator:

$ "Acc"_"int32" = -200 - z_k (4) - z_q (40) + (-150) = -200 - 20 + 400 - 150 = 30 $

Back to float: $30 / (S_q S_k) = 30/1000 = 0.03$ #green[ ✓ matches the true value.]

(Check directly: $(q - z_q) = [10, 20, 4]$, $(k - z_k) = [15, -10, 20]$,
dot product $= 150 - 200 + 80 = 30$ ✓.)

// =====================================================================
#section[3. Between the two matmuls: softmax]

$"score"$ is now a float (int32 times the float constant above). Softmax is
applied to each *row* of scores, over all $T$ keys, giving probabilities
$P_(t,s) in [0, 1]$ that sum to 1.

#note[
  For now (as agreed) assume *softmax is computed in float*: take the int32
  accumulators, multiply by the float constant, softmax, then quantize $P$.
  If you later want it integer-only, this is the place to replace.
]

Quantizing $P$ is *easier* than any other tensor, because its range is known
exactly ($0$ to $1$) -- no calibration data needed:

$ p = "round"(S_p P) quad "with" quad S_p = 255, quad z_p = 0, quad p in [0, 255] "(uint8)" $

#red[Why unsigned?] $P >= 0$ always, so using uint8 with $z_p = 0$ uses all
256 levels and gives the zero point for free (this is the "post-ReLU" case from
your notes).

#warn[
  $T = 1500$ keys, so a "flat" attention row has $P approx 1/1500 approx 0.00067$
  and $S_p P approx 0.17$, which rounds to *0*. Small probabilities are lost
  entirely; only peaky attention survives. Whether this hurts depends on how
  peaked Whisper's encoder attention is, so *measure it*. Options if it does hurt:
  (a) clip $P$ at some $P_max < 1$ and use $S_p = 255/P_max$ (large values saturate);
  (b) use 16-bit probabilities (then accumulate in int64, see section 6);
  (c) keep this one matmul in float. This is a decision for later, not now.
]

// =====================================================================
#section[4. attn·V — one output element]

One output element is the dot product of a row of $P$ (length $T$) with a column
of $V$ (length $T$). With $v_s = "round"(S_v V_s + z_v)$:

$ "Acc" = sum_(s=1)^T P_s V_s = 1/(S_p S_v) sum_s (p_s - z_p)(v_s - z_v) $

Expand, exactly like section 1 but with $T$ terms:

$ "Acc" = 1/(S_p S_v) [ sum_s p_s v_s - z_v sum_s p_s - z_p sum_s v_s + T z_p z_v ] $

Now plug in $z_p = 0$ (from section 3):

$ "Acc" = 1/(S_p S_v) [ underbrace(sum_s p_s v_s, "uint8 x int8 MAC") - z_v underbrace(sum_s p_s, "row sum of P") ] $

#note[
  $sum_s p_s$ is the row sum of the quantized probabilities. Since
  $sum_s P_s = 1$, it is approximately $S_p = 255$ (not exactly, because of
  rounding). Compute it exactly at runtime; it is only $O(T)$ per row.
]

#idea[
  If $V$ is symmetric too ($z_v = 0$, it comes out of a Linear layer), the
  correction vanishes: $"Acc" = (sum p_s v_s) / (S_p S_v)$.
]

Requantize the result for the next layer (the out-projection Linear), same as
in the notes with a precomputable multiplier:

$ o_x = "round"( S_"out" / (S_p S_v) dot "Acc"_"int32" + z_"out" ) $

// ---------------------------------------------------------------------
#section[5. Worked example (attn·V)]

$T = 3$. Real: $P = [0.4, 0.4, 0.2]$, $V = [1.0, -0.5, 0.25]$.
True answer: $0.4 - 0.2 + 0.05 = 0.25$.

$S_p = 255$: $p = "round"(255 P) = [102, 102, 51]$ (sum $= 255$ here).
Choose $S_v = 40, z_v = 8$: $v = "round"(40 V + 8) = [48, -12, 18]$.

$ sum p_s v_s = 102 dot 48 + 102 dot (-12) + 51 dot 18 = 4896 - 1224 + 918 = 4590 $
$ z_v sum p_s = 8 dot 255 = 2040 $
$ "Acc"_"int32" = 4590 - 2040 = 2550 quad -> quad 2550 / (S_p S_v) = 2550 / 10200 = 0.25 $
#green[ ✓]

With symmetric $V$ ($z_v = 0$, $v = [40, -20, 10]$): $sum p v = 4080 - 2040 + 510 = 2550$, same result with no correction.

// ---------------------------------------------------------------------
#section[6. Will the int32 accumulator overflow?]

Worst case magnitude of the sum (all terms at the maximum):

#table(
  columns: (auto, auto, auto, auto),
  inset: 6pt,
  stroke: 0.6pt + luma(150),
  [*matmul*], [*terms*], [*worst case*], [*vs. $2^31 approx 2.1 times 10^9$*],
  [Q·Kᵀ (int8 × int8)], [$d = 64$], [$127 dot 127 dot 64 approx 1.0 times 10^6$], [#green[safe]],
  [attn·V (uint8 × int8)], [$T = 1500$], [$255 dot 127 dot 1500 approx 4.9 times 10^7$], [#green[safe]],
  [attn·V (uint16 × int8)], [$T = 1500$], [$65535 dot 127 dot 1500 approx 1.2 times 10^10$], [#red[overflows int32]],
)

The zero-point corrections add at most the same order of magnitude, so int8 / uint8 is safe in int32; only the 16-bit-probability option from the warning in section 3 needs int64.

// =====================================================================
#section[7. Steps (one attention head)]

+ *Calibrate* (float model, calibration set): collect min / max / mean of $Q$, $K$, $V$ for each layer and head (or each layer) $->$ $S_q, S_k, S_v$ (and $z$'s if not symmetric). Use clipping for outliers.
+ *Q·Kᵀ*: int8 MAC into int32. If $z_q, z_k eq.not 0$, also compute row sums of $q$ and $k$ once, and apply the correction.
+ *Dequantize* each score: int32 $times 1/(S_q S_k sqrt(d))$ $->$ float.
+ *Softmax* each row in float.
+ *Quantize* $P$: $p = "round"(255 P)$, uint8, $z_p = 0$.
+ *attn·V*: uint8 × int8 MAC into int32. Subtract $z_v sum p_s$ if $z_v eq.not 0$.
+ *Requantize* to int8 for the out-projection with the precomputed multiplier $S_"out" / (S_p S_v)$.

#v(0.6em)
#summary[
  $ "Q·Kᵀ:" quad "score" = 1/(S_q S_k sqrt(d)) dot [ sum_x q_x k_x - z_k sum_x q_x - z_q sum_x k_x + d z_q z_k ] $
  $ "attn·V:" quad "out" = 1/(S_p S_v) dot [ sum_s p_s v_s - z_v sum_s p_s ] quad ("with" S_p = 255, z_p = 0) $
  - Both operands are activations, so the zero-point correction depends on *runtime row sums*, not offline sums.
  - If $Q$, $K$, $V$ are symmetric, every correction vanishes: a plain integer MAC.
  - $P$ needs no calibration: $S_p = 255$, $z_p = 0$, uint8.
  - Biggest risk is not the math but *small probabilities rounding to 0* with $T = 1500$.
]
