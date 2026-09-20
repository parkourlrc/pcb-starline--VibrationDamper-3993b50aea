# A15 compact board (80 × 55 mm)

Edge.Cuts: **(100, 50) → (180, 105)** — still smaller than the original 100 × 65 mm.

All footprints re-placed; **free tracks/vias cleared** (re-route in KiCad).
KiCad DRC reports **0 courtyard/PTH component conflicts**.

## Floorplan

| Zone | Contents |
|------|----------|
| Left edge | J2 (ACT1), J1 (12 V) |
| Right edge | J3 (ACT2) |
| Top-left | U3 + ACT1 passives + C30 |
| Top-right | U4 + ACT2 passives + C40 |
| Center | U1 MCU + local decap |
| Mid-left | U5 / L1 buck + C4–C8 |
| Bottom | D2–F1–D1–C1 power path |
| Bottom-right | U2 IMU + SPI R3–R5 / FB2 / C16–C18 / R6 |
| Bottom-center | J4 SWD at (148, 102) rot 90; J5 UART at (165, 101), clear of C1 and each other |

SMD pitch is ~3.2 mm in driver grids.

## Still required

1. Open PCB in KiCad
2. Press **B** (refill GND zones)
3. Re-route nets (ratsnest)
4. Run **DRC** before fab

Backup: `Harmonic_Damper.kicad_pcb.bak_pre_compact`
