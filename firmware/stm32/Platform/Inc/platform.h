#pragma once

#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef enum {
    VD_CH_1 = 0,
    VD_CH_2 = 1,
    VD_CH_COUNT = 2
} vd_channel_t;

void Platform_Init(void);
uint32_t Platform_Millis(void);
void Platform_DelayMs(uint32_t ms);

void Platform_UartWrite(const char *s);
int Platform_UartReadChar(void); /* -1 if empty */

void Platform_SpiCs(bool active);
bool Platform_SpiTransfer(uint8_t *tx, uint8_t *rx, uint16_t len);

void Platform_ImuExtiEnable(bool en);

void Platform_DrvSleep(vd_channel_t ch, bool sleep);
void Platform_DrvDir(vd_channel_t ch, bool positive);
void Platform_DrvPwm(vd_channel_t ch, uint16_t duty_0_1000);
bool Platform_DrvFault(vd_channel_t ch); /* true = fault asserted (active low pin read as 0) */

bool Platform_AdcReadCurrents(float *i1_a, float *i2_a);

/* Called from EXTI / DMA ISR when IMU sample ready — set by app */
void App_OnImuSample(float ax, float ay, float az, float gx, float gy, float gz);

#ifdef __cplusplus
}
#endif
