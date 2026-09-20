# Mechanics v1 — spindle mount and actuators

Prototype mechanical specification for VibrationDamper.

## Goals

- Rigid mount of PCB + IMU to spindle housing.
- Two voice-coil (or equivalent linear) actuators applying radial force in **X** and **Y**.
- Reaction forces stay in the bracket/housing; do not load spindle bearings axially/radially through the shaft.

## Coordinate frame

```
        Y (ACT2)
        ^
        |
        +---> X (ACT1)
       /
      Z (spindle axis, out of radial plane)
```

Align firmware channel 1 → ACT1/J2 → mechanical X, channel 2 → ACT2/J3 → Y. Document any swap on the bracket drawing.

## Bracket v0 requirements

| Item | Spec |
|------|------|
| Interface | Clamp / split collar or bolt pattern matching your spindle OD |
| PCB pocket | 100 × 65 mm board, standoffs M3, keep IMU clear of flex |
| Actuator seats | Two orthogonal mounts, adjustable ±2 mm for coil air-gap |
| Cable path | Strain relief for 12 V and actuator leads away from cutter swirl |
| Material | Al plate or PETG/ABS print for v0; metal for sustained force |
| Clearance | Toolchanger, dust shoe, spindle fan — check before final cut |

## Actuator selection (12 V, ≤ ~4 A continuous)

Prefer a matched pair:

| Criterion | Guidance |
|-----------|----------|
| Type | Voice-coil / moving-magnet linear actuator |
| Voltage | Rated for 12 V PWM H-bridge |
| Current | Stall / peak ≤ HW ITRIP (~4.8 A); continuous with margin |
| Stroke | Small (1–5 mm typical); vibration force matters more than travel |
| Force | As high as practical within current; measure on bench |
| Mount | Face that bolts to bracket + reaction path to housing |

Candidates to evaluate (availability varies — verify MPN before order):

- Compact voice-coil modules used in haptics / CNC damper DIY (check force @ 12 V).
- Surplus linear voice-coils from optical / HDD-era assemblies (only if force adequate).
- If voice-coil unavailable for v0: short-stroke solenoid **is not ideal** (unidirectional); prefer true bidirectional coil.

**Decision for repo default:** treat actuators as **external COTS voice-coils**, 12 V, bidirectional, sized under 4 A continuous. Record exact PN in the table below when purchased.

| Axis | Vendor / PN | Force @ 12 V | Coil R | Notes |
|------|-------------|--------------|--------|-------|
| X (ACT1) | _TBD_ | | | J2 |
| Y (ACT2) | _TBD_ | | | J3 |

## Cabling

- Actuator leads: ≥ **1.5 mm²** for multi-amp peaks; twisted pair; shorten runs.
- 12 V supply: fused at PSU; same gauge as board fuse intent (≤ 10 A system fuse F1).
- Keep PWM motor wires away from IMU/SPI side of the board.

## Assembly order

1. Fit collar to spindle; torque to manufacturer limits.
2. Install actuators; set air-gap; lock.
3. Mount PCB on standoffs; connect J1/J2/J3/J4/J5.
4. Verify axis directions with CLI `enable` + low gain before cutting.

## Safety

- E-stop on 12 V recommended during first spindle tests.
- Start with gain near zero; ramp only after confirming no mechanical clash.
