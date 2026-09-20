# Spindle test protocol (phase 5)

## Safety

- E-stop on 12 V supply.
- First runs: no tool in cutter or very light pass only.
- `disable` CLI mapped and tested before spindle start.

## Mount

1. Install bracket per [mechanics-v1.md](mechanics-v1.md).
2. Verify ACT1→X, ACT2→Y.
3. Cable strain relief clear of chip stream.

## Tests

### A — Idle sweep

| Step | Action | Record |
|------|--------|--------|
| 1 | Damper disable; idle at RPM set | Spectrum / `f0`,`A` |
| 2 | `enable` low gain | `A`, currents, temps |
| 3 | Tune per [tuning.md](tuning.md) | Best gain, dB reduction |
| 4 | Repeat 3 RPM points | Table |

### B — Light cut

Same as idle; watch for unlock / oscillation. Abort if chatter increases.

### C — Thermal / fault

1. 10–20 min enabled idle.
2. Force nFAULT (short test only if safe) or overcurrent bench — confirm sleep.
3. Watchdog: optional power brown-out — drivers must not stick on.

## Pass criteria

- [ ] ≥ 6 dB reduction at tracked harmonic on ≥ 2 RPM points
- [ ] No sustained amplitude growth after enable
- [ ] Fault path verified
- [ ] Coils/DRV within safe temperature for your parts

## Follow-ups

Log firmware issues; bump `fw-0.1.x`. PCB B only if EMI/mount holes block success.
