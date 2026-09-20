#include "app.h"
#include "app_config.h"
#include "platform.h"
#include "estimator.h"
#include "canceller.h"
#include "drv8874.h"
#include "imu_icm42688.h"
#include "adc_current.h"
#include "safety.h"
#include "cli.h"

static vd_settings_t settings;
static volatile uint8_t imu_pending;
static float last_ax, last_ay, last_az, last_gx, last_gy, last_gz;
static uint32_t last_ms;
static uint32_t telem_ms;

void App_OnImuSample(float ax, float ay, float az, float gx, float gy, float gz)
{
    last_ax = ax; last_ay = ay; last_az = az;
    last_gx = gx; last_gy = gy; last_gz = gz;
    imu_pending = 1;
}

void App_Init(void)
{
    Platform_Init();

    settings.band_fmin_hz = VD_BAND_FMIN_HZ;
    settings.band_fmax_hz = VD_BAND_FMAX_HZ;
    settings.gain = VD_GAIN_DEFAULT;
    settings.enabled = false;

    Safety_Init();
    Drv8874_Init();
    AdcCurrent_Init();
    Estimator_Init(VD_SAMPLE_HZ, settings.band_fmin_hz, settings.band_fmax_hz);
    Canceller_Init();
    Canceller_SetGain(settings.gain);
    Cli_Init(&settings);

    if (!Imu_Init()) {
        Safety_Raise(VD_FAULT_IMU);
        Platform_UartWrite("IMU init failed\r\n");
    } else {
        AdcCurrent_CalibrateZero();
        Imu_Start();
        Platform_UartWrite("App init OK\r\n");
    }

    last_ms = Platform_Millis();
    telem_ms = last_ms;
}

void App_Loop(void)
{
    Cli_Poll();

    uint32_t now = Platform_Millis();
    float dt = (now - last_ms) * 0.001f;
    if (dt <= 0.0f) dt = 0.001f;
    last_ms = now;

    if (Drv8874_Fault(VD_CH_1)) Safety_Raise(VD_FAULT_DRV1);
    if (Drv8874_Fault(VD_CH_2)) Safety_Raise(VD_FAULT_DRV2);
    if (AdcCurrent_OverLimit(VD_CURRENT_LIMIT_A)) Safety_Raise(VD_FAULT_OVERCURRENT);

    if (imu_pending) {
        imu_pending = 0;
        Estimator_Push(last_ax, last_ay);
    } else {
        /* polling fallback if EXTI not wired yet */
        float ax, ay, az, gx, gy, gz;
        if (Imu_ReadAccelGyro(&ax, &ay, &az, &gx, &gy, &gz)) {
            Estimator_Push(ax, ay);
        }
    }

    vd_estimator_out_t est = Estimator_Get();
    if (settings.enabled && !est.locked) {
        /* hold outputs at zero if unlocked */
    }

    float ramp = Safety_RampGain(settings.gain, dt);
    Canceller_SetGain(settings.gain * ramp);
    Canceller_SetEnabled(settings.enabled && Safety_Ok());

    vd_canceller_out_t out = Canceller_Update(&est, dt);
    if (settings.enabled && Safety_Ok()) {
        Drv8874_SetSleep(VD_CH_1, false);
        Drv8874_SetSleep(VD_CH_2, false);
        Drv8874_SetOutput(VD_CH_1, out.duty1);
        Drv8874_SetOutput(VD_CH_2, out.duty2);
    } else {
        Drv8874_AllSleep();
    }

    if ((now - telem_ms) >= (uint32_t)(1000.0f / VD_TELEMETRY_HZ)) {
        telem_ms = now;
        /* optional auto status — keep quiet unless enabled logging later */
    }
}
