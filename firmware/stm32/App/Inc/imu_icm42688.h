#pragma once

#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

bool Imu_Init(void);
bool Imu_WhoAmI(uint8_t *id);
bool Imu_Start(void);
bool Imu_ReadAccelGyro(float *ax, float *ay, float *az, float *gx, float *gy, float *gz);

#ifdef __cplusplus
}
#endif
