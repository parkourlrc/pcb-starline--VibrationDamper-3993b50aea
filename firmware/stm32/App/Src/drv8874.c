#include "drv8874.h"
#include "platform.h"
#include "app_config.h"
#include <math.h>

void Drv8874_Init(void)
{
    Drv8874_AllSleep();
    Platform_DrvPwm(VD_CH_1, 0);
    Platform_DrvPwm(VD_CH_2, 0);
}

void Drv8874_SetSleep(vd_channel_t ch, bool sleep)
{
    Platform_DrvSleep(ch, sleep);
}

void Drv8874_SetOutput(vd_channel_t ch, float duty_m1_p1)
{
    if (duty_m1_p1 > 1.0f) duty_m1_p1 = 1.0f;
    if (duty_m1_p1 < -1.0f) duty_m1_p1 = -1.0f;
    Platform_DrvDir(ch, duty_m1_p1 >= 0.0f);
    float mag = fabsf(duty_m1_p1);
    uint16_t pwm = (uint16_t)(mag * (float)VD_PWM_MAX + 0.5f);
    if (pwm > VD_PWM_MAX) pwm = VD_PWM_MAX;
    Platform_DrvPwm(ch, pwm);
}

bool Drv8874_Fault(vd_channel_t ch)
{
    return Platform_DrvFault(ch);
}

void Drv8874_AllSleep(void)
{
    Platform_DrvSleep(VD_CH_1, true);
    Platform_DrvSleep(VD_CH_2, true);
    Platform_DrvPwm(VD_CH_1, 0);
    Platform_DrvPwm(VD_CH_2, 0);
}
