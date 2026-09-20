#pragma once

#include <stdbool.h>
#include "app_config.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef enum {
    VD_FAULT_NONE = 0,
    VD_FAULT_DRV1 = 1 << 0,
    VD_FAULT_DRV2 = 1 << 1,
    VD_FAULT_OVERCURRENT = 1 << 2,
    VD_FAULT_IMU = 1 << 3,
    VD_FAULT_ESTIMATOR = 1 << 4
} vd_fault_bits_t;

void Safety_Init(void);
void Safety_Clear(void);
void Safety_Raise(vd_fault_bits_t bits);
uint32_t Safety_GetFaults(void);
bool Safety_Ok(void);
float Safety_RampGain(float target_gain, float dt_s); /* soft-start multiplier 0..1 applied outside */

#ifdef __cplusplus
}
#endif
