"""Geometric comparison of forward, backward and central difference quotients.

For f(x) = 0.5 x^2 at x0 = 1 with h = 0.9, the points B = x0 - h, A = x0 and
C = x0 + h are marked. The slopes of AB (backward), AC (forward) and BC
(central) are the three difference quotients; the tangent at A is the exact
derivative f'(x0) = x0 = 1.
"""

import matplotlib.pyplot as plt
import numpy as np

OUT = "6.Mathématiques appliquées/Analyse Numérique/img/three-difference-quotients.svg"
PREVIEW = "tmp/preview-three-difference-quotients.png"

x0, h = 1.0, 0.9
x_min, x_max = 0.0, 2.2
xs = np.linspace(x_min, x_max, 300)
f = lambda x: 0.5 * x**2

xb, xa, xc = x0 - h, x0, x0 + h
fb, fa, fc = f(xb), f(xa), f(xc)

fig, ax = plt.subplots(figsize=(6.2, 4.8))

ax.plot(xs, f(xs), color="black", linewidth=2.0, label=r"$f(x)$")

# tangent at A: f'(x0) = x0
xt = np.linspace(x0 - 0.45, x0 + 0.45, 2)
ax.plot(xt, fa + x0 * (xt - xa), color="tab:red", linestyle="--", linewidth=1.4,
        label=r"tangent, slope $f'(x_0)$")

# secants
ax.plot([xb, xa], [fb, fa], color="tab:green", linewidth=1.6, label=r"backward secant $BA$")
ax.plot([xa, xc], [fa, fc], color="tab:orange", linewidth=1.6, label=r"forward secant $AC$")
ax.plot([xb, xc], [fb, fc], color="tab:blue", linewidth=1.8, label=r"central secant $BC$")

ax.scatter([xb, xa, xc], [fb, fa, fc], color="black", zorder=5, s=28)
ax.annotate("$B$", (xb, fb), textcoords="offset points", xytext=(8, 10), fontsize=11)
ax.annotate("$A$", (xa, fa), textcoords="offset points", xytext=(8, -12), fontsize=11)
ax.annotate("$C$", (xc, fc), textcoords="offset points", xytext=(8, -6), fontsize=11)

ax.vlines([xb, xa, xc], 0, [fb, fa, fc], color="0.7", linewidth=0.8)
ax.set_xlim(x_min, x_max)
ax.set_ylim(0, 2.35)
ax.set_xlabel(r"$x$")
ax.set_ylabel(r"$y$")
ax.grid(True, color="0.92", linewidth=0.6)
ax.legend(fontsize=8.5, loc="upper left")

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)
