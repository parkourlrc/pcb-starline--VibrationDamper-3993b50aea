# Vibration Damper

<p align="center">
  <img src="docs/images/electronic-vibration-damper.jpg" alt="Electronic Vibration Damper — Sensor → STM32 Controller → Electromagnetic Actuator" width="100%">
</p>

Active harmonic / vibration damper controller for CNC spindles. An ICM-42688-P IMU estimates the dominant vibration harmonic; an STM32G431 drives two voice-coil actuators through DRV8874 H-bridges to cancel it (**IMU-only** in v1 — no CNC RPM sync).

> **Status:** prototype stack ready — PCB **A11**, firmware **0.1.0** App scaffold (estimator/canceller/CLI). Run KiCad ERC/DRC before fab; generate CubeHAL and flash to hardware for bring-up.

## Features

- **MCU:** STM32G431CBT6 (LQFP48)
- **IMU:** ICM-42688-P over SPI (with INT1)
- **Actuators:** dual DRV8874PWP H-bridges (PH/EN), ITRIP ≈ 4.8 A
- **Power:** 12 V → fuse, SS54 reverse protect, TVS, AP63203 3.3 V buck
- **Control:** TIM1 PWM, current ADC, UART CLI, SWD
- **Board:** 100 × 65 mm, 2-layer KiCad (**A11**)

## Repository layout

```
VibrationDamper/
├── pcb/
│   ├── kicad/Harmonic_Damper_KiCad_A10_Routed/   # A11 schematic/PCB
│   └── fabrication/                             # BOM, checklists, Gerber drop zone
├── firmware/stm32/                              # App + Platform + CubeMX .ioc
├── docs/                                        # requirements, mechanics, bring-up, tuning
└── tools/                                       # flash, export_fab, tests, tags
```

## Documentation

| Doc | Path |
|-----|------|
| Requirements v1 | [`docs/requirements-v1.md`](docs/requirements-v1.md) |
| Mechanics / actuators | [`docs/mechanics-v1.md`](docs/mechanics-v1.md) |
| Bring-up | [`docs/bringup.md`](docs/bringup.md) |
| Tuning | [`docs/tuning.md`](docs/tuning.md) |
| Spindle test | [`docs/spindle-test.md`](docs/spindle-test.md) |
| Spectrum capture | [`docs/spectrum-capture.md`](docs/spectrum-capture.md) |
| Versions / tags | [`docs/VERSION.md`](docs/VERSION.md) |
| Backlog (задачи) | [`docs/BACKLOG.md`](docs/BACKLOG.md) |
| Fab package | [`pcb/fabrication/README.md`](pcb/fabrication/README.md) |

## Hardware (KiCad)

```
pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/Harmonic_Damper.kicad_pro
```

1. PCB Editor → **B** (refill zones).
2. ERC + DRC — must be clean.
3. `.\tools\export_fab.ps1` (needs `kicad-cli`) or manual Gerber/CPL into `pcb/fabrication/`.
4. Order **2 oz** outer copper; use [`BOM_orderable.csv`](pcb/fabrication/bom/BOM_orderable.csv).

Pin map: [`NETS.md`](pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/NETS.md).

## Firmware

See [`firmware/stm32/README.md`](firmware/stm32/README.md).

- Open `VibrationDamper.ioc` in CubeMX → generate HAL into `Core/` / `Drivers/`.
- Application code lives in `App/` (estimator, canceller, DRV8874, IMU, ADC, safety, CLI).
- Host math check: `python tools/test_estimator_py.py`

```powershell
.\tools\flash.cmd -Firmware firmware\stm32\build\VibrationDamper.elf
```

UART CLI (115200): `status | enable | disable | gain <x> | band <fmin> <fmax> | clear | save | help`

## Getting started

1. Capture spindle spectrum → confirm 50–500 Hz band ([`spectrum-capture.md`](docs/spectrum-capture.md)).
2. Finish KiCad DRC → order A11 boards.
3. Build bracket + choose voice-coils ([`mechanics-v1.md`](docs/mechanics-v1.md)).
4. CubeMX generate → build → flash → [`bringup.md`](docs/bringup.md).
5. Tune on spindle ([`tuning.md`](docs/tuning.md), [`spindle-test.md`](docs/spindle-test.md)).
6. After commit: `.\tools\tag_release.ps1` → tags `hw-a11`, `fw-0.1.0`.

## License

MIT — see [`LICENSE`](LICENSE).

## Links

- Repository: https://github.com/starline/VibrationDamper
