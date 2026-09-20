# Harmonic Damper KiCad A12 — driver placement cleanup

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
6. A12: ACT1/ACT2 passives re-clustered around U3/U4; C30/C40 cleared from connectors; control nets re-bridged — still run native KiCad DRC before fab.

Widths: actuator outputs 2.5 mm; main 12 V 1.5–2.0 mm; +3V3 0.5–0.7 mm; signals 0.20–0.25 mm.

## Cursor HTML preview

```powershell
.\tools\export_pcb_preview.ps1
```

Open `preview/board-preview.html` in Simple Browser. Details: `tools/pcb-preview/README.md`.
