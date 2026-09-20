# PCB HTML preview (Cursor)

Renders `Harmonic_Damper.kicad_pcb` to a **self-contained** HTML page (front/back SVG + placement table) using [kicad-toolkit](https://www.npmjs.com/package/kicad-toolkit). No KiCad GUI / plugin required.

## Why this path

| Approach | Cursor fit |
|----------|------------|
| **This (`kicad-toolkit`)** | Parse board on disk → HTML + `placement.json`; agent can open in Simple Browser / local HTTP and screenshot |
| `kicad-cli` SVG | Accurate native plot, but needs KiCad on PATH |
| KiCad Action Plugin | Only useful for live editor IPC; not needed for file-based preview |

## Usage

From repo root:

```powershell
.\tools\export_pcb_preview.ps1
```

Or:

```powershell
cd tools\pcb-preview
npm install   # first time
npm run render
```

Outputs (default):

- `pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/preview/board-preview.html`
- `front.svg` / `back.svg`
- `placement.json` — refs, footprints, x/y/rot/side for text reasoning

### View in Cursor

1. **Simple Browser**: open `board-preview.html` (or serve the `preview/` folder).
2. **Agent browser MCP**: `file://` is blocked — serve briefly, e.g.  
   `python -m http.server 8765 --directory pcb\kicad\Harmonic_Damper_KiCad_A10_Routed\preview`  
   then open `http://127.0.0.1:8765/board-preview.html`.

## License note

`kicad-toolkit` is **GPL-3.0-or-later**. It is a local Node dependency under `tools/pcb-preview/` for preview tooling; do not bundle it into proprietary firmware distributions without reviewing GPL obligations.
