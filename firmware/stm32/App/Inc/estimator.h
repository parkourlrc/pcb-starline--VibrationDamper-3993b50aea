#pragma once

#include <stdint.h>
#include <stdbool.h>
#include "app_config.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    float f0_hz;
    float amplitude;
    float phase_rad;
    float snr;
    bool  locked;
} vd_estimator_out_t;

void Estimator_Init(float sample_hz, float fmin_hz, float fmax_hz);
void Estimator_SetBand(float fmin_hz, float fmax_hz);
void Estimator_Push(float x, float y);
vd_estimator_out_t Estimator_Get(void);

#ifdef __cplusplus
}
#endif
