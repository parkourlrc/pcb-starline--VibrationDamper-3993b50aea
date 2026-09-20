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
