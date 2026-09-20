<#
.SYNOPSIS
  Export Gerbers / drill / CPL from the A11 KiCad project (requires kicad-cli).
#>
[CmdletBinding()]
param(
    [string]$ProjectDir = ""
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
if (-not $ProjectDir) {
    $ProjectDir = Join-Path $Root "pcb\kicad\Harmonic_Damper_KiCad_A10_Routed"
}
$Pcb = Join-Path $ProjectDir "Harmonic_Damper.kicad_pcb"
$OutGerber = Join-Path $Root "pcb\fabrication\gerber"
$OutAsm = Join-Path $Root "pcb\fabrication\assembly"

$cli = Get-Command "kicad-cli" -ErrorAction SilentlyContinue
if (-not $cli) {
    Write-Host @"
kicad-cli not found on PATH.

Manual path:
  1. Open $Pcb in KiCad
  2. Press B to refill zones
  3. Run DRC
  4. Fabrication Outputs → Gerbers / Drill / Component Placement
  5. Copy outputs into pcb\fabrication\gerber and assembly
"@
    exit 2
}

New-Item -ItemType Directory -Force -Path $OutGerber, $OutAsm | Out-Null

Write-Host "Exporting Gerbers to $OutGerber"
& kicad-cli pcb export gerbers --output $OutGerber --layers "F.Cu,B.Cu,F.SilkS,B.SilkS,F.Mask,B.Mask,Edge.Cuts" $Pcb
if ($LASTEXITCODE -ne 0) { throw "gerber export failed" }

Write-Host "Exporting drill"
& kicad-cli pcb export drill --output $OutGerber $Pcb
if ($LASTEXITCODE -ne 0) { throw "drill export failed" }

Write-Host "Exporting position file"
& kicad-cli pcb export pos --output (Join-Path $OutAsm "Harmonic_Damper_A11_cpl.csv") --format csv --units mm --side both $Pcb
if ($LASTEXITCODE -ne 0) { throw "pos export failed" }

Write-Host "Done. Complete FAB_CHECKLIST.md before ordering."
