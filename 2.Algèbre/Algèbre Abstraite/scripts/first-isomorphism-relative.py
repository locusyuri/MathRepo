"""Relative form of the First Isomorphism Theorem.

A surjective homomorphism f : G -> G' with Ker f <= N normal in G
induces an isomorphism G/N -> G'/f(N).

Run with: uv run "2.Algèbre/Algèbre Abstraite/scripts/first-isomorphism-relative.py"
"""

from __future__ import annotations

from dataclasses import replace
from pathlib import Path
import sys

import matplotlib.pyplot as plt

sys.path.insert(0, str(Path(__file__).resolve().parent))
from _viz import Presets

SANS_RC = {
    "font.family": "sans-serif",
    "font.sans-serif": ["DejaVu Sans", "Helvetica", "Arial", "sans-serif"],
    "mathtext.fontset": "dejavusans",
}
SPEC = replace(Presets.SVG_MATH, figsize=(8.6, 5.8),
               transparent=False, rc_overrides=SANS_RC)
OUT_DIR = Path(__file__).resolve().parent.parent / "img"

INK = "#1C1C1C"
BLU = "#2C5F7C"
GRY = "#5A5A5A"


def build_figure():
    fig = SPEC.figure()
    ax = fig.add_subplot(111)

    # -- node labels ----------------------------------------------------- #
    labels = [
        (2.2, 4.4, r"$G$", INK, 16),
        (8.8, 4.4, r"$G'=f(G)$", INK, 16),
        (2.2, 1.4, r"$N$", INK, 16),
        (8.8, 1.4, r"$f(N)$", INK, 16),
        (-1.4, 2.9, r"$G/N$", INK, 16),
        (12.4, 2.9, r"$G'/f(N)$", INK, 16),
    ]
    for cx, cy, label, color, size in labels:
        ax.text(cx, cy, label, fontsize=size, ha="center", va="center",
                color=color, zorder=4,
                bbox=dict(facecolor="white", edgecolor="none", pad=0.12))

    # -- top and bottom arrows f ---------------------------------------- #
    for y in (4.4, 1.4):
        ax.annotate(
            "", xy=(7.35, y), xytext=(2.85, y),
            arrowprops=dict(arrowstyle="-|>", color=BLU, lw=1.1,
                            mutation_scale=15),
            zorder=2)
        ax.text(5.1, y + 0.25, r"$f$", fontsize=14, ha="center",
                va="bottom", color=BLU, style="italic")

    # -- double vertical lines: N normal in G, f(N) normal in G' -------- #
    for x in (2.2, 8.8):
        for dx in (-0.07, 0.07):
            ax.plot([x + dx, x + dx], [1.78, 4.02],
                    color=INK, lw=1.0, zorder=2)

    # -- V-shaped connections to the quotient vertices ------------------ #
    left_vertex = (-1.4, 2.9)
    right_vertex = (12.4, 2.9)
    for start in ((1.72, 4.18), (1.72, 1.62)):
        ax.plot([start[0], left_vertex[0] + 0.55],
                [start[1], left_vertex[1] + (0.12 if start[1] > 2.9 else -0.12)],
                color=GRY, lw=0.9, zorder=1)
    for start in ((9.48, 4.18), (9.48, 1.62)):
        ax.plot([start[0], right_vertex[0] - 0.62],
                [start[1], right_vertex[1] + (0.12 if start[1] > 2.9 else -0.12)],
                color=GRY, lw=0.9, zorder=1)

    # -- conclusion under the diagram ----------------------------------- #
    ax.text(5.1, 0.55,
            r"$G/N\;\cong\;G'/f(N)$",
            fontsize=12, ha="center", va="center", color=GRY)

    # -- canvas ---------------------------------------------------------- #
    ax.set_xlim(-2.4, 13.3)
    ax.set_ylim(0.1, 5.0)
    ax.set_aspect("equal")
    ax.axis("off")

    return fig


def main():
    fig = build_figure()
    path = SPEC.save(fig, OUT_DIR / "first-isomorphism-relative")
    preview = Path(__file__).resolve().parent.parent.parent.parent / "temp" / "first-isomorphism-relative-preview.png"
    preview.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(preview, format="png", bbox_inches="tight",
                facecolor="white", dpi=150)
    plt.close(fig)
    print(f"Saved: {path}")


if __name__ == "__main__":
    main()
