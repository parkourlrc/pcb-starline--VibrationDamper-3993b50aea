# Tuning guide (IMU-only canceller)

## Prerequisites

- Bring-up complete ([bringup.md](bringup.md)).
- Spectrum capture done ([spectrum-capture.md](spectrum-capture.md)).
- Mechanics axes documented ([mechanics-v1.md](mechanics-v1.md)).

## Steps

1. Set search band around the target peak:
   ```
   band 80 200
   ```
2. With spindle running and damper disabled, confirm `status` shows `lock=1` and `f0` near the peak.
3. Start with low gain:
   ```
   gain 0.05
   enable
   ```
4. Watch amplitude `A` and currents. If `A` rises, `disable` immediately (wrong phase / unstable).
5. Increase gain slowly (0.05 → 0.1 → 0.2…) while `A` falls.
6. Phase auto-adapts every ~0.2 s; give it a few seconds after each gain step.
7. Capture spectrum with damper on vs off; require ≥ 6–10 dB at `f0`.
8. `save` (v1 stores RAM only — note values in lab notebook / update defaults in `app_config.h`).

## Tips

- Narrow `band` improves lock under cutting noise.
- If lock drops often, raise SNR by mounting IMU more rigidly or narrowing band.
- Thermal: after 10–20 min, check DRV and coil temperature by hand/IR.
- Never exceed mechanical clash limits — keep emergency 12 V cut ready.
