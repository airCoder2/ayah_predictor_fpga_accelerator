// scales.h
// Scales and zero points for conv1, conv2 and transformer block 0 (int8).

#ifndef SCALES_H
#define SCALES_H

#include <array>
#include <cstdint>

// Generated: 2026-12-16 03:15:47 from model/ayah_full_model_v3.pt
// Layer index: 0 conv1, 1 conv2, 2 q_proj, 3 k_proj, 4 v_proj, 5 Q, 6 K, 7 V, 8 out_proj, 9 fc1, 10 fc2
//
// SW_VALS: weight scale. SI_VALS / SZ_VALS: scale and zero point of the layer's input.
// Q, K, V (5-7) are the matmul inputs: they have no weights (SW = 0), and their SI
// is also the output scale of q_proj, k_proj, v_proj.
// conv2, out_proj and fc2 are not requantized: real = acc / (SW * SI).
inline constexpr std::array<double, 11> SW_VALS = {231.35492357123536, 143.72970074537255, 283.64954191143295, 196.88380203863335, 501.58480781958633, 0, 0, 0, 364.79495852731964, 332.4190573661794, 377.44121632531517};
inline constexpr std::array<double, 11> SI_VALS = {144.17821152329108, 78.7652297114587, 13.919534668932288, 13.919534668932288, 13.919534668932288, 17.31137940360352, 22.227035780950043, 37.73449264710794, 40.0523066283721, 21.22097202828533, 135.48437155604768};
inline constexpr std::array<int8_t, 11> SZ_VALS = {-1, -128, 0, 0, 0, 0, 0, 0, 0, 0, -128};

#endif
