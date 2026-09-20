#pragma once

#include <stdbool.h>
#include "platform.h"

#ifdef __cplusplus
extern "C" {
#endif

void Drv8874_Init(void);
void Drv8874_SetSleep(vd_channel_t ch, bool sleep);
void Drv8874_SetOutput(vd_channel_t ch, float duty_m1_p1); /* -1..+1 */
bool Drv8874_Fault(vd_channel_t ch);
void Drv8874_AllSleep(void);

#ifdef __cplusplus
}
#endif
