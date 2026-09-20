#include "safety.h"
#include "drv8874.h"
#include "canceller.h"
#include "app_config.h"

static uint32_t faults;
static float ramp;

void Safety_Init(void)
{
    faults = VD_FAULT_NONE;
    ramp = 0.0f;
}

void Safety_Clear(void)
{
    faults = VD_FAULT_NONE;
    ramp = 0.0f;
}

void Safety_Raise(vd_fault_bits_t bits)
{
    faults |= (uint32_t)bits;
    Canceller_SetEnabled(false);
    Drv8874_AllSleep();
}

uint32_t Safety_GetFaults(void)
{
    return faults;
}

bool Safety_Ok(void)
{
    return faults == VD_FAULT_NONE;
}

float Safety_RampGain(float target_gain, float dt_s)
{
    (void)target_gain;
    if (!Safety_Ok()) {
        ramp = 0.0f;
        return 0.0f;
    }
    float step = dt_s / VD_RAMP_SECONDS;
    if (ramp < 1.0f) {
        ramp += step;
        if (ramp > 1.0f) ramp = 1.0f;
    }
    return ramp;
}
