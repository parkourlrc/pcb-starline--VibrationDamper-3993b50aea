#include "platform.h"
#include <stdio.h>
#include <stdint.h>
#include <stdbool.h>

#ifdef _WIN32
#include <windows.h>
#else
#include <time.h>
#include <unistd.h>
#endif

static char rx_q[256];
static unsigned rx_r, rx_w;
static uint32_t t0;
static int spi_whoami_phase; /* 0=idle, 1=expect data byte after WHOAMI cmd */

static uint32_t now_ms(void)
{
#ifdef _WIN32
    return (uint32_t)GetTickCount64();
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint32_t)(ts.tv_sec * 1000u + ts.tv_nsec / 1000000u);
#endif
}

void Platform_Init(void)
{
    t0 = now_ms();
    rx_r = rx_w = 0;
    spi_whoami_phase = 0;
    printf("[host] Platform_Init\n");
}

uint32_t Platform_Millis(void) { return now_ms() - t0; }

void Platform_DelayMs(uint32_t ms)
{
#ifdef _WIN32
    Sleep(ms);
#else
    usleep(ms * 1000u);
#endif
}

void Platform_UartWrite(const char *s)
{
    fputs(s, stdout);
    fflush(stdout);
}

int Platform_UartReadChar(void)
{
    if (rx_r == rx_w) return -1;
    char c = rx_q[rx_r++];
    if (rx_r >= sizeof(rx_q)) rx_r = 0;
    return (unsigned char)c;
}

void Platform_SpiCs(bool active)
{
    if (!active) spi_whoami_phase = 0;
}

bool Platform_SpiTransfer(uint8_t *tx, uint8_t *rx, uint16_t len)
{
    if (!tx || !rx || len == 0) return false;
    for (uint16_t i = 0; i < len; i++) {
        if (spi_whoami_phase == 1) {
            rx[i] = 0x47;
            spi_whoami_phase = 0;
        } else if ((tx[i] & 0x7F) == 0x75 && (tx[i] & 0x80)) {
            rx[i] = 0xFF;
            spi_whoami_phase = 1;
        } else {
            rx[i] = 0;
        }
    }
    return true;
}

void Platform_ImuExtiEnable(bool en) { (void)en; }
void Platform_DrvSleep(vd_channel_t ch, bool sleep) { (void)ch; (void)sleep; }
void Platform_DrvDir(vd_channel_t ch, bool positive) { (void)ch; (void)positive; }
void Platform_DrvPwm(vd_channel_t ch, uint16_t duty_0_1000) { (void)ch; (void)duty_0_1000; }
bool Platform_DrvFault(vd_channel_t ch) { (void)ch; return false; }

bool Platform_AdcReadCurrents(float *i1_a, float *i2_a)
{
    if (i1_a) *i1_a = 0.0f;
    if (i2_a) *i2_a = 0.0f;
    return true;
}
