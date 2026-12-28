"""Single-slit diffraction as a realisation of the uncertainty relation.
Generates img/single-slit-uncertainty.svg (SVG only).  Run from the repository root:
  uv run "6.Mathématiques appliquées/Mécanique quantique/scripts/single-slit-uncertainty.py"

Both panels use lambda = 1 and the same spatial scale (equal aspect) so that
the slit width a is directly comparable with the wavelength.  First minimum:
sin(theta_1) = lambda / a, transverse momentum spread Delta p_x ~ p lambda / a.
"""
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.patches import Arc, Polygon, Rectangle

BLUE, RED, GREEN, GRAY = "#3b6fb6", "#c74440", "#2f9e44", "#6b7280"
OUT = Path(__file__).resolve().parent.parent / "img" / "single-slit-uncertainty.svg"

LAMBDA = 1.0
H = 3.0          # half-height of the barrier (in units of lambda)
X_END = 3.05     # right end of the drawn diffracted wedge
X_LEFT = -2.65
X_RIGHT = 3.55
Y_BOTTOM = -3.65
Y_TOP = 3.35

# (panel label, aperture width a, title)
PANELS = (
    ("(a)", 4.0 * LAMBDA, r"(a) wide slit, $a = 4\lambda$"),
    ("(b)", 1.5 * LAMBDA, r"(b) narrow slit, $a = 1.5\lambda$"),
)


def half_angle(a: float) -> float:
    """First diffraction minimum theta_1 (radians) from sin(theta_1) = lambda / a."""
    return float(np.arcsin(LAMBDA / a))


def draw_panel(ax, a: float, title: str) -> None:
    theta = half_angle(a)

    # diffracted wedge: momentum spread in the transverse direction
    y_end = X_END * np.tan(theta)
    wedge = Polygon([(0.0, 0.0), (X_END, y_end), (X_END, -y_end)],
                    closed=True, facecolor=RED, alpha=0.10, edgecolor="none", zorder=0)
    ax.add_patch(wedge)
    for sgn in (-1.0, 1.0):
        ax.plot([0.0, X_END], [0.0, sgn * y_end], color=RED, lw=1.3, ls="--", alpha=0.85, zorder=2)

    # diffracted wavefronts: arcs centred on the slit
    phi = np.linspace(-theta, theta, 240)
    for radius in (1.25, 1.90, 2.55):
        ax.plot(radius * np.cos(phi), radius * np.sin(phi),
                color=BLUE, lw=1.15, alpha=0.55, zorder=1)

    # barrier with the aperture
    ax.add_patch(Rectangle((0.0, a / 2.0), 0.28, H - a / 2.0,
                           facecolor="#d1d5db", edgecolor=GRAY, lw=1.0, zorder=3))
    ax.add_patch(Rectangle((0.0, -H), 0.28, H - a / 2.0,
                           facecolor="#d1d5db", edgecolor=GRAY, lw=1.0, zorder=3))

    # incident plane wave: wavefronts one wavelength apart
    for x in (-2.25, -1.25):
        ax.plot([x, x], [-H, H], color=BLUE, lw=1.2, alpha=0.6, zorder=1)
    ax.annotate("", xy=(-1.25, 2.72), xytext=(-2.25, 2.72),
                arrowprops=dict(arrowstyle="<->", color=BLUE, lw=1.1, shrinkA=0, shrinkB=0))
    ax.text(-1.75, 2.80, r"$\lambda$", ha="center", va="bottom", fontsize=10.5, color=BLUE)
    ax.annotate("", xy=(-1.35, -2.45), xytext=(-2.45, -2.45),
                arrowprops=dict(arrowstyle="-|>", color=BLUE, lw=1.3, shrinkA=0, shrinkB=0))
    ax.text(-1.90, -2.30, r"$p$", ha="center", va="bottom", fontsize=11, color=BLUE)

    # slit width a
    ax.annotate("", xy=(-0.50, a / 2.0), xytext=(-0.50, -a / 2.0),
                arrowprops=dict(arrowstyle="<->", color=GRAY, lw=1.2, shrinkA=0, shrinkB=0))
    ax.text(-0.68, 0.0, r"$a$", ha="right", va="center", fontsize=11.5, color="#374151")

    # diffraction angle theta_1 above the axis
    radius = 0.72
    ax.add_patch(Arc((0.0, 0.0), 2.0 * radius, 2.0 * radius,
                     theta1=0.0, theta2=np.degrees(theta), color="#374151", lw=1.1, zorder=4))
    mid = theta / 2.0
    r_label = 1.00
    ax.text(r_label * np.cos(mid), r_label * np.sin(mid), r"$\theta_1$",
            ha="center", va="center", fontsize=10.5, color="#374151", zorder=5)

    # width and momentum-spread estimates
    ax.text(-2.50, -3.22, r"$\Delta x \approx a$", fontsize=10.0, color="#374151")
    ax.text(-0.15, -3.22, r"$\Delta x\,\Delta p_x \approx h$", fontsize=10.0, color="#374151")
    ax.text(-2.50, -3.48, r"$\Delta p_x \approx p\lambda/a = h/a$", fontsize=10.0, color="#374151")

    ax.set_xlim(X_LEFT, X_RIGHT)
    ax.set_ylim(Y_BOTTOM, Y_TOP)
    ax.set_aspect("equal")
    ax.set_title(title, fontsize=12)
    ax.set_xlabel(r"position $x/\lambda$", fontsize=11.5)
    ax.set_ylabel(r"transverse position $y/\lambda$", fontsize=11.5)
    ax.tick_params(labelsize=10)


def main() -> None:
    # mathematical checks: first minima and the Delta x Delta p_x ~ h product
    theta_a, theta_b = half_angle(PANELS[0][1]), half_angle(PANELS[1][1])
    assert np.isclose(np.sin(theta_a), 0.25)
    assert np.isclose(np.sin(theta_b), LAMBDA / 1.5)
    for _, a, _ in PANELS:
        dp = LAMBDA / a  # p = h/lambda and a * p * lambda / a = h
        assert np.isclose(a * dp, LAMBDA)

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.6, 6.2))
    draw_panel(ax1, PANELS[0][1], PANELS[0][2])
    draw_panel(ax2, PANELS[1][1], PANELS[1][2])

    fig.tight_layout()
    OUT.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT, format="svg", bbox_inches="tight", transparent=True)


if __name__ == "__main__":
    main()
