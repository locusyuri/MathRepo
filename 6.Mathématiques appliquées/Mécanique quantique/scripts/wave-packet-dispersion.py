"""Spreading and wavenumber spectrum of a de Broglie wave packet.
Generates img/wave-packet-dispersion.svg (SVG only).  Run from the repository root:
  uv run "6.Mathématiques appliquées/Mécanique quantique/scripts/wave-packet-dispersion.py"

Units: xi = x/sigma_0, s = t/tau with tau = m sigma_0^2/hbar, and q = sigma_0 (k - k_0).
For the nonrelativistic dispersion omega = hbar k^2/(2m):
  centre  xi_c(s) = (k_0 sigma_0) s,      width  sigma(s) = sigma_0 sqrt(1 + s^2),
  envelope |psi| = (pi sigma^2)^(-1/4) exp(-(xi - xi_c)^2/(2 sigma^2)),
  spectrum |A(k)| proportional to exp(-sigma_0^2 (k - k_0)^2 / 2).
"""
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np

BLUE, ORANGE, RED, GREEN, GRAY = "#3b6fb6", "#e07b00", "#c74440", "#2f9e44", "#6b7280"
AXIS = "#374151"
OUT = Path(__file__).resolve().parent.parent / "img" / "wave-packet-dispersion.svg"

K0_SIGMA0 = 4.0  # carrier wavenumber in units of 1/sigma_0; centre moves 4 sigma_0 in one tau


def zero_axes(ax):
    """Solid lines only on the zero axes; the frame itself is hidden."""
    for side in ("top", "right", "left", "bottom"):
        ax.spines[side].set_visible(False)
    xmin, xmax = ax.get_xlim()
    ymin, ymax = ax.get_ylim()
    if xmin <= 0.0 <= xmax:
        ax.axvline(0.0, color=AXIS, lw=1.0, zorder=1)
    if ymin <= 0.0 <= ymax:
        ax.axhline(0.0, color=AXIS, lw=1.0, zorder=1)


def sigma(s: float) -> float:
    """Gaussian width sigma(s)/sigma_0."""
    return np.sqrt(1.0 + s**2)


def envelope(xi: np.ndarray, s: float) -> np.ndarray:
    """Normalised envelope |psi(x,t)| for an initially normalised Gaussian packet."""
    sig = sigma(s)
    centre = -K0_SIGMA0 + K0_SIGMA0 * s
    peak = (np.pi * sig**2) ** (-0.25)
    return peak * np.exp(-((xi - centre) ** 2) / (2.0 * sig**2))


def main() -> None:
    # Gaussian widths in dimensionless units (sigma_0 = 1): dx * dk = 1/2
    dx = 1.0 / np.sqrt(2.0)
    dk = 1.0 / np.sqrt(2.0)
    assert np.isclose(dx * dk, 0.5)
    assert np.isclose(envelope(np.array([0.0]), 1.0)[0], (2.0 * np.pi) ** (-0.25))

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.4, 4.6))

    # ---- (a) real space: three successive times ----
    xi = np.linspace(-6.8, 2.6, 1200)
    curves = (
        (0.0, BLUE, "-", 2.3, r"$t=0$", -4.05, 0.78),
        (0.5, ORANGE, "--", 2.0, r"$t=\tau/2$", -2.25, 0.74),
        (1.0, RED, ":", 2.3, r"$t=\tau$", 0.15, 0.66),
    )
    for s, color, ls, lw, label, tx, ty in curves:
        ax1.plot(xi, envelope(xi, s), color=color, lw=lw, ls=ls)
        ax1.text(tx, ty, label, color=color, fontsize=10.5, ha="left", va="bottom")

    # packet centre moves at the group velocity v_g
    ax1.annotate("", xy=(0.0, 0.90), xytext=(-K0_SIGMA0, 0.90),
                 arrowprops=dict(arrowstyle="-|>", color=GRAY, lw=1.5, shrinkA=0, shrinkB=0))
    ax1.text(-2.0, 0.92, r"$v_g$", ha="center", va="bottom", fontsize=11.5, color="#374151")
    ax1.text(-6.6, 0.93, r"$\sigma(t)=\sigma_0\sqrt{1+(t/\tau)^2}$",
             fontsize=10.5, color="#374151")

    ax1.set_xlim(-6.8, 2.6)
    ax1.set_ylim(0.0, 1.02)
    ax1.set_xlabel(r"position $x/\sigma_0$", fontsize=11.5)
    ax1.set_ylabel(r"envelope $|\psi(x,t)|$ (arb. units)", fontsize=11.5)
    ax1.set_title("(a) wave packet in real space", fontsize=12)
    ax1.grid(alpha=0.22)
    ax1.tick_params(labelsize=10)
    zero_axes(ax1)

    # ---- (b) wavenumber space: Gaussian spectrum and width ----
    q = np.linspace(-3.2, 3.2, 1000)
    spectrum = np.exp(-(q**2) / 2.0)
    ax2.plot(q, spectrum, color=GREEN, lw=2.3)
    ax2.fill_between(q, 0.0, spectrum, where=np.abs(q) <= dk, color=GREEN, alpha=0.15)

    for sgn in (-1.0, 1.0):
        ax2.plot([sgn * dk, sgn * dk], [0.0, np.exp(-0.5)], color=GRAY, lw=1.1, ls=":")
    ax2.annotate("", xy=(dk, 0.73), xytext=(-dk, 0.73),
                 arrowprops=dict(arrowstyle="<->", color=GRAY, lw=1.3, shrinkA=0, shrinkB=0))
    ax2.text(0.0, 0.75, r"$\Delta k$", ha="center", va="bottom", fontsize=10.5, color="#374151")

    ax2.text(-3.05, 1.21, r"$\Delta x = \sigma_0/\sqrt{2}$", fontsize=10.5, color="#374151")
    ax2.text(-3.05, 1.08, r"$\Delta k = 1/(\sqrt{2}\,\sigma_0)$", fontsize=10.5, color="#374151")
    ax2.text(-3.05, 0.95, r"$\Delta x\,\Delta k = 1/2$", fontsize=10.5, color=GREEN)

    ax2.set_xlim(-3.2, 3.2)
    ax2.set_ylim(0.0, 1.33)
    ax2.set_xlabel(r"wavenumber offset $(k-k_0)\sigma_0$", fontsize=11.5)
    ax2.set_ylabel(r"spectrum $|A(k)|$ (arb. units)", fontsize=11.5)
    ax2.set_title("(b) spectrum in wavenumber space", fontsize=12)
    ax2.grid(alpha=0.22)
    ax2.tick_params(labelsize=10)
    zero_axes(ax2)

    fig.tight_layout()
    OUT.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(OUT, format="svg", bbox_inches="tight", transparent=True)


if __name__ == "__main__":
    main()
