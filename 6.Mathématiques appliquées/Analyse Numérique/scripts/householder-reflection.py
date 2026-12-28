"""Householder reflection in R^2.

The reflector H = I - 2 v v^T / (v^T v) reflects x across the hyperplane v^perp.
With x = (-1.2, 1.4) and v = x - ||x||_2 e_1, one gets H x = ||x||_2 e_1.
The figure shows x, v, the hyperplane v^perp, and the reflected vector H x,
with ||H x||_2 = ||x||_2.
"""

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.patches import FancyArrowPatch

BLUE = "#3b6fb6"
RED = "#c74440"
GREEN = "#3a8a5f"
GRAY = "#777777"
ORANGE = "#c77c3b"

OUT = "6.Mathématiques appliquées/Analyse Numérique/img/householder-reflection.svg"
PREVIEW = "tmp/preview-householder-reflection.png"

x = np.array([-1.2, 1.4])
norm_x = float(np.linalg.norm(x))
e1 = np.array([1.0, 0.0])
v = x - norm_x * e1
H = np.eye(2) - 2.0 * np.outer(v, v) / float(v @ v)
Hx = H @ x

# hyperplane direction perpendicular to v
d = np.array([-v[1], v[0]])
d = d / np.linalg.norm(d)

fig, ax = plt.subplots(figsize=(7.2, 5.6))
t = np.linspace(-3.2, 3.2, 2)
ax.plot(t * d[0], t * d[1], color=GRAY, linewidth=1.3, linestyle="--")
ax.text(2.2 * d[0] - 0.1, 2.2 * d[1] + 0.15, r"$v^\perp$", fontsize=11, color=GRAY)

ax.axhline(0.0, color="0.85", linewidth=0.9)
ax.axvline(0.0, color="0.85", linewidth=0.9)


def vec(start, end, color, label, lx, ly):
    arr = FancyArrowPatch(start, end, arrowstyle="-|>", mutation_scale=13,
                          color=color, linewidth=1.9, shrinkA=0, shrinkB=0)
    ax.add_patch(arr)
    ax.text(end[0] + lx, end[1] + ly, label, fontsize=11, color=color)


vec((0, 0), x, BLUE, r"$x$", -0.18, 0.12)
vec((0, 0), v, ORANGE, r"$v$", -0.32, -0.28)
vec((0, 0), Hx, RED, r"$Hx=\|x\|_2 e_1$", -0.95, 0.28)

# right angle marker between v and hyperplane
s = 0.22
p1 = s * (v / np.linalg.norm(v))
p2 = s * d
ax.plot([p1[0], p1[0] + p2[0], p2[0]],
        [p1[1], p1[1] + p2[1], p2[1]], color=GRAY, linewidth=1.0)

ax.set_xlim(-3.9, 2.6)
ax.set_ylim(-1.9, 2.3)
ax.set_aspect("equal")
ax.set_xlabel(r"$x_1$")
ax.set_ylabel(r"$x_2$")
ax.set_title(r"Householder reflection: $H x$ is the mirror image of $x$ across $v^\perp$",
             fontsize=10.5, loc="left")
ax.text(0.02, 0.03,
        r"$v = x - \|x\|_2 e_1$,   $H = I - \dfrac{2 v v^{T}}{v^{T} v}$,   $\|H x\|_2 = \|x\|_2 = %.4f$" % norm_x,
        transform=ax.transAxes, fontsize=9.5,
        bbox=dict(boxstyle="round,pad=0.35", facecolor="#f6f8fb", edgecolor="0.8"))

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("x =", x, "||x|| =", norm_x)
print("v =", v)
print("Hx =", Hx)
print("H symmetric:", np.allclose(H, H.T), "H orthogonal:", np.allclose(H @ H, np.eye(2)))
print("||Hx|| - ||x|| =", np.linalg.norm(Hx) - norm_x)
