"""Gershgorin disks for a block-diagonal 4x4 matrix.

A = [[2, 0.6, 0, 0], [-0.4, 2, 0, 0], [0, 0, -1, 0.5], [0, 0, -0.6, -1]].
The Gershgorin disks have centers 2, 2, -1, -1 and radii 0.6, 0.4, 0.5, 0.6.
The two connected regions each contain two disks, hence exactly two eigenvalues:
2 +- i*sqrt(0.24) and -1 +- i*sqrt(0.3).
"""

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.patches import Circle

BLUE = "#3b6fb6"
RED = "#c74440"
GREEN = "#3a8a5f"
ORANGE = "#c77c3b"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/gershgorin-disks.svg"
PREVIEW = "tmp/preview-gershgorin-disks.png"

A = np.array([[2.0, 0.6, 0.0, 0.0],
              [-0.4, 2.0, 0.0, 0.0],
              [0.0, 0.0, -1.0, 0.5],
              [0.0, 0.0, -0.6, -1.0]])
centers = np.diag(A)
radii = np.sum(np.abs(A), axis=1) - np.abs(centers)
eigs = np.linalg.eigvals(A)

fig, ax = plt.subplots(figsize=(7.6, 4.6))
colors = [BLUE, BLUE, ORANGE, ORANGE]
linestyles = ["-", "--", "-", "--"]
for i in range(4):
    circ = Circle((centers[i].real, centers[i].imag), radii[i],
                  facecolor=colors[i], alpha=0.12, edgecolor=colors[i],
                  linewidth=1.4, linestyle=linestyles[i])
    ax.add_patch(circ)
    ax.plot(centers[i].real, centers[i].imag, marker="+", color=colors[i],
            markersize=7.0, linestyle="none")

ax.text(2.0, 1.08, r"$c=2$: $r=0.6,\ 0.4$", fontsize=8.8, ha="center", color=BLUE)
ax.text(-1.0, 1.08, r"$c=-1$: $r=0.5,\ 0.6$", fontsize=8.8, ha="center", color=ORANGE)

ax.plot(eigs.real, eigs.imag, linestyle="none", marker="x", markersize=8.0,
        color=RED, markeredgewidth=1.6, label="eigenvalues")
ax.axhline(0.0, color="0.75", linewidth=0.8)
ax.axvline(0.0, color="0.75", linewidth=0.8)
ax.set_xlim(-2.0, 3.1)
ax.set_ylim(-1.15, 1.3)
ax.set_aspect("equal")
ax.set_xlabel(r"$\mathrm{Re}\,z$")
ax.set_ylabel(r"$\mathrm{Im}\,z$")
ax.set_title(r"Gershgorin disks: two connected regions, two eigenvalues each",
             fontsize=10.5, loc="left")
ax.legend(fontsize=8.5, loc="lower right", frameon=False)
ax.grid(True, color="0.93", linewidth=0.5)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("centers", centers, "radii", radii)
print("eigenvalues", eigs)
