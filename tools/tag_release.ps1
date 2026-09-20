<#
.SYNOPSIS
  Create annotated git tags hw-a11 and fw-0.1.0 on the current HEAD.
#>
$ErrorActionPreference = "Stop"
Set-Location (Split-Path -Parent $PSScriptRoot)

$status = git status --porcelain
if ($status) {
    Write-Host "Working tree has uncommitted changes. Commit first, then re-run."
    Write-Host $status
    exit 1
}

if (-not (git rev-parse --verify hw-a11 2>$null)) {
    git tag -a hw-a11 -m "Hardware revision A11: IPROPI 1.37k, D2 reverse Schottky, R6 CS pull-up, signal routing"
    Write-Host "Created tag hw-a11"
} else {
    Write-Host "Tag hw-a11 already exists"
}

if (-not (git rev-parse --verify fw-0.1.0 2>$null)) {
    git tag -a fw-0.1.0 -m "Firmware 0.1.0: STM32 App scaffold, IMU-only estimator/canceller, UART CLI"
    Write-Host "Created tag fw-0.1.0"
} else {
    Write-Host "Tag fw-0.1.0 already exists"
}

git tag -l "hw-*" "fw-*"
