# Tools

## `flash.ps1` / `flash.cmd` — SWD programming

Flashes the STM32G431 over **ST-Link** using connector **J4**.

| J4 pin | Signal |
|--------|--------|
| 1 | +3V3 |
| 2 | SWDIO |
| 3 | SWCLK |
| 4 | NRST |
| 5 | GND |
| 6 | GND |

### Requirements

1. ST-Link V2/V3 wired to J4 (GND required).
2. Board powered: **12 V on J1**, or 3.3 V from the probe on J4.1.
3. [STM32CubeProgrammer](https://www.st.com/en/development-tools/stm32cubeprog.html) (preferred), or OpenOCD on `PATH`.

### Usage

```powershell
# from repo root — auto-picks newest .elf/.hex/.bin under firmware/
.\tools\flash.cmd

# explicit image
.\tools\flash.cmd -Firmware firmware\stm32\build\VibrationDamper.elf

# full erase, then program
.\tools\flash.cmd -Firmware out.bin -Erase

# reset only
.\tools\flash.cmd -ResetOnly
```

`.bin` files are written at `0x08000000`.

If CLI is not on `PATH`:

```powershell
$env:STM32_PROGRAMMER_CLI = "C:\Program Files\STMicroelectronics\STM32Cube\STM32CubeProgrammer\bin\STM32_Programmer_CLI.exe"
.\tools\flash.cmd -Firmware path\to\app.elf
```
