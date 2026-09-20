#include "canceller.h"
#include "app_config.h"
#include <math.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

typedef struct {
    float gain;
    float phi1;
    float phi2;
    bool enabled;
    float adapt_timer;
    float last_amp;
    int adapt_dir;
} canceller_state_t;

static canceller_state_t g;

void Canceller_Init(void)
{
    g.gain = VD_GAIN_DEFAULT;
    g.phi1 = (float)M_PI; /* start opposing */
    g.phi2 = (float)M_PI;
    g.enabled = false;
    g.adapt_timer = 0.0f;
    g.last_amp = 1e9f;
    g.adapt_dir = 1;
}

void Canceller_SetGain(float gain)
{
    if (gain < 0.0f) gain = 0.0f;
    if (gain > VD_GAIN_MAX) gain = VD_GAIN_MAX;
    g.gain = gain;
}

void Canceller_SetEnabled(bool en)
{
    g.enabled = en;
}

void Canceller_SetPhaseOffsets(float phi1_rad, float phi2_rad)
{
    g.phi1 = phi1_rad;
    g.phi2 = phi2_rad;
}

void Canceller_AdaptPhase(float amplitude)
{
    /* Called slowly from App when locked; minimize amplitude */
    const float step = 0.05f;
    if (amplitude < g.last_amp) {
        /* keep direction */
    } else {
        g.adapt_dir = -g.adapt_dir;
    }
    g.phi1 += g.adapt_dir * step;
    g.phi2 += g.adapt_dir * step;
    g.last_amp = amplitude;
}

vd_canceller_out_t Canceller_Update(const vd_estimator_out_t *est, float dt_s)
{
    (void)dt_s;
    vd_canceller_out_t o = {0};
    if (!g.enabled || !est || !est->locked) {
        return o;
    }

    float a = est->amplitude;
    if (a > 1.0f) a = 1.0f;
    float drive = g.gain * a;
    o.duty1 = drive * sinf(est->phase_rad + g.phi1);
    o.duty2 = drive * sinf(est->phase_rad + g.phi2);

    g.adapt_timer += dt_s;
    if (g.adapt_timer > 0.2f) {
        g.adapt_timer = 0.0f;
        Canceller_AdaptPhase(est->amplitude);
    }
    return o;
}

float Canceller_GetGain(void) { return g.gain; }
bool Canceller_IsEnabled(void) { return g.enabled; }
float Canceller_GetPhase1(void) { return g.phi1; }
float Canceller_GetPhase2(void) { return g.phi2; }
