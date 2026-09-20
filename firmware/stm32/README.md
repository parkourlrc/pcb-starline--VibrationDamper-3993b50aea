# VibrationDamper firmware (STM32G431)

## Layout

```
firmware/stm32/
├── App/           # application code (safe across CubeMX regenerations)
├── Core/          # CubeMX-owned + thin main glue
├── Platform/      # HAL port wrappers
├── CMakeLists.txt
├── VibrationDamper.ioc
└── README.md
```

## CubeMX

1. Open `VibrationDamper.ioc` in STM32CubeMX (or recreate from pin table below).
2. Generate code into this folder (keep user sections / App outside Core).
3. Build with STM32CubeIDE or CMake + arm-none-eabi-gcc.

### Pin map (must match PCB)

| Function | Pin | Peripheral |
|----------|-----|------------|
| CUR1 | PA0 | ADC1_IN1 |
| CUR2 | PA1 | ADC1_IN2 |
| UART_TX | PA2 | USART2_TX |
| UART_RX | PA3 | USART2_RX |
| SPI_SCK | PA5 | SPI1_SCK |
| IMU_MISO | PA6 | SPI1_MISO |
| SPI_MOSI | PA7 | SPI1_MOSI |
| ACT1_PWM | PA8 | TIM1_CH1 |
| ACT2_PWM | PA9 | TIM1_CH2 |
| SWDIO | PA13 | SWD |
| SWCLK | PA14 | SWD |
| ACT1_DIR | PB0 | GPIO out |
| ACT2_DIR | PB1 | GPIO out |
| IMU_INT1 | PB5 | EXTI5 |
| IMU_CS | PB6 | GPIO out |
| ACT1_SLEEP | PB10 | GPIO out |
| ACT2_SLEEP | PB11 | GPIO out |
| ACT1_FAULT | PB12 | GPIO in (OD) |
| ACT2_FAULT | PB13 | GPIO in (OD) |

Suggested clocks: HSI → PLL → 170 MHz SYSCLK. TIM1 PWM ~20–40 kHz. SPI1 ≤ 8 MHz for IMU. USART2 115200 8N1.

## Build (CMake, after Cube generate)

```bash
cmake -S firmware/stm32 -B firmware/stm32/build -DTOOLCHAIN=arm
cmake --build firmware/stm32/build
```

Host test of estimator/canceller math:

```bash
cmake -S firmware/stm32 -B firmware/stm32/build-host -DTOOLCHAIN=host
cmake --build firmware/stm32/build-host
./firmware/stm32/build-host/vd_host_tests
```

## Flash

```powershell
.\tools\flash.cmd -Firmware firmware\stm32\build\VibrationDamper.elf
```
