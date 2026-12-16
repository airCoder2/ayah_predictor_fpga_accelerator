// softmax(scores >> 3) * V for one head, in software, while the accelerator computes the next score tiles. Then P * V of the heads side by side is requantized to int8.
//
// The scores arrive 64 rows at a time, as soon as the 8 tiles of those rows are done. Neither the scores nor
// P are stored as a full matrix.

#ifdef __arm__
#pragma GCC target("fpu=neon")  // the project is built for vfpv3, only this file uses NEON
#include <arm_neon.h>
#endif

#include <algorithm>
#include <cmath>
#include <cstring>

#include "Layers.h"

namespace ML {
namespace {

constexpr std::size_t N = AttentionData::FRAMES;
constexpr std::size_t HEAD = AttentionData::HEAD;
constexpr std::size_t FEATURES = AttentionData::HEADS * HEAD;
constexpr std::size_t MAX_WIDTH = (N + 3) / 4 * 4;
constexpr std::size_t ROWS_PER_STEP = 4;

// --- 4 values at a time: NEON on the board, plain loops on the PC ---
#ifdef __arm__
using F4 = float32x4_t;
using I4 = int32x4_t;
inline F4 load(const float* p) { return vld1q_f32(p); }
inline void store(float* p, F4 v) { vst1q_f32(p, v); }
inline F4 all(float x) { return vdupq_n_f32(x); }
inline F4 add(F4 a, F4 b) { return vaddq_f32(a, b); }
inline F4 scale(F4 a, float s) { return vmulq_n_f32(a, s); }
inline F4 addScaled(F4 a, F4 b, float s) { return vmlaq_n_f32(a, b, s); }  // a + b * s
inline F4 mulAdd(F4 a, F4 b, F4 c) { return vmlaq_f32(a, b, c); }          // a + b * c
inline F4 atLeast(F4 a, float low) { return vmaxq_f32(a, vdupq_n_f32(low)); }
inline I4 loadScores(const std::int32_t* p) { return vshrq_n_s32(vld1q_s32(p), 3); }  // the / sqrt(64)
inline I4 allInt(std::int32_t x) { return vdupq_n_s32(x); }
inline I4 largest(I4 a, I4 b) { return vmaxq_s32(a, b); }
inline I4 subtract(I4 a, I4 b) { return vsubq_s32(a, b); }
inline F4 toFloat(I4 a) { return vcvtq_f32_s32(a); }
inline I4 truncate(F4 a) { return vcvtq_s32_f32(a); }
inline F4 powerOfTwo(I4 n) { return vreinterpretq_f32_s32(vshlq_n_s32(vaddq_s32(n, vdupq_n_s32(127)), 23)); }
inline std::int32_t maxOf(I4 v) {
    int32x2_t pair = vpmax_s32(vget_low_s32(v), vget_high_s32(v));
    return vget_lane_s32(vpmax_s32(pair, pair), 0);
}
inline float sumOf(F4 v) {
    float32x2_t pair = vadd_f32(vget_low_f32(v), vget_high_f32(v));
    return vget_lane_f32(vpadd_f32(pair, pair), 0);
}
#else
struct F4 { float v[4]; };
struct I4 { std::int32_t v[4]; };
#define EACH for (int i = 0; i < 4; i++)
inline F4 load(const float* p) { F4 r; EACH r.v[i] = p[i]; return r; }
inline void store(float* p, F4 a) { EACH p[i] = a.v[i]; }
inline F4 all(float x) { F4 r; EACH r.v[i] = x; return r; }
inline F4 add(F4 a, F4 b) { EACH a.v[i] += b.v[i]; return a; }
inline F4 scale(F4 a, float s) { EACH a.v[i] *= s; return a; }
inline F4 addScaled(F4 a, F4 b, float s) { EACH a.v[i] += b.v[i] * s; return a; }
inline F4 mulAdd(F4 a, F4 b, F4 c) { EACH a.v[i] += b.v[i] * c.v[i]; return a; }
inline F4 atLeast(F4 a, float low) { EACH a.v[i] = std::max(a.v[i], low); return a; }
inline I4 loadScores(const std::int32_t* p) { I4 r; EACH r.v[i] = p[i] >> 3; return r; }
inline I4 allInt(std::int32_t x) { I4 r; EACH r.v[i] = x; return r; }
inline I4 largest(I4 a, I4 b) { EACH a.v[i] = std::max(a.v[i], b.v[i]); return a; }
inline I4 subtract(I4 a, I4 b) { EACH a.v[i] -= b.v[i]; return a; }
inline F4 toFloat(I4 a) { F4 r; EACH r.v[i] = static_cast<float>(a.v[i]); return r; }
inline I4 truncate(F4 a) { I4 r; EACH r.v[i] = static_cast<std::int32_t>(a.v[i]); return r; }
inline F4 powerOfTwo(I4 n) {
    F4 r;
    EACH { const std::uint32_t bits = static_cast<std::uint32_t>(n.v[i] + 127) << 23; std::memcpy(&r.v[i], &bits, 4); }
    return r;
}
inline std::int32_t maxOf(I4 a) { return std::max(std::max(a.v[0], a.v[1]), std::max(a.v[2], a.v[3])); }
inline float sumOf(F4 a) { return a.v[0] + a.v[1] + a.v[2] + a.v[3]; }
#undef EACH
#endif

// e^x for x <= 0: 2^n * e^r with |r| <= ln(2) / 2
inline F4 exponential(F4 x) {
    x = atLeast(x, -87.0f);
    // x <= 0, so truncating x * log2(e) - 0.5 rounds to nearest
    const I4 n = truncate(add(scale(x, 1.44269504f), all(-0.5f)));
    const F4 nf = toFloat(n);
    const F4 r = addScaled(addScaled(x, nf, -0.693359375f), nf, 2.12194440e-4f);
    F4 p = mulAdd(all(1.0f / 120), r, all(1.0f / 720));
    p = mulAdd(all(1.0f / 24), r, p);
    p = mulAdd(all(1.0f / 6), r, p);
    p = mulAdd(all(0.5f), r, p);
    p = mulAdd(all(1.0f), r, p);
    p = mulAdd(all(1.0f), r, p);
    F4 result = all(0);
    return mulAdd(result, p, powerOfTwo(n));
}

}  // namespace

AttentionV::AttentionV(const std::vector<std::int8_t>& v, std::size_t head, double scoreScale, double multiplier,
                       std::vector<std::int8_t>& output)
    : pv(N * HEAD), head(head), values(N * HEAD), output(output),
      inverseScale(static_cast<float>(1.0 / scoreScale)), multiplier(multiplier) {
    for (std::size_t frame = 0; frame < N; frame++)
        for (std::size_t c = 0; c < HEAD; c++) values[frame * HEAD + c] = v[frame * FEATURES + head * HEAD + c];
}

void AttentionV::submit(const ScoreTiles& scores) {
    job = scores;
    done = 0;
}

bool AttentionV::step() {
    if (done >= job.rows) return false;
    float p[ROWS_PER_STEP][MAX_WIDTH];
    float sum[ROWS_PER_STEP];
    // key k starts a tile stored at k * SCORE_ROWS
    const auto tileWidth = [](std::size_t k) { return std::min(SCORE_TILE_W, N - k); };

    // softmax of 4 rows
    for (std::size_t i = 0; i < ROWS_PER_STEP; i++) {
        I4 rowMax = allInt(INT32_MIN);
        for (std::size_t t = 0; t < N; t += SCORE_TILE_W) {
            const std::int32_t* scores = job.values + t * SCORE_ROWS + (done + i) * tileWidth(t);
            for (std::size_t k = 0; k < tileWidth(t); k += 4) rowMax = largest(rowMax, loadScores(scores + k));
        }
        const I4 max = allInt(maxOf(rowMax));

        F4 total = all(0);
        for (std::size_t t = 0; t < N; t += SCORE_TILE_W) {
            const std::int32_t* scores = job.values + t * SCORE_ROWS + (done + i) * tileWidth(t);
            for (std::size_t k = 0; k < tileWidth(t); k += 4) {
                const F4 e = exponential(scale(toFloat(subtract(loadScores(scores + k), max)), inverseScale));
                store(&p[i][t + k], e);
                total = add(total, e);
            }
        }
        sum[i] = sumOf(total);
    }

    // P * V: 4 rows x 8 columns at a time, one tile's worth of keys after another
    float rows[ROWS_PER_STEP * HEAD] = {};
    for (std::size_t t = 0; t < N; t += SCORE_TILE_W) {
        for (std::size_t c = 0; c < HEAD; c += 8) {
            F4 a0 = load(rows + c), a1 = load(rows + c + 4);
            F4 b0 = load(rows + HEAD + c), b1 = load(rows + HEAD + c + 4);
            F4 c0 = load(rows + 2 * HEAD + c), c1 = load(rows + 2 * HEAD + c + 4);
            F4 d0 = load(rows + 3 * HEAD + c), d1 = load(rows + 3 * HEAD + c + 4);
            const float* v = &values[t * HEAD + c];
            for (std::size_t k = t; k < t + tileWidth(t); k++, v += HEAD) {
                const F4 v0 = load(v), v1 = load(v + 4);
                a0 = addScaled(a0, v0, p[0][k]);
                a1 = addScaled(a1, v1, p[0][k]);
                b0 = addScaled(b0, v0, p[1][k]);
                b1 = addScaled(b1, v1, p[1][k]);
                c0 = addScaled(c0, v0, p[2][k]);
                c1 = addScaled(c1, v1, p[2][k]);
                d0 = addScaled(d0, v0, p[3][k]);
                d1 = addScaled(d1, v1, p[3][k]);
            }
            store(rows + c, a0), store(rows + c + 4, a1);
            store(rows + HEAD + c, b0), store(rows + HEAD + c + 4, b1);
            store(rows + 2 * HEAD + c, c0), store(rows + 2 * HEAD + c + 4, c1);
            store(rows + 3 * HEAD + c, d0), store(rows + 3 * HEAD + c + 4, d1);
        }
    }

    // normalize, then requantize into this head's columns
    for (std::size_t i = 0; i < ROWS_PER_STEP; i++) {
        const std::size_t row = job.firstRow + done + i;
        const float inverse = 1.0f / sum[i];
        for (std::size_t c = 0; c < HEAD; c++) {
            const float value = rows[i * HEAD + c] * inverse;
            pv[row * HEAD + c] = value;
            const double q = std::nearbyint(value * multiplier);
            output[row * FEATURES + head * HEAD + c] = static_cast<std::int8_t>(std::max(-128.0, std::min(127.0, q)));
        }
    }
    done += ROWS_PER_STEP;
    return true;
}

}  // namespace ML
