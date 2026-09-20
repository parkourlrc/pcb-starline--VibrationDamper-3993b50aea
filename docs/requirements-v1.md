# VibrationDamper v1 — Requirements (prototype)

Status: **working prototype on own CNC**, not a commercial product.

## Goal

Mount the controller on the spindle housing and attenuate the **dominant vibration harmonic** using two linear actuators, with frequency/phase estimated **only from the on-board ICM-42688-P** (no CNC RPM/encoder sync in v1).

## Success criteria

| Metric | Target |
|--------|--------|
| Peak reduction at tracked harmonic | ≥ **6–10 dB** on IMU magnitude vs damper disabled |
| Operating modes | Spindle idle and light cutting |
| Safe failure | nFAULT / software overcurrent / watchdog → drivers sleep, actuators off |
| Operator interface | UART CLI on **J5** |

## Operating band

| Parameter | Value | Notes |
|-----------|-------|-------|
| Harmonic search band | **50–500 Hz** | Confirm with a one-shot spindle spectrum capture |
| IMU ODR | ≥ **1 kHz** (target **2 kHz**) | Headroom for 500 Hz + PLL |
| Tracked harmonics | **1** dominant peak | Second harmonic deferred |
| Actuator current trip (HW) | ≈ **4.8 A** | R12/R18 = 1.37 kΩ, VREF ≈ 3.0 V, AIPROPI = 450 µA/A |

## Axes and mounting

- Channel 1 / Channel 2 = **X / Y** (radial plane perpendicular to spindle axis).
- Force path through **spindle housing / bracket**, never through the rotating shaft or bearings as a push-rod.
- IMU must be rigidly coupled to the measured mass (board or bracket), not on a floppy cable.

## Electrical envelope

- Supply: **12 V** on J1 (fuse + TVS + series Schottky D2 on A11).
- MCU: STM32G431CBT6; debug SWD **J4**; UART **J5**.
- Drivers: 2× DRV8874 in PH/EN mode (PMODE = GND).

## UART CLI (v1)

```
status | enable | disable | gain <x> | band <fmin> <fmax> | save
```

Telemetry (10–50 Hz): `f0`, amplitude `A`, currents, fault flags.

## Out of scope for v1

- CE/EMC certification, retail packaging, web UI.
- Spindle RPM / encoder / CNC digital sync (may be phase-2).
- Full-band ANC (only narrowband canceller).

## Spectrum capture (do once before tuning band)

1. Mount temporary accelerometer or use board IMU in log-only mode.
2. Run spindle through typical RPM set.
3. Note dominant peaks; if they sit outside 50–500 Hz, update `band` defaults in firmware and this doc.
