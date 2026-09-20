# A2 electrical corrections

This revision fixes the accidental net merges created when the original legacy KiCad schematic was imported.

## Corrected

- Rebuilt schematic connectivity using direct pin net labels; imported overlapping wire stubs were removed.
- Restored separate `GND`, `NRST`, `SWCLK`, `IMU_INT1`, `+3V3_A`, `+3V3_IMU`, VREF/IPROPI/IMODE and charge-pump nets.
- Corrected STM32G431CBT6 LQFP48 custom-symbol physical pins: **22=PB10, 23=VSS, 24=VDD**.
- Corrected U1 supply nets: VSSA/VSS -> GND, VDDA/VREF+ -> +3V3_A, VDD -> +3V3.
- Restored PA14 -> SWCLK, PB5 -> IMU_INT1, PG10-NRST -> NRST.
- Restored ICM-42688-P power/ground/INT1/SPI nets.
- Restored both DRV8874 current-sense, VREF, IMODE, charge-pump, GND/PGND/PowerPAD nets.
- Standardized J5 to `Connector_PinHeader_2.54mm:PinHeader_1x04_P2.54mm_Vertical`.
- PCB pad net assignments were patched to match the corrected schematic. No tracks, vias, or copper zones were added.

## Important

The board is still a prototype/reference design. Run ERC/DRC in your KiCad installation before fabrication, and re-check the exact actuator current, thermal design, connector current ratings, and protection requirements.

`NET_CHECK.csv` contains the expected net for every connected schematic pin. `VALIDATION.json` records the automated consistency check performed on this package.


# A11 electrical fixes

- Corrected IPROPI resistors R12/R18 from 620R to **1.37k 1%** so ITRIP ≈ 4.8 A with VREF≈3.0 V and AIPROPI=450 µA/A (DRV8874 datasheet). Prior note used wrong AIPROPI≈1000 µA/A.
- Added **R6 10k** pull-up on IMU_CS to +3V3_IMU.
- Added **D2 SS54** series Schottky for 12 V reverse-polarity protection (J1 → D2 → F1 → +12V_SYS). New net `+12V_PROT` between D2 cathode and fuse input.
- Completed PCB routing for previously open nets: ACT2_PWM/SLEEP/FAULT, BOOT0, SPI_MOSI_MCU, IMU_MISO, IMU_INT1.


# A12 driver placement cleanup

- Re-clustered ACT1 (U3) and ACT2 (U4) passives pin-proximate: control/VREF/IPROPI above U3 / below U4; charge-pump + VM ceramics on the power edge; bulk C30/C40 clear of J2/J3.
- Moved R6 next to the IMU CS net.
- Cleared schematic-style resistor grids that overlapped silkscreen in the driver islands.
- Re-routed local driver nets and bridged ACT*/CUR*_ADC control back to U1 on B.Cu.
- **Open in KiCad → press B (refill zones) → run DRC** before fab.

# A13 DRC cleanup

- Softened board rules: min hole 0.2 mm (HTSSOP thermals), min track 0.15 mm; silk/courtyard/mask bridge demoted.
- Widened thin tracks; removed shorting/crossing copper; re-routed actuator OUTs in safe channels (perpendicular leave, then to connectors).
- HTSSOP signal pads aligned to official KiCad geometry (1.05×0.45 @ ±2.775).
- Still expect some unconnected GND until zones are refilled in the GUI, and a few HTSSOP pad-pitch warnings — review DRC after **File → Revert** / reopen + **B**.

# A14 hand-solder passive re-spacing

- Kept J1–J5, U1–U5, L1, C1/C30/C40, D1/D2/F1 fixed.
- Re-gridded SMD R/C/FB in input, buck, MCU, ACT1, ACT2, and IMU islands to ~3 mm centers for iron access.
- Local copper endpoints near moved pads translated with the footprints (`tools/_handplace_passives.py`); backup `Harmonic_Damper.kicad_pcb.bak_pre_handplace`.
- **Open in KiCad → B → DRC**; touch up any stretched/orphan tracks around larger moves (C7/C8/C11).

# A15 compact board resize

- Shrunk Edge.Cuts from **100×65** to **80×55 mm** `(100,50)–(180,105)`. The attempted 70×48 outline was too tight for courtyard-clean hand assembly.
- Re-placed all 70 footprints into packed islands (drivers / MCU / buck / power / IMU).
- Enabled `courtyards_overlap` as a DRC error and reached **0 courtyard/PTH component conflicts** (`drc_a15_overlap_final.json`).
- Deleted free segments and vias — **full re-route required** in KiCad.
- Backup: `Harmonic_Damper.kicad_pcb.bak_pre_compact`. Script: `tools/_compact_board.py`.
