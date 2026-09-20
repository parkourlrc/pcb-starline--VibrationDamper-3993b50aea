#include "cli.h"
#include "platform.h"
#include "canceller.h"
#include "estimator.h"
#include "safety.h"
#include "adc_current.h"
#include "drv8874.h"
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

static vd_settings_t *cfg;
static char line[VD_CLI_LINE_MAX];
static unsigned line_len;

static void reply(const char *s)
{
    Platform_UartWrite(s);
    Platform_UartWrite("\r\n");
}

void Cli_PrintStatus(void)
{
    char buf[160];
    vd_estimator_out_t e = Estimator_Get();
    float i1 = 0, i2 = 0;
    AdcCurrent_Read(&i1, &i2);
    snprintf(buf, sizeof(buf),
             "en=%d gain=%.3f band=%.0f..%.0f f0=%.1f A=%.4f snr=%.2f lock=%d i1=%.2f i2=%.2f fault=0x%lX",
             Canceller_IsEnabled() ? 1 : 0,
             Canceller_GetGain(),
             cfg->band_fmin_hz, cfg->band_fmax_hz,
             e.f0_hz, e.amplitude, e.snr, e.locked ? 1 : 0,
             i1, i2,
             (unsigned long)Safety_GetFaults());
    reply(buf);
}

static void handle(char *cmd)
{
    while (*cmd == ' ') cmd++;
    if (*cmd == 0) return;

    if (strcmp(cmd, "status") == 0) {
        Cli_PrintStatus();
    } else if (strcmp(cmd, "enable") == 0) {
        if (!Safety_Ok()) {
            reply("ERR fault latched; clear first");
            return;
        }
        cfg->enabled = true;
        Canceller_SetEnabled(true);
        Drv8874_SetSleep(VD_CH_1, false);
        Drv8874_SetSleep(VD_CH_2, false);
        reply("OK enable");
    } else if (strcmp(cmd, "disable") == 0) {
        cfg->enabled = false;
        Canceller_SetEnabled(false);
        Drv8874_AllSleep();
        reply("OK disable");
    } else if (strncmp(cmd, "gain ", 5) == 0) {
        float g = (float)atof(cmd + 5);
        Canceller_SetGain(g);
        cfg->gain = Canceller_GetGain();
        reply("OK gain");
    } else if (strncmp(cmd, "band ", 5) == 0) {
        float a = 0, b = 0;
        if (sscanf(cmd + 5, "%f %f", &a, &b) == 2 && a > 0 && b > a) {
            cfg->band_fmin_hz = a;
            cfg->band_fmax_hz = b;
            Estimator_SetBand(a, b);
            reply("OK band");
        } else {
            reply("ERR band <fmin> <fmax>");
        }
    } else if (strcmp(cmd, "clear") == 0) {
        Safety_Clear();
        reply("OK clear");
    } else if (strcmp(cmd, "save") == 0) {
        /* v1: RAM only; flash save later */
        reply("OK save (RAM)");
    } else if (strcmp(cmd, "help") == 0) {
        reply("status|enable|disable|gain <x>|band <fmin> <fmax>|clear|save|help");
    } else {
        reply("ERR unknown (help)");
    }
}

void Cli_Init(vd_settings_t *settings)
{
    cfg = settings;
    line_len = 0;
    reply("VibrationDamper CLI ready");
}

void Cli_Poll(void)
{
    for (;;) {
        int c = Platform_UartReadChar();
        if (c < 0) break;
        if (c == '\r') continue;
        if (c == '\n') {
            line[line_len] = 0;
            handle(line);
            line_len = 0;
            continue;
        }
        if (line_len + 1 < VD_CLI_LINE_MAX) {
            line[line_len++] = (char)c;
        } else {
            line_len = 0;
        }
    }
}
