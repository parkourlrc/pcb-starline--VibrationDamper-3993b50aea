#pragma once

#ifdef __cplusplus
extern "C" {
#endif

void App_Init(void);
void App_Loop(void);
void App_OnImuSample(float ax, float ay, float az, float gx, float gy, float gz);

#ifdef __cplusplus
}
#endif
