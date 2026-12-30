"""Stability regions in the complex z = h*lambda plane.

(a) explicit Euler:        |1 + z| <= 1
(b) implicit Euler:        |1/(1 - z)| <= 1
(c) trapezoidal method:    |(1 + z/2)/(1 - z/2)| <= 1
(d) classical RK4:         |1 + z + z^2/2 + z^3/6 + z^4/24| <= 1
"""

import matplotlib.pyplot as plt
import numpy as np

BLUE = "#3b6fb6"
GRAY = "#777777"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/stability-regions.svg"
PREVIEW = "tmp/preview-stability-regions.png"

X = np.linspace(-4.0, 2.2, 700)
Y = np.linspace(-2.5, 2.5, 700)
XX, YY = np.meshgrid(X, Y)
Z = XX + 1j * YY

R_LIST = [
    (r"(a) explicit Euler", 1.0 + Z),
    (r"(b) implicit Euler", 1.0 / (1.0 - Z)),
    (r"(c) trapezoidal", (1.0 + Z / 2.0) / (1.0 - Z / 2.0)),
    (r"(d) RK4", 1.0 + Z + Z**2 / 2.0 + Z**3 / 6.0 + Z**4 / 24.0),
]

fig, axes = plt.subplots(2, 2, figsize=(9.0, 7.2))
for ax, (title, R) in zip(axes.ravel(), R_LIST):
    mask = (np.abs(R) <= 1.0).astype(float)
    ax.contourf(XX, YY, mask, levels=[0.5, 1.5], colors=[BLUE], alpha=0.28)
    ax.contour(XX, YY, np.abs(R), levels=[1.0], colors=[BLUE], linewidths=1.6)
    ax.axhline(0.0, color=GRAY, linewidth=0.7)
    ax.axvline(0.0, color=GRAY, linewidth=0.7)
    ax.set_xlim(-4.0, 2.2)
    ax.set_ylim(-2.5, 2.5)
    ax.set_aspect("equal")
    ax.set_xticks([-4, -2, 0, 2])
    ax.set_yticks([-2, -1, 0, 1, 2])
    ax.grid(True, color="0.92", linewidth=0.5)
    ax.set_title(title, fontsize=10.5, loc="left")
    ax.tick_params(labelsize=8)

for ax in axes[1, :]:
    ax.set_xlabel(r"$\mathrm{Re}\,z$", fontsize=9)
for ax in axes[:, 0]:
    ax.set_ylabel(r"$\mathrm{Im}\,z$", fontsize=9)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

# sanity checks: real-axis stability intervals and sample values
print("explicit Euler at z=-1: |R|=", abs(1 + (-1)))
print("explicit Euler at z=-2.5: |R|=", abs(1 + (-2.5)))
print("implicit Euler at z=-100: |R|=", abs(1 / (1 + 100)))
print("trapezoidal at z=-100: |R|=", abs((1 - 50) / (1 + 50)))
print("RK4 at z=-2.5: |R|=", abs(1 - 2.5 + 6.25 / 2 - 15.625 / 6 + 39.0625 / 24))
print("RK4 at z=-3: |R|=", abs(1 - 3 + 9 / 2 - 27 / 6 + 81 / 24))
