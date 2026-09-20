# Spindle spectrum capture checklist

Use once to validate the 50–500 Hz search band in [requirements-v1.md](requirements-v1.md).

## Setup

1. Secure accelerometer / board IMU to spindle **housing** (same location as final mount).
2. Log ≥ 5 s at each RPM of interest (idle + typical cutting speeds).
3. Prefer ODR ≥ 1 kHz.

## Procedure

1. Damper **disabled** (or board unpowered actuators).
2. For each RPM: record accel X/Y (radial).
3. FFT / spectrogram; list top 3 peaks in Hz and approximate amplitude.
4. Mark which peak is the intended cancellation target (usually 1× spindle or tool tooth pass).

## Record

| RPM | Peak1 Hz | Peak2 Hz | Peak3 Hz | Notes |
|-----|----------|----------|----------|-------|
|     |          |          |          |       |

If dominant energy is outside 50–500 Hz, change firmware `band` defaults and update requirements.

## Pass

- [ ] Table filled for at least 3 RPM points
- [ ] Target harmonic identified
- [ ] Band defaults confirmed or updated
