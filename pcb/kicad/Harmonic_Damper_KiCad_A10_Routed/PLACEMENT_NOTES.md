# A1 component placement

This revision changes PCB component placement only. No tracks were routed.

## Board outline
- 100 mm x 65 mm
- Edge.Cuts: X=100..200 mm, Y=50..115 mm

## Placement concept
- ACTUATOR 1 connector and DRV8874 on the left side.
- ACTUATOR 2 connector and DRV8874 on the right side.
- Driver bulk/charge-pump/current-control parts are grouped around each driver.
- 12 V input, protection and buck regulator are in the lower-left area.
- STM32G431 is centered in the lower-middle control area.
- SWD/UART are accessible from the lower edge/control area.
- ICM-42688-P is in the lower-right clean area, away from both H-bridges and the buck inductor.

## CRITICAL: netlist conversion issue
Do NOT route or manufacture this board yet.

The KiCad legacy-to-modern conversion lost or reassigned several intended nets. Examples seen in the current PCB netlist:
- STM32 PA14 / SWCLK is incorrectly assigned to +12V_SYS.
- GND pins/pads on several devices are incorrectly assigned to +3V3.
- Intended nets GND, NRST, SWCLK, IMU_INT1 and +3V3_A are missing from the PCB net list.

The placement is usable as a mechanical/layout starting point, but the schematic/netlist must be repaired and PCB updated from the corrected schematic before routing.
