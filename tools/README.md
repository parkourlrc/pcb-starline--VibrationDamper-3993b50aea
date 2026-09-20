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
.\tools\flash.cmd -Firmware firmware\stm32\build\VibrationDamper.elf
.\tools\flash.cmd -Firmware out.bin -Erase
.\tools\flash.cmd -ResetOnly
```

`.bin` images program at `0x08000000`.

## `export_fab.ps1` — Gerber / drill / CPL

Requires `kicad-cli` on PATH. Writes into `pcb/fabrication/gerber` and `assembly`.

```powershell
.\tools\export_fab.ps1
```

## `export_pcb_preview.ps1` — HTML board preview (Cursor)

Renders the PCB with **kicad-toolkit** (Node) to a self-contained HTML + SVG + `placement.json` for Simple Browser / agent screenshots. No KiCad plugin.

```powershell
.\tools\export_pcb_preview.ps1
```

Output: `pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/preview/board-preview.html`  
Details: [`pcb-preview/README.md`](pcb-preview/README.md)

## `test_estimator_py.py` — estimator smoke test

```powershell
python .\tools\test_estimator_py.py
```

## `tag_release.ps1` — git tags `hw-a11` / `fw-0.1.0`

Run on a clean committed tree (see [`docs/VERSION.md`](../docs/VERSION.md)).
