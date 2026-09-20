---
description: KiCad PCB fabrication workflow with kicad-cli for VibrationDamper — zones reminder, DRC, Gerber/drill/CPL export. Use when exporting Gerbers, running fab checklist, ordering boards, or when the user mentions kicad-cli, DRC, or fabrication.
---

# KiCad PCB fab (VibrationDamper)

## When to use

User asks to export Gerbers, run fab package, order PCB, or use `kicad-cli` / DRC.

## Prerequisites

- KiCad 10 with `kicad-cli` on PATH (`C:\Program Files\KiCad\10.0\bin`)
- Project: `pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/Harmonic_Damper.kicad_pcb`

## Workflow

1. **Verify CLI**
   ```powershell
   kicad-cli version
   ```

2. **Remind GUI steps the agent cannot skip**
   - Open PCB in KiCad → press **B** (refill zones)
   - Run **Inspect → Design Rules Checker**
   - Schematic **ERC**
   - Spot-check A11: D2, R6, R12/R18=1.37k

3. **Export** (from repo root)
   ```powershell
   .\tools\export_fab.ps1
   ```
   Outputs: `pcb/fabrication/gerber/`, `pcb/fabrication/assembly/`

4. **Manual kicad-cli** (if script fails)
   ```powershell
   $pcb = "pcb\kicad\Harmonic_Damper_KiCad_A10_Routed\Harmonic_Damper.kicad_pcb"
   kicad-cli pcb export gerbers --output pcb\fabrication\gerber --layers "F.Cu,B.Cu,F.SilkS,B.SilkS,F.Mask,B.Mask,Edge.Cuts" $pcb
   kicad-cli pcb export drill --output pcb\fabrication\gerber $pcb
   kicad-cli pcb export pos --output pcb\fabrication\assembly\Harmonic_Damper_A11_cpl.csv --format csv --units mm --side both $pcb
   ```

5. **Sign-off**
   - Complete `pcb/fabrication/FAB_CHECKLIST.md`
   - Order: 2-layer, **2 oz** outer copper, ENIG/HASL, use `bom/BOM_orderable.csv`
   - Mark backlog **B-1…B-6** in `docs/BACKLOG.md`

## Do not

- Claim “ready to order” without DRC confirmation from the user/KiCad GUI
- Regenerate nets that break `NET_CHECK.csv` without updating PCB pads
