#include "adc_current.h"
#include "platform.h"
#include "app_config.h"

static float z1, z2;

void AdcCurrent_Init(void)
{
    z1 = z2 = 0.0f;
}

void AdcCurrent_CalibrateZero(void)
{
    float a = 0, b = 0;
    for (int i = 0; i < 64; i++) {
        float i1 = 0, i2 = 0;
        if (Platform_AdcReadCurrents(&i1, &i2)) {
            a += i1;
            b += i2;
        }
        Platform_DelayMs(1);
    }
    z1 = a / 64.0f;
    z2 = b / 64.0f;
}

bool AdcCurrent_Read(float *i1_a, float *i2_a)
{
    float a = 0, b = 0;
    if (!Platform_AdcReadCurrents(&a, &b)) return false;
    if (i1_a) *i1_a = a - z1;
    if (i2_a) *i2_a = b - z2;
    return true;
}

bool AdcCurrent_OverLimit(float limit_a)
{
    float i1 = 0, i2 = 0;
    if (!AdcCurrent_Read(&i1, &i2)) return false;
    if (i1 < 0) i1 = -i1;
    if (i2 < 0) i2 = -i2;
    return (i1 > limit_a) || (i2 > limit_a);
}
