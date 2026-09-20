#pragma once

#include <stdint.h>
#include <stdbool.h>

#ifdef __cplusplus
extern "C" {
#endif

#define VD_SAMPLE_HZ           2000.0f
#define VD_BAND_FMIN_HZ        50.0f
#define VD_BAND_FMAX_HZ        500.0f
#define VD_FFT_N               256
#define VD_PWM_MAX             1000u
#define VD_UART_BAUD           115200u
#define VD_CLI_LINE_MAX        96
#define VD_GAIN_DEFAULT        0.15f
#define VD_GAIN_MAX            1.0f
#define VD_SNR_MIN             2.5f
#define VD_CURRENT_LIMIT_A     4.0f
/* I = V_ipropi / (AIPROPI * RIPROPI); AIPROPI=450e-6 A/A, RIP=1370 ohm */
#define VD_IPROPI_A_PER_V      (1.0f / (450e-6f * 1370.0f))
#define VD_RAMP_SECONDS        1.5f
#define VD_TELEMETRY_HZ        20.0f

typedef struct {
    float band_fmin_hz;
    float band_fmax_hz;
    float gain;
    bool  enabled;
} vd_settings_t;

#ifdef __cplusplus
}
#endif
