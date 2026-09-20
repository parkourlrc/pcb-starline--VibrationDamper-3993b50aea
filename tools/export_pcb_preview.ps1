<#
.SYNOPSIS
  Render Harmonic_Damper.kicad_pcb to HTML/SVG preview for Cursor Simple Browser.

.DESCRIPTION
  Uses Node + kicad-toolkit (no kicad-cli required). Writes:
    pcb/kicad/.../preview/board-preview.html
    front.svg / back.svg / placement.json

.EXAMPLE
  .\tools\export_pcb_preview.ps1
  # then open preview\board-preview.html in Cursor Simple Browser
#>
[CmdletBinding()]
param(
  [string]$Pcb = "",
  [string]$Out = ""
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
if (-not $Root) { $Root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path }

$PreviewDir = Join-Path $Root "tools\pcb-preview"
$Pkg = Join-Path $PreviewDir "package.json"
$LockOrMods = Join-Path $PreviewDir "node_modules\kicad-toolkit"

if (-not (Test-Path $Pkg)) {
  throw "Missing $Pkg"
}

if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  throw "Node.js required on PATH (https://nodejs.org/)"
}

Push-Location $PreviewDir
try {
  if (-not (Test-Path $LockOrMods)) {
    Write-Host "Installing kicad-toolkit..."
    npm install --no-fund --no-audit
    if ($LASTEXITCODE -ne 0) { throw "npm install failed" }
  }

  $args = @("render.mjs")
  if ($Pcb) { $args += @("--pcb", $Pcb) }
  if ($Out) { $args += @("--out", $Out) }

  Write-Host "Rendering PCB preview..."
  & node @args
  if ($LASTEXITCODE -ne 0) { throw "render.mjs failed" }
}
finally {
  Pop-Location
}

$Html = Join-Path $Root "pcb\kicad\Harmonic_Damper_KiCad_A10_Routed\preview\board-preview.html"
if ($Out) {
  $Html = Join-Path $Out "board-preview.html"
}

Write-Host ""
Write-Host "Open in Cursor Simple Browser:"
Write-Host "  $Html"
Write-Host "Agent text index: placement.json next to the HTML."
