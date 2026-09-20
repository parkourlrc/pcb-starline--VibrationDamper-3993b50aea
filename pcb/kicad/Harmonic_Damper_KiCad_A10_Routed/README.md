# Harmonic Damper KiCad A11 — electrical fixes + routing complete

Open `Harmonic_Damper.kicad_pro` in KiCad 10, then open PCB Editor.

Routing strategy:
- F.Cu: high-current actuator outputs, buck switching loop, driver charge-pump/reference networks, filtered analog/IMU power and short SMD fan-outs.
- B.Cu: +12 V backbone, +3.3 V distribution and long low-current control/SPI/debug signals.
- GND zones are defined on both F.Cu and B.Cu; press **B** after opening to refill them.

## Required before fabrication
1. Press **B** to refill copper zones.
2. Run **Inspect → Design Rules Checker**.
3. Resolve every DRC issue before Gerbers.
4. KiCad CLI/pcbnew is not installed in this execution environment, so KiCad's native DRC could not be run here.
5. For actuator currents in the multi-amp range, use 2 oz outer copper and verify DRV8874/connector/PCB temperature with the actual actuator.
6. A11: IPROPI=1.37k (~4.8 A trip), IMU CS pull-up R6, reverse Schottky D2, remaining signal nets routed — still run native KiCad DRC before fab.

Widths: actuator outputs 2.5 mm; main 12 V 1.5–2.0 mm; +3V3 0.5–0.7 mm; signals 0.20–0.25 mm.
