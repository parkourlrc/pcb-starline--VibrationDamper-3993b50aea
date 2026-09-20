# Fabrication package (A11)

## Pre-export checklist (KiCad 10)

Do this on a machine with KiCad before ordering:

1. Open `pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/Harmonic_Damper.kicad_pro`.
2. PCB Editor → press **B** to refill copper zones.
3. Schematic → **Inspect → Electrical Rules Checker** — zero errors.
4. PCB → **Inspect → Design Rules Checker** — zero errors/warnings you care about.
5. Spot-check A11: D2 SS54 between J1 and F1, R6 CS pull-up, R12/R18 = 1.37k, ACT2/SPI/IMU/BOOT0 routed.
6. Plot Gerbers + drill; export CPL; refresh BOM with orderable MPNs.

## Order parameters

| Parameter | Value |
|-----------|-------|
| Layers | 2 |
| Outer copper | **2 oz** recommended |
| Thickness | 1.6 mm |
| Finish | ENIG or HASL lead-free |
| Qty | 5–10 + SMT assembly if possible |
| Board size | 100 × 65 mm |

## This folder

| Path | Contents |
|------|----------|
| [bom/BOM_orderable.csv](bom/BOM_orderable.csv) | Orderable MPN suggestions |
| [gerber/README.md](gerber/README.md) | Where to place Gerber zip after export |
| [assembly/README.md](assembly/README.md) | CPL / centroid notes |
| [FAB_CHECKLIST.md](FAB_CHECKLIST.md) | Sign-off before click “order” |

## Export helper

From repo root (requires `kicad-cli` on PATH):

```powershell
.\tools\export_fab.ps1
```

If KiCad is not installed, run the checklist manually and drop files into `gerber/`, `bom/`, `assembly/`.
