# Bring-up procedure

Hardware: A11 board. Tools: 12 V PSU, ST-Link, USB-UART, multimeter.

## 1. Power

1. No actuators on J2/J3 initially.
2. Apply **12 V** to J1 (observe polarity; D2 protects reverse).
3. Measure **~3.3 V** on TP2 / J4.1 / J5.1.
4. Quiescent current should be low (tens of mA without enable).

## 2. SWD

J4: `1=+3V3 2=SWDIO 3=SWCLK 4=NRST 5=GND 6=GND`

```powershell
.\tools\flash.cmd -Firmware path\to\VibrationDamper.elf
```

Or CubeProgrammer Connect Under Reset.

## 3. UART

J5: `1=+3V3 2=GND 3=UART_TX 4=UART_RX` @ **115200 8N1**.

Expect: `VibrationDamper CLI ready` / `App init OK`.

```
help
status
```

## 4. IMU

`status` should eventually show rising `snr` when the board is shaken in X/Y. If `fault` includes IMU bit, check SPI wiring and WHO_AM_I (0x47).

## 5. Drivers (bench)

1. Small resistive load or spare coil on J2/J3.
2. `gain 0.05` then `enable`.
3. Scope OUT; confirm PH/EN behavior and nFAULT high.
4. `disable` → outputs off / sleep.

## 6. Current sense

With load, `status` currents should move; calibrate zero with actuators disconnected at boot (`AdcCurrent_CalibrateZero`).

## Smoke checklist

- [ ] 3.3 V OK
- [ ] SWD flash OK
- [ ] CLI responds
- [ ] IMU lock when excited
- [ ] PWM on enable
- [ ] Fault → sleep
