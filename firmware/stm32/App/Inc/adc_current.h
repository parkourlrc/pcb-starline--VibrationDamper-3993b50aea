#pragma once

#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

void AdcCurrent_Init(void);
void AdcCurrent_CalibrateZero(void);
bool AdcCurrent_Read(float *i1_a, float *i2_a);
bool AdcCurrent_OverLimit(float limit_a);

#ifdef __cplusplus
}
#endif
