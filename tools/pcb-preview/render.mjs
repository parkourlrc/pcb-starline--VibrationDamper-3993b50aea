#!/usr/bin/env node
/**
 * Render Harmonic_Damper.kicad_pcb to a self-contained HTML preview
 * (kicad-toolkit) plus a placement JSON for agent/text review.
 *
 * Usage (from repo root or this folder):
 *   node tools/pcb-preview/render.mjs
 *   node tools/pcb-preview/render.mjs --pcb path\to\board.kicad_pcb
 */
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import {
  KicadPcbParser,
  PcbSvgRenderer,
} from 'kicad-toolkit/extensions'

const __dirname = path.dirname(fileURLToPath(import.meta.url))
const repoRoot = path.resolve(__dirname, '..', '..')

function argValue(flag) {
  const i = process.argv.indexOf(flag)
  return i >= 0 ? process.argv[i + 1] : null
}

const pcbPath = path.resolve(
  argValue('--pcb') ||
    path.join(
      repoRoot,
      'pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/Harmonic_Damper.kicad_pcb',
    ),
)

const outDir = path.resolve(
  argValue('--out') ||
    path.join(repoRoot, 'pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/preview'),
)

if (!fs.existsSync(pcbPath)) {
  console.error(`PCB not found: ${pcbPath}`)
  process.exit(1)
}

const source = fs.readFileSync(pcbPath, 'utf8')
const fileName = path.basename(pcbPath)
const board = KicadPcbParser.parse(source, { fileName })

const frontSvg = PcbSvgRenderer.render(board, { side: 'front' })
const backSvg = PcbSvgRenderer.render(board, { side: 'back' })

const footprints = extractFootprints(source)
const generatedAt = new Date().toISOString()

fs.mkdirSync(outDir, { recursive: true })

const placement = {
  source: path.relative(repoRoot, pcbPath).replaceAll('\\', '/'),
  generatedAt,
  renderer: 'kicad-toolkit/extensions PcbSvgRenderer',
  count: footprints.length,
  footprints,
}

fs.writeFileSync(
  path.join(outDir, 'placement.json'),
  JSON.stringify(placement, null, 2),
  'utf8',
)
fs.writeFileSync(path.join(outDir, 'front.svg'), frontSvg, 'utf8')
fs.writeFileSync(path.join(outDir, 'back.svg'), backSvg, 'utf8')

const html = buildHtml({
  title: fileName.replace(/\.kicad_pcb$/i, ''),
  sourceRel: placement.source,
  generatedAt,
  frontSvg,
  backSvg,
  footprints,
})

const htmlPath = path.join(outDir, 'board-preview.html')
fs.writeFileSync(htmlPath, html, 'utf8')

console.log(`Wrote ${path.relative(repoRoot, htmlPath)}`)
console.log(`  footprints: ${footprints.length}`)
console.log(`  front.svg / back.svg / placement.json`)

function extractFootprints(text) {
  const items = []
  // Top-level footprint blocks: (footprint "Lib:Name" ... (at x y [rot]) ... (property "Reference" "R1"
  const re =
    /\(footprint\s+"([^"]+)"[\s\S]*?\(at\s+([-\d.]+)\s+([-\d.]+)(?:\s+([-\d.]+))?\)[\s\S]*?\(property\s+"Reference"\s+"([^"]+)"/g
  let m
  while ((m = re.exec(text)) !== null) {
    const libId = m[1]
    const x = Number(m[2])
    const y = Number(m[3])
    const rot = m[4] !== undefined ? Number(m[4]) : 0
    const ref = m[5]
    // layer of footprint is usually right after footprint header
    const slice = text.slice(m.index, m.index + 400)
    const layerMatch = slice.match(/\(layer\s+"([^"]+)"/)
    const layer = layerMatch ? layerMatch[1] : '?'
    const side = layer.startsWith('B.') ? 'back' : 'front'
    items.push({ ref, libId, x, y, rot, layer, side })
  }
  items.sort((a, b) => a.ref.localeCompare(b.ref, undefined, { numeric: true }))
  return items
}

function escapeHtml(s) {
  return String(s)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
}

function buildHtml({ title, sourceRel, generatedAt, frontSvg, backSvg, footprints }) {
  const rows = footprints
    .map(
      (f) =>
        `<tr data-side="${f.side}"><td>${escapeHtml(f.ref)}</td><td>${escapeHtml(f.libId)}</td><td>${f.x.toFixed(2)}</td><td>${f.y.toFixed(2)}</td><td>${f.rot}</td><td>${f.side}</td></tr>`,
    )
    .join('\n')

  return `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>${escapeHtml(title)} — PCB preview</title>
  <style>
    :root {
      --bg: #0f1419;
      --panel: #1a2332;
      --text: #e8eef7;
      --muted: #94a3b8;
      --border: #2a3548;
      --accent: #3d8bfd;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      font-family: "Segoe UI", system-ui, sans-serif;
      background: var(--bg);
      color: var(--text);
    }
    header {
      padding: 0.85rem 1.1rem;
      border-bottom: 1px solid var(--border);
      display: flex;
      flex-wrap: wrap;
      gap: 0.75rem 1.25rem;
      align-items: center;
      justify-content: space-between;
    }
    header h1 {
      margin: 0;
      font-size: 1.05rem;
      font-weight: 600;
    }
    header p {
      margin: 0.2rem 0 0;
      color: var(--muted);
      font-size: 0.78rem;
    }
    .controls {
      display: flex;
      gap: 0.4rem;
      flex-wrap: wrap;
    }
    button {
      background: var(--panel);
      color: var(--text);
      border: 1px solid var(--border);
      border-radius: 6px;
      padding: 0.4rem 0.75rem;
      cursor: pointer;
      font: inherit;
      font-size: 0.85rem;
    }
    button.is-active {
      border-color: var(--accent);
      background: #1e3a5f;
    }
    main {
      display: grid;
      grid-template-columns: minmax(0, 1fr) minmax(220px, 320px);
      gap: 0;
      min-height: calc(100vh - 64px);
    }
    @media (max-width: 900px) {
      main { grid-template-columns: 1fr; }
    }
    .board {
      padding: 1rem;
      overflow: auto;
      background: #0b0f14;
    }
    .board svg {
      display: block;
      max-width: 100%;
      height: auto;
      background: #111827;
      border-radius: 8px;
      border: 1px solid var(--border);
    }
    .board .pane { display: none; }
    .board .pane.is-visible { display: block; }
    aside {
      border-left: 1px solid var(--border);
      background: var(--panel);
      overflow: auto;
      max-height: calc(100vh - 64px);
    }
    aside h2 {
      margin: 0;
      padding: 0.75rem 1rem;
      font-size: 0.85rem;
      border-bottom: 1px solid var(--border);
      color: var(--muted);
      font-weight: 600;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      font-size: 0.75rem;
    }
    th, td {
      padding: 0.35rem 0.55rem;
      border-bottom: 1px solid var(--border);
      text-align: left;
      white-space: nowrap;
    }
    th { color: var(--muted); font-weight: 600; position: sticky; top: 0; background: var(--panel); }
    tr:hover td { background: #243044; }
    .filter {
      padding: 0.5rem 0.75rem;
      border-bottom: 1px solid var(--border);
    }
    .filter input {
      width: 100%;
      background: var(--bg);
      border: 1px solid var(--border);
      color: var(--text);
      border-radius: 6px;
      padding: 0.4rem 0.55rem;
      font: inherit;
    }
  </style>
</head>
<body>
  <header>
    <div>
      <h1>${escapeHtml(title)}</h1>
      <p>${escapeHtml(sourceRel)} · generated ${escapeHtml(generatedAt)} · ${footprints.length} footprints · kicad-toolkit</p>
    </div>
    <div class="controls">
      <button type="button" data-side="front" class="is-active" aria-pressed="true">Front</button>
      <button type="button" data-side="back" aria-pressed="false">Back</button>
    </div>
  </header>
  <main>
    <section class="board" id="board">
      <div class="pane is-visible" data-pane="front">${frontSvg}</div>
      <div class="pane" data-pane="back">${backSvg}</div>
    </section>
    <aside>
      <h2>Placement</h2>
      <div class="filter">
        <input id="q" type="search" placeholder="Filter ref / footprint…" autocomplete="off" />
      </div>
      <table>
        <thead>
          <tr><th>Ref</th><th>Footprint</th><th>X</th><th>Y</th><th>Rot</th><th>Side</th></tr>
        </thead>
        <tbody id="rows">
${rows}
        </tbody>
      </table>
    </aside>
  </main>
  <script>
    const buttons = [...document.querySelectorAll('[data-side]')];
    const panes = [...document.querySelectorAll('[data-pane]')];
    const rows = [...document.querySelectorAll('#rows tr')];
    const q = document.getElementById('q');

    function setSide(side) {
      buttons.forEach((b) => {
        const on = b.dataset.side === side;
        b.classList.toggle('is-active', on);
        b.setAttribute('aria-pressed', String(on));
      });
      panes.forEach((p) => p.classList.toggle('is-visible', p.dataset.pane === side));
    }

    buttons.forEach((b) => b.addEventListener('click', () => setSide(b.dataset.side)));

    q.addEventListener('input', () => {
      const needle = q.value.trim().toLowerCase();
      rows.forEach((tr) => {
        const hay = tr.textContent.toLowerCase();
        tr.style.display = !needle || hay.includes(needle) ? '' : 'none';
      });
    });
  </script>
</body>
</html>
`
}
