# Vibration Damper

<p align="center">
  <img src="docs/images/electronic-vibration-damper.jpg" alt="Electronic Vibration Damper — Sensor → STM32 Controller → Electromagnetic Actuator" width="100%">
</p>

Active harmonic / vibration damper controller for CNC and similar machinery. The board senses motion with a 6-axis IMU and drives two linear actuators through H-bridge motor drivers under an STM32 MCU.

> **Status:** hardware prototype / reference design. Firmware is scaffolded but not implemented yet. Run ERC/DRC in KiCad before any fabrication.

## Features

- **MCU:** STM32G431CBT6 (LQFP48)
- **IMU:** ICM-42688-P over SPI (with INT1)
- **Actuators:** dual DRV8874PWP H-bridges (DRV8876 pin-compatible at lower current)
- **Power:** 12 V input → AP63203 3.3 V buck; TVS and fuse on the input rail
- **I/O:** current sense ADC, nFAULT / SLEEP / DIR / PWM per channel, SWD + UART debug
- **Board:** 100 × 65 mm, 2-layer KiCad design (A10 routed revision)

## Repository layout

```
VibrationDamper/
├── pcb/
│   ├── kicad/Harmonic_Damper_KiCad_A10_Routed/   # schematic, PCB, BOM, notes
│   ├── fabrication/                             # gerbers / BOM / assembly (planned)
│   └── docs/
├── firmware/
│   └── stm32/                                   # CubeMX-style tree (App / Core / Drivers)
├── docs/images/                                 # README preview and docs assets
└── tools/                                       # flash.ps1 / flash.cmd (ST-Link SWD)
```

## Hardware (KiCad)

Open the project in **KiCad 10** (or recent KiCad 8/9 with import):

```
pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/Harmonic_Damper.kicad_pro
```

Then open **PCB Editor**. Press **B** to refill copper zones after opening.

| Document | Path |
|---|---|
| Board README / routing notes | [`pcb/kicad/.../README.md`](pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/README.md) |
| Electrical corrections | [`CORRECTIONS.md`](pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/CORRECTIONS.md) |
| Pin / net map | [`NETS.md`](pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/NETS.md) |
| BOM | [`BOM.csv`](pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/BOM.csv) |

### Control pin map (summary)

| Function | MCU pin |
|---|---|
| ACT1 / ACT2 PWM | PA8 / PA9 (TIM1) |
| ACT1 / ACT2 DIR | PB0 / PB1 |
| ACT1 / ACT2 SLEEP | PB10 / PB11 |
| ACT1 / ACT2 FAULT | PB12 / PB13 |
| Current sense | PA0 / PA1 (ADC) |
| IMU SPI | PA5–PA7, PB6 (+ PB5 INT1) |
| SWD / UART | PA13–PA14 / PA2–PA3 |

### Before fabrication

1. Refill zones (**B**).
2. Run **Inspect → Design Rules Checker** and clear all issues.
3. For multi-amp actuator currents, prefer **2 oz** outer copper and validate thermal design (drivers, connectors, traces) with the real load.
4. Trace widths used in the A10 layout: actuator outs **2.5 mm**, main 12 V **1.5–2.0 mm**, +3V3 **0.5–0.7 mm**, signals **0.20–0.25 mm**.

## Firmware

Target tree: `firmware/stm32/` (App, Core, Drivers, Middlewares). Application sources are not filled in yet.

Planned responsibilities:

- Read ICM-42688-P over SPI
- Closed-loop / harmonic cancellation control
- Dual-channel PWM + direction drive for DRV8874
- Current monitoring and fault handling
- SWD programming and UART diagnostics

### Flashing (SWD / J4)

```powershell
.\tools\flash.cmd -Firmware path\to\VibrationDamper.elf
```

See [`tools/README.md`](tools/README.md) for J4 pinout, ST-Link wiring, and options (`-Erase`, `-ResetOnly`).

## Getting started

1. Clone the repo.
2. Open the KiCad project under `pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/`.
3. Review `CORRECTIONS.md` and `NETS.md`.
4. Run ERC/DRC locally before exporting Gerbers.
5. Firmware: wait for App/Core sources, or start from an STM32CubeMX project for STM32G431CBT6 matching the pin map above.
6. Flash with `.\tools\flash.cmd` once you have an `.elf` / `.hex` / `.bin`.

## License

This project is **open source** under the [MIT License](LICENSE).

You are free to use, copy, modify, merge, publish, distribute, and sublicense the hardware designs, firmware, and documentation in this repository, provided the copyright notice and license text are included. See [`LICENSE`](LICENSE) for the full terms.

## Links

- Repository: https://github.com/starline/VibrationDamper
