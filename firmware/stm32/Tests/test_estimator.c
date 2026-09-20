#include "estimator.h"
#include "canceller.h"
#include "app_config.h"
#include <stdio.h>
#include <math.h>
#include <stdlib.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

static int fail;

static void expect_true(int cond, const char *msg)
{
    if (!cond) {
        printf("FAIL: %s\n", msg);
        fail++;
    } else {
        printf("OK: %s\n", msg);
    }
}

int main(void)
{
    const float fs = VD_SAMPLE_HZ;
    const float f0 = 120.0f;
    Estimator_Init(fs, 50.0f, 500.0f);
    Canceller_Init();
    Canceller_SetGain(0.5f);
    Canceller_SetEnabled(true);

    for (int n = 0; n < 2000; n++) {
        float t = (float)n / fs;
        float x = 0.4f * sinf(2.0f * (float)M_PI * f0 * t);
        float y = 0.0f;
        Estimator_Push(x, y);
        vd_estimator_out_t e = Estimator_Get();
        (void)Canceller_Update(&e, 1.0f / fs);
    }

    vd_estimator_out_t e = Estimator_Get();
    printf("f0=%.2f A=%.4f snr=%.2f lock=%d\n", e.f0_hz, e.amplitude, e.snr, e.locked);
    expect_true(e.locked, "estimator locked");
    expect_true(fabsf(e.f0_hz - f0) < 5.0f, "f0 within 5 Hz");
    expect_true(e.amplitude > 0.01f, "amplitude non-trivial");

    vd_canceller_out_t o = Canceller_Update(&e, 0.001f);
    expect_true(fabsf(o.duty1) <= 1.0f && fabsf(o.duty2) <= 1.0f, "duty in range");

    if (fail) {
        printf("%d failures\n", fail);
        return 1;
    }
    printf("All host tests passed\n");
    return 0;
}
