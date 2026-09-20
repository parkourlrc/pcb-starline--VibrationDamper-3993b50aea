<#
.SYNOPSIS
  Flash VibrationDamper firmware to STM32G431 via SWD (ST-Link).

.DESCRIPTION
  Connector J4: 1=+3V3, 2=SWDIO, 3=SWCLK, 4=NRST, 5=GND, 6=GND
  Power the board from 12 V (J1) or from ST-Link 3.3 V on J4.1.
  Requires STM32CubeProgrammer CLI, or OpenOCD as fallback.

.PARAMETER Firmware
  Path to .elf / .hex / .bin (bin is written at 0x08000000).

.PARAMETER ResetOnly
  Connect and reset the MCU without programming.

.PARAMETER Erase
  Full chip erase before download.

.EXAMPLE
  .\tools\flash.ps1
  .\tools\flash.ps1 -Firmware firmware\stm32\build\VibrationDamper.elf
  .\tools\flash.ps1 -Firmware out.bin -Erase
#>
[CmdletBinding()]
param(
    [string]$Firmware = "",
    [switch]$ResetOnly,
    [switch]$Erase
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot

function Find-CubeProgrammer {
    $fromPath = Get-Command "STM32_Programmer_CLI.exe" -ErrorAction SilentlyContinue
    $candidates = @(
        $env:STM32_PROGRAMMER_CLI
        $(if ($fromPath) { $fromPath.Source })
        "${env:ProgramFiles}\STMicroelectronics\STM32Cube\STM32CubeProgrammer\bin\STM32_Programmer_CLI.exe"
        "${env:ProgramFiles(x86)}\STMicroelectronics\STM32Cube\STM32CubeProgrammer\bin\STM32_Programmer_CLI.exe"
        "$env:LOCALAPPDATA\Programs\STM32Cube\STM32CubeProgrammer\bin\STM32_Programmer_CLI.exe"
    ) | Where-Object { $_ }

    foreach ($p in $candidates) {
        if ($p -and (Test-Path -LiteralPath $p)) { return $p }
    }

    Get-ChildItem -Path @(
        "${env:ProgramFiles}\STMicroelectronics"
        "${env:ProgramFiles(x86)}\STMicroelectronics"
        "$env:LOCALAPPDATA\Programs"
    ) -Filter "STM32_Programmer_CLI.exe" -Recurse -ErrorAction SilentlyContinue |
        Select-Object -First 1 -ExpandProperty FullName
}

function Find-OpenOcd {
    $c = Get-Command "openocd.exe" -ErrorAction SilentlyContinue
    if ($c) { return $c.Source }
    return $null
}

function Resolve-Firmware([string]$Path) {
    if ($Path) {
        $full = if ([IO.Path]::IsPathRooted($Path)) { $Path } else { Join-Path (Get-Location) $Path }
        if (-not (Test-Path -LiteralPath $full)) {
            throw "Firmware not found: $full"
        }
        return (Resolve-Path -LiteralPath $full).Path
    }

    $searchRoots = @(
        (Join-Path $Root "firmware\stm32"),
        (Join-Path $Root "firmware"),
        $Root
    )
    $patterns = @("*.elf", "*.hex", "*.bin")
    $hits = foreach ($dir in $searchRoots) {
        if (-not (Test-Path $dir)) { continue }
        Get-ChildItem -Path $dir -Include $patterns -Recurse -File -ErrorAction SilentlyContinue |
            Where-Object { $_.FullName -notmatch '\\(\.git|Drivers|Middlewares)\\' } |
            Sort-Object LastWriteTime -Descending
    }

    $pick = $hits | Select-Object -First 1
    if (-not $pick) {
        throw @"
No firmware image found (.elf / .hex / .bin).

Build the STM32 project first, then run:
  .\tools\flash.ps1 -Firmware path\to\VibrationDamper.elf
"@
    }
    Write-Host "Auto-selected newest image: $($pick.FullName)"
    return $pick.FullName
}

Write-Host "VibrationDamper SWD flash (STM32G431 / J4)"
Write-Host "  J4: 1=+3V3  2=SWDIO  3=SWCLK  4=NRST  5=GND  6=GND"

$cli = Find-CubeProgrammer
if ($cli) {
    Write-Host "Using CubeProgrammer: $cli"

    if ($ResetOnly) {
        & $cli -c port=SWD freq=4000 mode=UR -rst
        if ($LASTEXITCODE -ne 0) { throw "Reset failed (exit $LASTEXITCODE)" }
        Write-Host "Reset OK."
        exit 0
    }

    $fw = Resolve-Firmware $Firmware
    $ext = [IO.Path]::GetExtension($fw).ToLowerInvariant()

    $args = @("-c", "port=SWD", "freq=4000", "mode=UR")
    if ($Erase) {
        $args += @("-e", "all")
    }

    if ($ext -eq ".bin") {
        $args += @("-d", $fw, "0x08000000")
    }
    else {
        $args += @("-d", $fw)
    }
    $args += @("-v", "-rst")

    Write-Host "Command: STM32_Programmer_CLI $($args -join ' ')"
    & $cli @args
    if ($LASTEXITCODE -ne 0) { throw "Flash failed (exit $LASTEXITCODE)" }
    Write-Host "Flash OK."
    exit 0
}

$openocd = Find-OpenOcd
if ($openocd) {
    Write-Host "CubeProgrammer not found; using OpenOCD: $openocd"
    if ($ResetOnly) {
        & $openocd -f interface/stlink.cfg -f target/stm32g4x.cfg -c "init; reset run; exit"
        if ($LASTEXITCODE -ne 0) { throw "Reset failed (exit $LASTEXITCODE)" }
        Write-Host "Reset OK."
        exit 0
    }

    $fw = Resolve-Firmware $Firmware
    $eraseCmd = if ($Erase) { "stm32g4x mass_erase 0; " } else { "" }
    $script = "program `"$fw`" verify reset exit"
    & $openocd -f interface/stlink.cfg -f target/stm32g4x.cfg -c "$eraseCmd$script"
    if ($LASTEXITCODE -ne 0) { throw "Flash failed (exit $LASTEXITCODE)" }
    Write-Host "Flash OK."
    exit 0
}

throw @"
Neither STM32_Programmer_CLI nor openocd found.

Install one of:
  - STM32CubeProgrammer (https://www.st.com/en/development-tools/stm32cubeprog.html)
  - OpenOCD + ST-Link drivers

Optional: set STM32_PROGRAMMER_CLI to the full path of STM32_Programmer_CLI.exe
"@
