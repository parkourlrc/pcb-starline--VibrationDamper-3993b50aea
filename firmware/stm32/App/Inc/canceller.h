#pragma once

#include <stdint.h>
#include <stdbool.h>
#include "estimator.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    float duty1; /* -1..+1 */
    float duty2;
} vd_canceller_out_t;

void Canceller_Init(void);
void Canceller_SetGain(float gain);
void Canceller_SetEnabled(bool en);
void Canceller_SetPhaseOffsets(float phi1_rad, float phi2_rad);
void Canceller_AdaptPhase(float amplitude); /* slow search to minimize A */
vd_canceller_out_t Canceller_Update(const vd_estimator_out_t *est, float dt_s);
float Canceller_GetGain(void);
bool Canceller_IsEnabled(void);
float Canceller_GetPhase1(void);
float Canceller_GetPhase2(void);

#ifdef __cplusplus
}
#endif
