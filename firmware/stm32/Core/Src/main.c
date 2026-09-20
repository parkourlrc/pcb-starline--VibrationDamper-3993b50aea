/**
 * Thin main glue. After CubeMX generation, merge USER CODE calls:
 *   App_Init();
 *   while(1) { App_Loop(); }
 * Or replace generated main body with this file's loop.
 */
#include "app.h"

#if defined(USE_HAL_DRIVER)
#include "main.h"

int main(void)
{
    HAL_Init();
    SystemClock_Config();
    MX_GPIO_Init();
    MX_ADC1_Init();
    MX_SPI1_Init();
    MX_TIM1_Init();
    MX_USART2_UART_Init();

    App_Init();
    while (1) {
        App_Loop();
    }
}

#else
/* Host / smoke entry */
int main(void)
{
    App_Init();
    for (int i = 0; i < 10; i++) {
        App_Loop();
    }
    return 0;
}
#endif
