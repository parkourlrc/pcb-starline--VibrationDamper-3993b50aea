# Harmonic Damper KiCad A15 — compact 80×55 mm

Open `Harmonic_Damper.kicad_pro` in KiCad 10, then open PCB Editor.

Board outline: **80 × 55 mm** (Edge.Cuts 100,50 → 180,105). Tracks were cleared after re-placement — re-route, then DRC. Component placement is courtyard-clean.

Routing strategy:
- F.Cu: high-current actuator outputs, buck switching loop, driver charge-pump/reference networks, filtered analog/IMU power and short SMD fan-outs.
- B.Cu: +12 V backbone, +3.3 V distribution and long low-current control/SPI/debug signals.
- GND zones are defined on both F.Cu and B.Cu; press **B** after opening to refill them.

## Required before fabrication
1. Re-route nets (ratsnest after A15 compact place).
2. Press **B** to refill copper zones.
3. Run **Inspect → Design Rules Checker**.
4. Resolve every DRC issue before Gerbers.
5. For actuator currents in the multi-amp range, use 2 oz outer copper and verify DRV8874/connector/PCB temperature with the actual actuator.

Widths: actuator outputs 2.5 mm; main 12 V 1.5–2.0 mm; +3V3 0.5–0.7 mm; signals 0.20–0.25 mm.

## Cursor HTML preview

```powershell
.\tools\export_pcb_preview.ps1
```

Open `preview/board-preview.html` in Simple Browser. Details: `tools/pcb-preview/README.md`.
