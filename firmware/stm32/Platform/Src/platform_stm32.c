/**
 * STM32 HAL port — fill in after CubeMX generation.
 * Link this file (not platform_host.c) for on-target builds.
 *
 * Expected Cube handles (edit names to match generated code):
 *   extern SPI_HandleTypeDef hspi1;
 *   extern TIM_HandleTypeDef htim1;
 *   extern ADC_HandleTypeDef hadc1;
 *   extern UART_HandleTypeDef huart2;
 */
#include "platform.h"

#if defined(USE_HAL_DRIVER)
#include "main.h"

extern SPI_HandleTypeDef hspi1;
extern TIM_HandleTypeDef htim1;
extern ADC_HandleTypeDef hadc1;
extern UART_HandleTypeDef huart2;

void Platform_Init(void)
{
    HAL_GPIO_WritePin(IMU_CS_GPIO_Port, IMU_CS_Pin, GPIO_PIN_SET);
    HAL_GPIO_WritePin(ACT1_SLEEP_GPIO_Port, ACT1_SLEEP_Pin, GPIO_PIN_RESET);
    HAL_GPIO_WritePin(ACT2_SLEEP_GPIO_Port, ACT2_SLEEP_Pin, GPIO_PIN_RESET);
    HAL_TIM_PWM_Start(&htim1, TIM_CHANNEL_1);
    HAL_TIM_PWM_Start(&htim1, TIM_CHANNEL_2);
}

uint32_t Platform_Millis(void) { return HAL_GetTick(); }
void Platform_DelayMs(uint32_t ms) { HAL_Delay(ms); }

void Platform_UartWrite(const char *s)
{
    size_t n = 0;
    while (s[n]) n++;
    HAL_UART_Transmit(&huart2, (uint8_t *)s, (uint16_t)n, 100);
}

int Platform_UartReadChar(void)
{
    uint8_t c;
    if (HAL_UART_Receive(&huart2, &c, 1, 0) == HAL_OK) return c;
    return -1;
}

void Platform_SpiCs(bool active)
{
    HAL_GPIO_WritePin(IMU_CS_GPIO_Port, IMU_CS_Pin, active ? GPIO_PIN_RESET : GPIO_PIN_SET);
}

bool Platform_SpiTransfer(uint8_t *tx, uint8_t *rx, uint16_t len)
{
    return HAL_SPI_TransmitReceive(&hspi1, tx, rx, len, 50) == HAL_OK;
}

void Platform_ImuExtiEnable(bool en)
{
    if (en) {
        HAL_NVIC_EnableIRQ(EXTI9_5_IRQn);
    } else {
        HAL_NVIC_DisableIRQ(EXTI9_5_IRQn);
    }
}

static GPIO_TypeDef *sleep_port(vd_channel_t ch)
{
    return ch == VD_CH_1 ? ACT1_SLEEP_GPIO_Port : ACT2_SLEEP_GPIO_Port;
}
static uint16_t sleep_pin(vd_channel_t ch)
{
    return ch == VD_CH_1 ? ACT1_SLEEP_Pin : ACT2_SLEEP_Pin;
}
static GPIO_TypeDef *dir_port(vd_channel_t ch)
{
    return ch == VD_CH_1 ? ACT1_DIR_GPIO_Port : ACT2_DIR_GPIO_Port;
}
static uint16_t dir_pin(vd_channel_t ch)
{
    return ch == VD_CH_1 ? ACT1_DIR_Pin : ACT2_DIR_Pin;
}
static GPIO_TypeDef *fault_port(vd_channel_t ch)
{
    return ch == VD_CH_1 ? ACT1_FAULT_GPIO_Port : ACT2_FAULT_GPIO_Port;
}
static uint16_t fault_pin(vd_channel_t ch)
{
    return ch == VD_CH_1 ? ACT1_FAULT_Pin : ACT2_FAULT_Pin;
}

void Platform_DrvSleep(vd_channel_t ch, bool sleep)
{
    /* nSLEEP: high = awake */
    HAL_GPIO_WritePin(sleep_port(ch), sleep_pin(ch), sleep ? GPIO_PIN_RESET : GPIO_PIN_SET);
}

void Platform_DrvDir(vd_channel_t ch, bool positive)
{
    HAL_GPIO_WritePin(dir_port(ch), dir_pin(ch), positive ? GPIO_PIN_SET : GPIO_PIN_RESET);
}

void Platform_DrvPwm(vd_channel_t ch, uint16_t duty_0_1000)
{
    uint32_t chn = (ch == VD_CH_1) ? TIM_CHANNEL_1 : TIM_CHANNEL_2;
    __HAL_TIM_SET_COMPARE(&htim1, chn, duty_0_1000);
}

bool Platform_DrvFault(vd_channel_t ch)
{
    /* nFAULT active low */
    return HAL_GPIO_ReadPin(fault_port(ch), fault_pin(ch)) == GPIO_PIN_RESET;
}

bool Platform_AdcReadCurrents(float *i1_a, float *i2_a)
{
    uint32_t v1 = 0, v2 = 0;
    ADC_ChannelConfTypeDef s = {0};
    s.Rank = ADC_REGULAR_RANK_1;
    s.SamplingTime = ADC_SAMPLETIME_47CYCLES_5;
    s.SingleDiff = ADC_SINGLE_ENDED;
    s.OffsetNumber = ADC_OFFSET_NONE;

    s.Channel = ADC_CHANNEL_1;
    HAL_ADC_ConfigChannel(&hadc1, &s);
    HAL_ADC_Start(&hadc1);
    if (HAL_ADC_PollForConversion(&hadc1, 10) == HAL_OK) v1 = HAL_ADC_GetValue(&hadc1);
    HAL_ADC_Stop(&hadc1);

    s.Channel = ADC_CHANNEL_2;
    HAL_ADC_ConfigChannel(&hadc1, &s);
    HAL_ADC_Start(&hadc1);
    if (HAL_ADC_PollForConversion(&hadc1, 10) == HAL_OK) v2 = HAL_ADC_GetValue(&hadc1);
    HAL_ADC_Stop(&hadc1);

    /* 12-bit, VDDA=3.3V; I = V / (AIPROPI * RIPROPI), AIPROPI=450uA/A, R=1370 */
    const float scale = (3.3f / 4095.0f) / (450e-6f * 1370.0f);
    if (i1_a) *i1_a = (float)v1 * scale;
    if (i2_a) *i2_a = (float)v2 * scale;
    return true;
}

#else
/* Built without HAL — provide weak stubs so App still links on incomplete Cube trees */
void Platform_Init(void) {}
uint32_t Platform_Millis(void) { return 0; }
void Platform_DelayMs(uint32_t ms) { (void)ms; }
void Platform_UartWrite(const char *s) { (void)s; }
int Platform_UartReadChar(void) { return -1; }
void Platform_SpiCs(bool active) { (void)active; }
bool Platform_SpiTransfer(uint8_t *tx, uint8_t *rx, uint16_t len) { (void)tx;(void)rx;(void)len; return false; }
void Platform_ImuExtiEnable(bool en) { (void)en; }
void Platform_DrvSleep(vd_channel_t ch, bool sleep) { (void)ch;(void)sleep; }
void Platform_DrvDir(vd_channel_t ch, bool positive) { (void)ch;(void)positive; }
void Platform_DrvPwm(vd_channel_t ch, uint16_t duty_0_1000) { (void)ch;(void)duty_0_1000; }
bool Platform_DrvFault(vd_channel_t ch) { (void)ch; return false; }
bool Platform_AdcReadCurrents(float *i1_a, float *i2_a) { if(i1_a)*i1_a=0; if(i2_a)*i2_a=0; return false; }
#endif
