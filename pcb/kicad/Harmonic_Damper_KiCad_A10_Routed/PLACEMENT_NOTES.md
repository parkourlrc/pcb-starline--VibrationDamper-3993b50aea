# A12 component placement (driver islands)

Board outline unchanged: 100 × 65 mm (Edge.Cuts X=100..200, Y=50..115).

## Driver islands
- **ACT1 / U3** (left, rot 90): control/VREF/IPROPI/IMODE passives on the top pin edge; C33/C34 charge-pump and C31/C32 VM ceramics on the bottom edge; C30 bulk at ~(109.5, 78) clear of J2.
- **ACT2 / U4** (right, rot 270, mirrored): control passives on the bottom pin edge; charge-pump/VM ceramics on the top edge; C40 bulk at ~(190.5, 54.5) clear of J3.
- R6 IMU_CS pull-up moved next to the IMU.

## Still required
Press **B** to refill GND zones, then run full DRC in KiCad before fabrication.
