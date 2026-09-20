"""Host check for estimator peak finding (no C toolchain required)."""
import math

FS = 2000.0
F0 = 120.0
N = 256
FMIN, FMAX = 50.0, 500.0


def goertzel_mag(x, freq, fs):
    w = 2 * math.pi * freq / fs
    coeff = 2 * math.cos(w)
    s0 = s1 = s2 = 0.0
    for v in x:
        s0 = v + coeff * s1 - s2
        s2, s1 = s1, s0
    real = s1 - s2 * math.cos(w)
    imag = s2 * math.sin(w)
    return math.hypot(real, imag) / len(x)


def main():
    # Match firmware: spectrum on X axis only
    x = [0.4 * math.sin(2 * math.pi * F0 * (n / FS)) for n in range(N)]

    best_f, best_m = FMIN, 0.0
    f = FMIN
    while f <= FMAX:
        m = goertzel_mag(x, f, FS)
        if m > best_m:
            best_m, best_f = m, f
        f += 2.0

    refine_f, refine_m = best_f, best_m
    f = best_f - 2.0
    while f <= best_f + 2.0:
        if FMIN <= f <= FMAX:
            m = goertzel_mag(x, f, FS)
            if m > refine_m:
                refine_m, refine_f = m, f
        f += 0.25

    print(f"peak={refine_f:.2f} Hz mag={refine_m:.4f}")
    assert abs(refine_f - F0) < 5.0, refine_f
    print("OK estimator peak test")


if __name__ == "__main__":
    main()
