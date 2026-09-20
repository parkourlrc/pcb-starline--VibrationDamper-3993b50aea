#!/usr/bin/env python3
"""A14 hand-solder passive re-spacing: move SMD passives, translate local copper."""
from __future__ import annotations

import math
import re
from pathlib import Path

PCB = Path(__file__).resolve().parents[1] / (
    "pcb/kicad/Harmonic_Damper_KiCad_A10_Routed/Harmonic_Damper.kicad_pcb"
)

# New absolute placements: ref -> (x, y, rot_or_None_to_keep)
# Keep ICs/connectors/bulk/power diodes/fuse/TPs fixed per plan.
NEW_POS: dict[str, tuple[float, float, float | None]] = {
    # Input HF — clear of D1/F1/D2/C1 bodies
    "C2": (118.0, 97.5, 0),
    "C3": (121.5, 97.5, 0),
    # Buck around U5(117,89) / L1(127,89)
    "C4": (111.5, 89.0, 90),
    "C5": (120.0, 85.5, 0),
    "C6": (132.0, 85.0, 90),
    "C7": (135.5, 85.0, 90),
    "C8": (139.0, 85.0, 90),
    # MCU around U1(153,95)
    "C12": (145.5, 90.0, 90),
    "C9": (149.0, 88.5, 90),
    "C10": (157.0, 88.5, 0),
    "C11": (160.5, 88.5, 0),
    "R1": (160.5, 98.0, 90),
    "C15": (160.5, 101.5, 0),
    "R2": (160.5, 105.0, 90),
    "FB1": (151.0, 103.5, 0),
    "C13": (154.0, 103.5, 0),
    "C14": (157.5, 103.5, 0),
    # ACT1 — U3(116.5,67) rot90; control already ~3mm, straighten + space power edge
    "R15": (111.5, 56.5, 0),
    "R11": (114.5, 56.5, 0),
    "C35": (117.5, 56.5, 0),
    "R10": (120.5, 56.5, 0),
    "R14": (111.5, 59.5, 0),
    "R12": (114.5, 59.5, 0),
    "C36": (117.5, 59.5, 0),
    "R13": (120.5, 59.5, 0),
    "C33": (113.5, 73.0, 90),
    "C34": (116.5, 73.0, 0),
    "C32": (113.5, 76.0, 90),
    "C31": (116.5, 76.0, 90),
    # ACT2 — mirror of ACT1 around U4(182.5,67) rot270
    "R16": (179.5, 77.5, 0),
    "R17": (182.5, 77.5, 0),
    "C45": (185.5, 77.5, 0),
    "R21": (188.5, 77.5, 0),
    "R19": (179.5, 74.5, 0),
    "R18": (182.5, 74.5, 0),
    "C46": (185.5, 74.5, 0),
    "R20": (188.5, 74.5, 0),
    "C43": (183.5, 61.0, 90),
    "C44": (186.5, 61.0, 0),
    "C41": (183.5, 58.0, 90),
    "C42": (186.5, 58.0, 90),
    # IMU / SPI near U2(191,106)
    "R3": (176.0, 100.0, 0),
    "R4": (176.0, 103.0, 0),
    "R5": (176.0, 106.0, 0),
    "FB2": (182.0, 100.0, 0),
    "C16": (185.5, 100.0, 0),
    "C17": (188.5, 100.0, 0),
    "C18": (191.5, 100.0, 0),
    "R6": (188.5, 109.5, 0),
}

AT_RE = re.compile(
    r"\(at\s+([-\d.]+)\s+([-\d.]+)(?:\s+([-\d.]+))?\)"
)
REF_RE = re.compile(r'\(property\s+"Reference"\s+"([^"]+)"')
PAD_AT_RE = re.compile(
    r'\(pad\s+"[^"]*"\s+\w+\s+\w+\s+\(at\s+([-\d.]+)\s+([-\d.]+)(?:\s+([-\d.]+))?\)'
)
SEG_RE = re.compile(
    r"(\(segment\s*\n\s*\(start\s+)([-\d.]+)\s+([-\d.]+)(\)\s*\n\s*\(end\s+)([-\d.]+)\s+([-\d.]+)(\))"
)
ARC_RE = re.compile(
    r"(\(arc\s*\n\s*\(start\s+)([-\d.]+)\s+([-\d.]+)(\)\s*\n\s*\(mid\s+)([-\d.]+)\s+([-\d.]+)(\)\s*\n\s*\(end\s+)([-\d.]+)\s+([-\d.]+)(\))"
)
VIA_RE = re.compile(
    r"(\(via\s+(?:\([^)]*\)\s*)*?\(at\s+)([-\d.]+)\s+([-\d.]+)(\))"
)


def fmt(n: float) -> str:
    s = f"{n:.3f}".rstrip("0").rstrip(".")
    return s if s else "0"


def rot_xy(x: float, y: float, deg: float) -> tuple[float, float]:
    r = math.radians(deg)
    c, s = math.cos(r), math.sin(r)
    return x * c - y * s, x * s + y * c


def find_footprint_blocks(text: str) -> list[tuple[int, int, str]]:
    """Return list of (start, end, block) for top-level footprints."""
    blocks = []
    i = 0
    while True:
        start = text.find("\t(footprint ", i)
        if start < 0:
            break
        # depth scan
        depth = 0
        j = start
        while j < len(text):
            if text[j] == "(":
                depth += 1
            elif text[j] == ")":
                depth -= 1
                if depth == 0:
                    end = j + 1
                    blocks.append((start, end, text[start:end]))
                    i = end
                    break
            j += 1
        else:
            break
    return blocks


def parse_fp_meta(block: str) -> tuple[str | None, float, float, float, list[tuple[float, float]]]:
    ref_m = REF_RE.search(block)
    ref = ref_m.group(1) if ref_m else None
    # first (at ...) after footprint header line
    at_m = AT_RE.search(block)
    if not at_m:
        return ref, 0, 0, 0, []
    fx, fy = float(at_m.group(1)), float(at_m.group(2))
    fr = float(at_m.group(3)) if at_m.group(3) else 0.0
    pads = []
    for pm in PAD_AT_RE.finditer(block):
        px, py = float(pm.group(1)), float(pm.group(2))
        pr = float(pm.group(3)) if pm.group(3) else 0.0
        # pad at is relative; footprint rotation applies
        rx, ry = rot_xy(px, py, fr)
        pads.append((fx + rx, fy + ry))
    return ref, fx, fy, fr, pads


def replace_fp_at(block: str, x: float, y: float, rot: float | None) -> str:
    def repl(m: re.Match[str]) -> str:
        # only first occurrence
        return m.group(0)

    # replace only the first (at ...) in the block
    found = False

    def repl_first(m: re.Match[str]) -> str:
        nonlocal found
        if found:
            return m.group(0)
        found = True
        old_rot = m.group(3)
        use_rot = rot if rot is not None else (float(old_rot) if old_rot else None)
        if use_rot is None or abs(use_rot) < 1e-9:
            return f"(at {fmt(x)} {fmt(y)})"
        # normalize 0
        if abs(use_rot) < 1e-9:
            return f"(at {fmt(x)} {fmt(y)})"
        return f"(at {fmt(x)} {fmt(y)} {fmt(use_rot)})"

    return AT_RE.sub(repl_first, block, count=1)


def main() -> None:
    text = PCB.read_text(encoding="utf-8")
    blocks = find_footprint_blocks(text)
    moves: dict[str, dict] = {}
    new_blocks: list[tuple[int, int, str]] = []

    for start, end, block in blocks:
        ref, fx, fy, fr, pads = parse_fp_meta(block)
        if ref and ref in NEW_POS:
            nx, ny, nrot = NEW_POS[ref]
            dx, dy = nx - fx, ny - fy
            new_block = replace_fp_at(block, nx, ny, nrot)
            new_rot = nrot if nrot is not None else fr
            # new pad positions
            new_pads = []
            for pm in PAD_AT_RE.finditer(block):
                px, py = float(pm.group(1)), float(pm.group(2))
                rx, ry = rot_xy(px, py, new_rot)
                new_pads.append((nx + rx, ny + ry))
            moves[ref] = {
                "dx": dx,
                "dy": dy,
                "old_pads": pads,
                "new_pads": new_pads,
                "old_at": (fx, fy),
                "new_at": (nx, ny),
            }
            new_blocks.append((start, end, new_block))
            print(f"{ref}: ({fx},{fy},{fr}) -> ({nx},{ny},{new_rot}) d=({dx:.2f},{dy:.2f})")
        else:
            new_blocks.append((start, end, block))

    # Rebuild text with updated footprints (from end to start)
    for start, end, block in sorted(new_blocks, key=lambda t: t[0], reverse=True):
        # only replace if changed
        if text[start:end] != block:
            text = text[:start] + block + text[end:]

    # Pad-precise hits + local halo around old footprint center (for short fanouts).
    pad_hits: list[tuple[float, float, float, float]] = []  # ox,oy,dx,dy
    move_list = list(moves.values())
    for info in move_list:
        for (ox, oy), (nx, ny) in zip(info["old_pads"], info["new_pads"]):
            pad_hits.append((ox, oy, nx - ox, ny - oy))

    def nearest_pad_delta(x: float, y: float, tol: float = 0.35) -> tuple[float, float] | None:
        best = None
        best_d = tol
        for ox, oy, dx, dy in pad_hits:
            d = math.hypot(x - ox, y - oy)
            if d <= best_d:
                best_d = d
                best = (dx, dy)
        return best

    def nearest_fp_delta(x: float, y: float, tol: float = 2.8) -> tuple[float, float] | None:
        best = None
        best_d = tol
        for info in move_list:
            ox, oy = info["old_at"]
            d = math.hypot(x - ox, y - oy)
            if d <= best_d:
                best_d = d
                best = (info["dx"], info["dy"])
        return best

    def translate_endpoint(x: float, y: float) -> tuple[float, float]:
        d = nearest_pad_delta(x, y)
        if d is None:
            d = nearest_fp_delta(x, y)
        if d is None:
            return x, y
        return x + d[0], y + d[1]

    def same_move_delta(x1: float, y1: float, x2: float, y2: float) -> tuple[float, float] | None:
        """If both ends sit in the same moved footprint halo, return that delta."""
        for info in move_list:
            ox, oy = info["old_at"]
            if math.hypot(x1 - ox, y1 - oy) <= 3.2 and math.hypot(x2 - ox, y2 - oy) <= 3.2:
                return info["dx"], info["dy"]
        return None

    def fix_segments(m: re.Match[str]) -> str:
        x1, y1 = float(m.group(2)), float(m.group(3))
        x2, y2 = float(m.group(5)), float(m.group(6))
        both = same_move_delta(x1, y1, x2, y2)
        if both is not None:
            nx1, ny1 = x1 + both[0], y1 + both[1]
            nx2, ny2 = x2 + both[0], y2 + both[1]
        else:
            nx1, ny1 = translate_endpoint(x1, y1)
            nx2, ny2 = translate_endpoint(x2, y2)
        if (nx1, ny1, nx2, ny2) == (x1, y1, x2, y2):
            return m.group(0)
        return (
            f"{m.group(1)}{fmt(nx1)} {fmt(ny1)}{m.group(4)}"
            f"{fmt(nx2)} {fmt(ny2)}{m.group(7)}"
        )

    def fix_arcs(m: re.Match[str]) -> str:
        pts = [
            (float(m.group(2)), float(m.group(3))),
            (float(m.group(5)), float(m.group(6))),
            (float(m.group(8)), float(m.group(9))),
        ]
        npts = [translate_endpoint(x, y) for x, y in pts]
        if npts == pts:
            return m.group(0)
        return (
            f"{m.group(1)}{fmt(npts[0][0])} {fmt(npts[0][1])}{m.group(4)}"
            f"{fmt(npts[1][0])} {fmt(npts[1][1])}{m.group(7)}"
            f"{fmt(npts[2][0])} {fmt(npts[2][1])}{m.group(10)}"
        )

    def fix_vias(m: re.Match[str]) -> str:
        x, y = float(m.group(2)), float(m.group(3))
        # Only vias sitting on/near old pads of moved passives (avoid drifting plane vias).
        d = nearest_pad_delta(x, y, tol=0.55)
        if d is None:
            return m.group(0)
        return f"{m.group(1)}{fmt(x + d[0])} {fmt(y + d[1])}{m.group(4)}"

    text2, nseg = SEG_RE.subn(fix_segments, text)
    text3, narc = ARC_RE.subn(fix_arcs, text2)
    via_pat = re.compile(
        r"(\(via\b[\s\S]*?\(at\s+)([-\d.]+)\s+([-\d.]+)(\))"
    )
    text4, nvia = via_pat.subn(fix_vias, text3)

    # Preserve original newline style if CRLF
    raw = PCB.read_bytes()
    nl = "\r\n" if b"\r\n" in raw else "\n"
    PCB.write_text(text4.replace("\r\n", "\n").replace("\n", nl), encoding="utf-8", newline="")
    print(f"Moved {len(moves)} footprints; segment rewrites={nseg}, arcs={narc}, vias={nvia}")
    print(f"Wrote {PCB}")


if __name__ == "__main__":
    main()
