#!/usr/bin/env python3
"""A15: shrink board to 80x55 mm and re-place all footprints compactly.

Removes free segments/vias (routing must be redone in KiCad after B/DRC).
"""
from __future__ import annotations

import re
from pathlib import Path

PCB = Path(__file__).resolve().parents[1] / (
    "pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/Harmonic_Damper.kicad_pcb"
)

# Edge.Cuts: 80 x 55 mm.  70 x 48 was too small for courtyard-clean
# placement of the terminal blocks, headers and three electrolytics.
BOARD = (100.0, 50.0, 180.0, 105.0)  # xmin, ymin, xmax, ymax

# Compact placement — ~2.0–2.5 mm 0603 pitch, islands packed.
# Format: ref -> (x, y, rot)
POS: dict[str, tuple[float, float, float]] = {
    # --- Connectors (edges) ---
    "J2": (105.5, 61.0, 270),  # ACT1
    "J3": (174.5, 61.0, 90),  # ACT2
    "J1": (105.5, 95.0, 270),  # 12V
    "J4": (148.0, 102.0, 90),  # SWD along bottom toward +X
    "J5": (165.0, 101.0, 0),  # UART right of J4

    # --- Drivers ---
    "U3": (117.0, 65.0, 90),
    "U4": (163.0, 65.0, 270),
    "C40": (175.0, 77.5, 180),

    # ACT1 control (north of U3) 2.5 mm grid
    "R15": (111.0, 56.0, 0),
    "R11": (114.2, 56.0, 0),
    "C35": (117.4, 56.0, 0),
    "R10": (120.6, 56.0, 0),
    "R14": (113.5, 59.0, 0),
    "R12": (116.7, 59.0, 0),
    "C36": (119.9, 59.0, 0),
    "R13": (123.1, 59.0, 0),
    # ACT1 power ceramics (south of U3)
    "C33": (114.0, 72.5, 90),
    "C34": (117.2, 72.5, 0),
    "C32": (114.0, 75.5, 90),
    "C31": (117.2, 75.5, 90),
    "C30": (107.0, 78.0, 0),

    # ACT2 control (south of U4) 2.5 mm
    "R16": (158.0, 72.5, 0),
    "R17": (161.2, 72.5, 0),
    "C45": (164.4, 72.5, 0),
    "R21": (167.6, 72.5, 0),
    "R19": (158.0, 75.5, 0),
    "R18": (161.2, 75.5, 0),
    "C46": (164.4, 75.5, 0),
    "R20": (167.6, 75.5, 0),
    # ACT2 power ceramics (north of U4)
    "C43": (160.0, 59.5, 90),
    "C44": (163.2, 59.0, 0),
    "C41": (160.0, 55.5, 90),
    "C42": (163.2, 56.0, 90),

    # --- Buck ---
    "U5": (124.0, 83.0, 0),
    "L1": (132.0, 83.0, 0),
    "C4": (119.0, 83.0, 90),
    "C5": (126.0, 76.5, 0),
    "C6": (138.0, 81.5, 90),
    "C7": (141.5, 81.5, 90),
    "C8": (145.0, 81.5, 90),

    # --- MCU ---
    "U1": (140.0, 67.0, 0),
    "C12": (131.5, 62.0, 90),
    "C9": (135.0, 60.5, 90),
    "C10": (144.5, 60.5, 0),
    "C11": (147.7, 60.5, 0),
    "FB1": (135.0, 75.0, 0),
    "C13": (138.2, 75.0, 0),
    "C14": (141.4, 75.0, 0),
    "R1": (148.0, 67.0, 90),
    "C15": (148.0, 70.2, 0),
    "R2": (148.0, 73.4, 90),

    # --- Power input path ---
    "D2": (115.0, 95.0, 180),
    "F1": (122.0, 95.0, 0),
    "D1": (128.0, 95.0, 90),
    "C1": (139.0, 95.0, 0),
    "C2": (120.5, 88.0, 0),
    "C3": (124.0, 88.0, 0),

    # --- IMU / SPI ---
    "U2": (172.0, 92.0, 0),
    "R3": (153.0, 86.0, 0),
    "R4": (153.0, 89.2, 0),
    "R5": (153.0, 92.4, 0),
    "FB2": (160.0, 85.0, 0),
    "C16": (163.2, 85.0, 0),
    "C17": (166.4, 85.0, 0),
    "C18": (169.6, 85.0, 0),
    "R6": (176.0, 87.0, 0),

    # --- Test points ---
    "TP1": (113.0, 102.0, 0),
    "TP2": (147.0, 83.0, 0),
    "TP3": (123.0, 71.0, 0),
    "TP4": (154.0, 66.0, 0),
}

AT_RE = re.compile(r"\(at\s+([-\d.]+)\s+([-\d.]+)(?:\s+([-\d.]+))?\)")
REF_RE = re.compile(r'\(property\s+"Reference"\s+"([^"]+)"')


def fmt(n: float) -> str:
    s = f"{n:.3f}".rstrip("0").rstrip(".")
    return s if s else "0"


def find_blocks(text: str, header: str) -> list[tuple[int, int]]:
    """Top-level S-expr blocks starting with header (e.g. '\\t(footprint ')."""
    spans = []
    i = 0
    while True:
        start = text.find(header, i)
        if start < 0:
            break
        depth = 0
        j = start
        while j < len(text):
            ch = text[j]
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
                if depth == 0:
                    spans.append((start, j + 1))
                    i = j + 1
                    break
            j += 1
        else:
            break
    return spans


def replace_fp_at(block: str, x: float, y: float, rot: float) -> str:
    found = False

    def repl(m: re.Match[str]) -> str:
        nonlocal found
        if found:
            return m.group(0)
        found = True
        if abs(rot) < 1e-9:
            return f"(at {fmt(x)} {fmt(y)})"
        return f"(at {fmt(x)} {fmt(y)} {fmt(rot)})"

    return AT_RE.sub(repl, block, count=1)


def main() -> None:
    xmin, ymin, xmax, ymax = BOARD
    text = PCB.read_text(encoding="utf-8")
    raw = PCB.read_bytes()
    nl = "\r\n" if b"\r\n" in raw else "\n"

    # 1) Move footprints
    fp_spans = find_blocks(text, "\t(footprint ")
    missing = set(POS)
    parts: list[tuple[int, int, str]] = []
    for start, end in fp_spans:
        block = text[start:end]
        ref_m = REF_RE.search(block)
        ref = ref_m.group(1) if ref_m else None
        if ref and ref in POS:
            x, y, rot = POS[ref]
            block = replace_fp_at(block, x, y, rot)
            missing.discard(ref)
            print(f"{ref} -> ({x}, {y}, {rot})")
        parts.append((start, end, block))
    if missing:
        raise SystemExit(f"Missing refs in PCB: {sorted(missing)}")

    for start, end, block in sorted(parts, key=lambda t: t[0], reverse=True):
        text = text[:start] + block + text[end:]

    # 2) Delete free segments and vias (keep footprint-internal pads)
    for header in ("\t(segment", "\t(via"):
        spans = find_blocks(text, header)
        for start, end in sorted(spans, key=lambda t: t[0], reverse=True):
            # eat trailing newline
            cut_end = end
            if cut_end < len(text) and text[cut_end] in "\r\n":
                cut_end += 1
                if (
                    cut_end < len(text)
                    and text[cut_end - 1] == "\r"
                    and text[cut_end] == "\n"
                ):
                    cut_end += 1
            text = text[:start] + text[cut_end:]
        print(f"Removed {len(spans)} {header.strip()} blocks")

    # 3) Edge.Cuts + GND zone outlines
    text = re.sub(
        r"\(gr_rect\s*\n\s*\(start\s+[-\d.]+\s+[-\d.]+\)\s*\n\s*\(end\s+[-\d.]+\s+[-\d.]+\)",
        f"(gr_rect\n\t\t(start {fmt(xmin)} {fmt(ymin)})\n\t\t(end {fmt(xmax)} {fmt(ymax)})",
        text,
        count=1,
    )
    zone_poly = (
        f"(polygon (pts "
        f"(xy {fmt(xmin + 0.5)} {fmt(ymin + 0.5)}) "
        f"(xy {fmt(xmax - 0.5)} {fmt(ymin + 0.5)}) "
        f"(xy {fmt(xmax - 0.5)} {fmt(ymax - 0.5)}) "
        f"(xy {fmt(xmin + 0.5)} {fmt(ymax - 0.5)})))"
    )
    text, nzone = re.subn(
        r"\(polygon \(pts \(xy [-\d.]+ [-\d.]+\) \(xy [-\d.]+ [-\d.]+\) "
        r"\(xy [-\d.]+ [-\d.]+\) \(xy [-\d.]+ [-\d.]+\)\)\)",
        zone_poly,
        text,
    )
    print(f"Updated zone polygons: {nzone}")
    print(f"Board {xmax - xmin:.0f} x {ymax - ymin:.0f} mm  Edge.Cuts ({xmin},{ymin})-({xmax},{ymax})")

    # Sanity: all POS inside board with 1.2 mm margin (connectors may sit near edge)
    margin = 1.0
    for ref, (x, y, _) in POS.items():
        if not (xmin + margin <= x <= xmax - margin and ymin + margin <= y <= ymax - margin):
            # connectors intentionally near edge
            if ref.startswith("J"):
                continue
            print(f"WARN near-edge: {ref} at {x},{y}")

    PCB.write_text(text.replace("\r\n", "\n").replace("\n", nl), encoding="utf-8", newline="")
    print(f"Wrote {PCB}")


if __name__ == "__main__":
    main()
