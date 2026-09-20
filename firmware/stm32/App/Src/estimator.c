#include "estimator.h"
#include <math.h>
#include <string.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

typedef struct {
    float sample_hz;
    float fmin_hz;
    float fmax_hz;
    float buf[VD_FFT_N];
    uint16_t idx;
    uint16_t filled;
    float pll_f_hz;
    float pll_phase;
    float pll_i;
    float pll_q;
    float amp_ema;
    float noise_ema;
    bool locked;
    uint32_t frames;
} estimator_state_t;

static estimator_state_t g;

static float goertzel_mag(const float *x, uint16_t n, float freq_hz, float fs)
{
    const float w = 2.0f * (float)M_PI * freq_hz / fs;
    const float coeff = 2.0f * cosf(w);
    float s0 = 0.0f, s1 = 0.0f, s2 = 0.0f;
    for (uint16_t i = 0; i < n; i++) {
        s0 = x[i] + coeff * s1 - s2;
        s2 = s1;
        s1 = s0;
    }
    const float real = s1 - s2 * cosf(w);
    const float imag = s2 * sinf(w);
    return sqrtf(real * real + imag * imag) / (float)n;
}

static float find_peak_hz(void)
{
    if (g.filled < VD_FFT_N) {
        return g.pll_f_hz > 1.0f ? g.pll_f_hz : 0.5f * (g.fmin_hz + g.fmax_hz);
    }

    float best_f = g.fmin_hz;
    float best_m = 0.0f;
    /* Coarse grid ~2 Hz */
    for (float f = g.fmin_hz; f <= g.fmax_hz; f += 2.0f) {
        float m = goertzel_mag(g.buf, VD_FFT_N, f, g.sample_hz);
        if (m > best_m) {
            best_m = m;
            best_f = f;
        }
    }
    /* Refine ±2 Hz at 0.25 Hz */
    float refine_best = best_f;
    float refine_m = best_m;
    for (float f = best_f - 2.0f; f <= best_f + 2.0f; f += 0.25f) {
        if (f < g.fmin_hz || f > g.fmax_hz) continue;
        float m = goertzel_mag(g.buf, VD_FFT_N, f, g.sample_hz);
        if (m > refine_m) {
            refine_m = m;
            refine_best = f;
        }
    }
    g.amp_ema = 0.9f * g.amp_ema + 0.1f * refine_m;
    /* crude noise: mean of band edges */
    float n1 = goertzel_mag(g.buf, VD_FFT_N, g.fmin_hz, g.sample_hz);
    float n2 = goertzel_mag(g.buf, VD_FFT_N, g.fmax_hz, g.sample_hz);
    g.noise_ema = 0.9f * g.noise_ema + 0.1f * (0.5f * (n1 + n2) + 1e-6f);
    return refine_best;
}

void Estimator_Init(float sample_hz, float fmin_hz, float fmax_hz)
{
    memset(&g, 0, sizeof(g));
    g.sample_hz = sample_hz;
    g.fmin_hz = fmin_hz;
    g.fmax_hz = fmax_hz;
    g.pll_f_hz = 0.5f * (fmin_hz + fmax_hz);
}

void Estimator_SetBand(float fmin_hz, float fmax_hz)
{
    g.fmin_hz = fmin_hz;
    g.fmax_hz = fmax_hz;
}

void Estimator_Push(float x, float y)
{
    /* Use X as primary radial channel for spectrum (hypot(x,y) aliases to 2*f0
       when x/y are quadrature). Y reserved for future axis mapping. */
    (void)y;
    float s = x;
    g.buf[g.idx++] = s;
    if (g.idx >= VD_FFT_N) {
        g.idx = 0;
        g.filled = VD_FFT_N;
        g.frames++;
        if ((g.frames % 4u) == 0u) {
            g.pll_f_hz = find_peak_hz();
        }
    } else if (g.filled < VD_FFT_N) {
        g.filled = g.idx;
    }

    /* Complex PLL / resonator around pll_f */
    float w = 2.0f * (float)M_PI * g.pll_f_hz / g.sample_hz;
    g.pll_phase += w;
    if (g.pll_phase > (float)(2.0 * M_PI)) g.pll_phase -= (float)(2.0 * M_PI);
    float c = cosf(g.pll_phase);
    float sn = sinf(g.pll_phase);
    /* Mix */
    float i = s * c;
    float q = s * sn;
    const float alpha = 0.02f;
    g.pll_i += alpha * (i - g.pll_i);
    g.pll_q += alpha * (q - g.pll_q);

    float snr = g.amp_ema / (g.noise_ema + 1e-9f);
    g.locked = (snr >= VD_SNR_MIN) && (g.filled >= VD_FFT_N);
}

vd_estimator_out_t Estimator_Get(void)
{
    vd_estimator_out_t o;
    o.f0_hz = g.pll_f_hz;
    o.amplitude = sqrtf(g.pll_i * g.pll_i + g.pll_q * g.pll_q);
    o.phase_rad = atan2f(g.pll_q, g.pll_i);
    o.snr = g.amp_ema / (g.noise_ema + 1e-9f);
    o.locked = g.locked;
    return o;
}
