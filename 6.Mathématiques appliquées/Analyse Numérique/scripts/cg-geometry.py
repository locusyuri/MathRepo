"""Geometry of the conjugate gradient method in R^2.

Quadratic phi(x) = 1/2 x^T A x - b^T x with A = [[4,1],[1,3]], b = (1,2)^T.
The minimizer is x* = (1/11, 7/11).  From the same initial guess x0 = (-1.5, 1.5),
steepest descent zigzags, while the conjugate gradient method takes two A-orthogonal
steps p0, p1 and reaches x* exactly.
"""

import matplotlib.pyplot as plt
import numpy as np

BLUE = "#3b6fb6"
RED = "#c74440"
GRAY = "#777777"
ORANGE = "#c77c3b"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/cg-geometry.svg"
PREVIEW = "tmp/preview-cg-geometry.png"

A = np.array([[4.0, 1.0], [1.0, 3.0]])
b = np.array([1.0, 2.0])
x_star = np.linalg.solve(A, b)
x0 = np.array([-1.5, 1.5])


def phi(x):
    return 0.5 * x @ A @ x - b @ x


def sd_path(x_start, steps=8):
    pts = [x_start.copy()]
    x = x_start.copy()
    for _ in range(steps):
        r = b - A @ x
        alpha = (r @ r) / (r @ A @ r)
        x = x + alpha * r
        pts.append(x.copy())
    return np.array(pts)


def cg_path(x_start):
    pts = [x_start.copy()]
    x = x_start.copy()
    r = b - A @ x
    p = r.copy()
    rs = r @ r
    for _ in range(2):
        Ap = A @ p
        alpha = rs / (p @ Ap)
        x = x + alpha * p
        r = r - alpha * Ap
        rs_new = r @ r
        beta = rs_new / rs
        p = r + beta * p
        rs = rs_new
        pts.append(x.copy())
    return np.array(pts)


sd = sd_path(x0, steps=8)
cg = cg_path(x0)

# contour grid
gx = np.linspace(-1.9, 1.4, 400)
gy = np.linspace(0.1, 1.8, 400)
X, Y = np.meshgrid(gx, gy)
Z = 0.5 * (4.0 * X**2 + 2.0 * X * Y + 3.0 * Y**2) - (X + 2.0 * Y)
levels = [-0.55, -0.25, 0.2, 0.8, 1.6, 2.7, 4.0]

fig, ax = plt.subplots(figsize=(7.4, 5.8))
cs = ax.contour(X, Y, Z, levels=levels, colors="0.78", linewidths=0.9)
ax.clabel(cs, inline=True, fontsize=7, fmt="%.1f")

ax.plot(sd[:, 0], sd[:, 1], color=GRAY, linewidth=1.3, linestyle="--",
        marker="o", markersize=3.5, label="steepest descent")
ax.plot(cg[:, 0], cg[:, 1], color=RED, linewidth=2.0, linestyle="-",
        marker="o", markersize=5.5, label="conjugate gradient")

# arrows for p0, p1
for i in range(2):
    ax.annotate("", xy=cg[i + 1], xytext=cg[i],
                arrowprops=dict(arrowstyle="->", color=RED, linewidth=1.3))
    mid = 0.5 * (cg[i] + cg[i + 1])
    ax.text(mid[0] + 0.08, mid[1] + 0.02, r"$p_%d$" % i, fontsize=11, color=RED)

ax.plot(x_star[0], x_star[1], marker="*", markersize=12.0, color=BLUE, zorder=5)
ax.annotate(r"$x^*=(1/11,\,7/11)$", xy=x_star, xytext=(0.42, 0.18),
            fontsize=9.5, color=BLUE,
            arrowprops=dict(arrowstyle="->", color=BLUE, linewidth=0.9))
ax.annotate(r"$x_0$", xy=x0, xytext=(-18, -14), fontsize=10,
            textcoords="offset points")
ax.annotate(r"$x_1$", xy=cg[1], xytext=(6, 8), fontsize=10,
            textcoords="offset points", color=RED)
ax.set_xlim(-1.9, 1.45)
ax.set_ylim(0.0, 1.85)
ax.set_xlabel(r"$x_1$")
ax.set_ylabel(r"$x_2$")
ax.set_title(r"Contours of $\phi(x)=\frac{1}{2} x^T A x - b^T x$: steepest descent versus CG",
             fontsize=10.5, loc="left")
ax.legend(fontsize=8.5, loc="upper right", frameon=False)
ax.set_aspect("equal")

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("x_star", x_star)
print("cg path", cg)
print("sd final error", np.linalg.norm(sd[-1] - x_star))
