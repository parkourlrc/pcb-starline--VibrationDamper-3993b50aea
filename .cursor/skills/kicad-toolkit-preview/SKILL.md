---
name: kicad-toolkit-preview
description: >-
  Render VibrationDamper KiCad PCB to HTML/SVG preview and placement.json via
  kicad-toolkit (tools/export_pcb_preview.ps1). Use when the user asks to view
  board layout in the browser, regenerate PCB preview, inspect footprint
  placement, open board-preview.html, or mentions kicad-toolkit / HTML PCB viewer.
---

# KiCad toolkit PCB preview (VibrationDamper)

## When to use

- Show / refresh how components are placed on the board
- Agent needs to *see* the layout (browser screenshot) or reason over coords
- User mentions `kicad-toolkit`, `board-preview.html`, or HTML PCB viewer

Prefer this over inventing a KiCad plugin. For Gerbers/DRC/fab use skill `kicad-pcb-fab` instead.

## Prerequisites

- Node.js on PATH
- First run installs `kicad-toolkit` under `tools/pcb-preview/` (GPL-3.0-or-later — local tooling only)

## Workflow

1. **Render** (repo root):

   ```powershell
   .\tools\export_pcb_preview.ps1
   ```

   Optional:

   ```powershell
   .\tools\export_pcb_preview.ps1 -Pcb "path\to\board.kicad_pcb" -Out "path\to\out-dir"
   ```

2. **Outputs** (default):

   | File | Use |
   |------|-----|
   | `pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/preview/board-preview.html` | Front/Back SVG + placement table |
   | `preview/front.svg` / `back.svg` | Standalone SVG |
   | `preview/placement.json` | Refs, libId, x/y mm, rot, side — prefer for text answers |

3. **View**

   - **User / Simple Browser**: open `board-preview.html` directly.
   - **Agent browser MCP**: `file://` is blocked. Serve then navigate:

     ```powershell
     python -m http.server 8765 --directory "pcb\kicad\Harmonic_Damper_KiCad_A10_Routed\preview"
     ```

     Open `http://127.0.0.1:8765/board-preview.html`, screenshot if needed, then stop the server.

4. **Text reasoning**: read `placement.json` first (fast). Use HTML/SVG screenshot only when spatial layout matters.

## Agent rules

- After PCB placement/routing edits, re-run `export_pcb_preview.ps1` before claiming the preview is current
- Do not claim fab-ready from this preview alone (still need KiCad DRC / `kicad-pcb-fab`)
- Do not vendor `kicad-toolkit` into firmware builds
- Details: `tools/pcb-preview/README.md`
