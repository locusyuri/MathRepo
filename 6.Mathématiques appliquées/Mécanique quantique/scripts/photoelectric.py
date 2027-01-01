"""Photoelectric effect: (a) photocurrent against voltage, (b) stopping voltage against frequency.
Generates img/photoelectric.svg (SVG only).  Run from the repository root:
  uv run "6.Mathématiques appliquées/Mécanique quantique/scripts/photoelectric.py"
"""
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

BLUE, LIGHTBLUE, RED, GREEN, GRAY = "#3b6fb6", "#7ea6d9", "#c74440", "#2f9e44", "#6b7280"
AXIS = "#374151"
OUT = Path(__file__).resolve().parent.parent / "img" / "photoelectric.svg"

H_OVER_E = 4.135667696e-15  # V s
NU = np.linspace(3.5e14, 1.3e15, 500)

# (金属, 逸出功 eV, 颜色)
METALS = [("Cs", 1.9, BLUE), ("Na", 2.3, GREEN), ("Ca", 2.9, RED)]


def photocurrent(voltage, u_c, i_sat, width):
    """Smooth S-shaped turn-on from u_c to u_c + width, then a flat saturation plateau."""
    x = np.clip((voltage - u_c) / width, 0.0, 1.0)
    return i_sat * x * x * (3.0 - 2.0 * x)


def zero_axes(ax):
    """Solid lines only on the zero axes; the frame itself is hidden."""
    for side in ("top", "right", "left", "bottom"):
        ax.spines[side].set_visible(False)
    xmin, xmax = ax.get_xlim()
    ymin, ymax = ax.get_ylim()
    if xmin <= 0.0 <= xmax:
        ax.axvline(0.0, color=AXIS, lw=1.1, zorder=1)
    if ymin <= 0.0 <= ymax:
        ax.axhline(0.0, color=AXIS, lw=1.1, zorder=1)


def main() -> None:
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.2, 4.6))

    # ---- (a) 伏安特性：蓝光、黄光（强）、黄光（弱） ----
    u = np.linspace(-2.0, 1.70, 900)
    uc_blue, isat_blue, w_blue = -1.65, 0.62, 1.80
    uc_yellow, w_yellow = -0.95, 1.30
    curves_a = (
        (uc_yellow, 1.00, w_yellow, "#e0a000", "yellow (strong)"),
        (uc_blue, isat_blue, w_blue, BLUE, "blue"),
        (uc_yellow, 0.38, w_yellow, "#e8b84a", "yellow (weak)"),
    )
    for uc, isat, width, color, label in curves_a:
        ax1.plot(u, photocurrent(u, uc, isat, width), color=color, lw=2.1, zorder=2)
        y_end = photocurrent(1.70, uc, isat, width)
        ax1.text(1.84, y_end, label, ha="left", va="center", fontsize=10.5, color=color)

    ax1.set_xlim(-2.05, 3.15)
    ax1.set_ylim(0.0, 1.18)
    zero_axes(ax1)
    ax1.set_xticks([])
    ax1.set_yticks([])
    ax1.annotate("", xy=(3.10, 0.0), xytext=(-1.98, 0.0),
                 arrowprops=dict(arrowstyle="-|>", color=AXIS, lw=1.1, shrinkA=0, shrinkB=0),
                 zorder=1)
    ax1.annotate("", xy=(0.0, 1.14), xytext=(0.0, 0.02),
                 arrowprops=dict(arrowstyle="-|>", color=AXIS, lw=1.1, shrinkA=0, shrinkB=0),
                 zorder=1)
    ax1.text(2.96, -0.055, r"$U$", fontsize=12, color=AXIS, ha="left", va="top")
    ax1.text(-0.07, 1.12, r"$I$", fontsize=12, color=AXIS, ha="right", va="center")
    ax1.text(-0.06, -0.05, r"$O$", fontsize=11, color=AXIS, ha="right", va="top")
    ax1.text(uc_blue, -0.06, r"$U_{c1}$", fontsize=11, color=AXIS, ha="center", va="top")
    ax1.text(uc_yellow, -0.06, r"$U_{c2}$", fontsize=11, color=AXIS, ha="center", va="top")
    ax1.set_title("(a) current against voltage", fontsize=12)

    # ---- (b) 截止电压与频率 ----
    for name, work, color in METALS:
        u0 = H_OVER_E * NU - work
        mask = u0 >= 0.0
        ax2.plot(NU[mask] / 1e14, u0[mask], color=color, lw=2.0, label=name)
        ax2.plot([work / H_OVER_E / 1e14], [0.0], marker="o", ms=5, color=color)

    ax2.set_xlim(3.5, 13.0)
    ax2.set_ylim(0.0, 3.4)
    zero_axes(ax2)
    ax2.set_xlabel(r"frequency $\nu$ ($10^{14}$ Hz)", fontsize=11.5)
    ax2.set_ylabel(r"stopping voltage $U_0$ (V)", fontsize=11.5)
    ax2.legend(title="metal", loc="upper left", fontsize=9.5, frameon=False)
    ax2.grid(alpha=0.22)
    ax2.tick_params(labelsize=10)
    ax2.set_title("(b) stopping voltage against frequency", fontsize=12)
    ax2.annotate(r"slope $= h/e$", xy=(10.6, H_OVER_E * 10.6e14 - 2.3),
                 xytext=(8.4, 2.55), fontsize=10, color="#4b5563",
                 arrowprops=dict(arrowstyle="-", color="#9ca3af", lw=1.0))
    ax2.text(3.7, 0.60, r"thresholds $\nu_0 = W/h$", fontsize=9.5, color=GRAY)

    fig.tight_layout()
    OUT.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT, format="svg", bbox_inches="tight", transparent=True)


if __name__ == "__main__":
    main()
