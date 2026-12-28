"""Construction of the Adams–Bashforth and Adams–Moulton formulas.

The integrand f(t) = 2 + cos(6t) is interpolated on the step [t_n, t_{n+1}]
with t_n = 0.5, h = 0.1: the cubic through the four past nodes (AB4) and the
quartic through the four past nodes plus t_{n+1} (AM4).  The shaded areas
under the interpolants over the step are the increments of y.
"""

import matplotlib.pyplot as plt
import numpy as np
from numpy.polynomial import Polynomial

BLUE = "#3b6fb6"
RED = "#c74440"
BLACK = "#222222"
GRAY = "#777777"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/adams-construction.svg"
PREVIEW = "tmp/preview-adams-construction.png"

F = lambda t: 2.0 + np.cos(6.0 * t)  # noqa: E731

h = 0.1
tn = 0.5
past = np.array([tn - 3 * h, tn - 2 * h, tn - h, tn])  # t_{n-3}, ..., t_n
all_nodes = np.append(past, tn + h)  # adds t_{n+1}

p_ab = Polynomial.fit(past, F(past), 3).convert()
p_am = Polynomial.fit(all_nodes, F(all_nodes), 4).convert()

grid = np.linspace(tn - 3 * h - 0.03, tn + h + 0.03, 600)
step = np.linspace(tn, tn + h, 250)

exact_int = 2.0 * h + (np.sin(6.0 * (tn + h)) - np.sin(6.0 * tn)) / 6.0
int_ab = p_ab.integ()(tn + h) - p_ab.integ()(tn)
int_am = p_am.integ()(tn + h) - p_am.integ()(tn)

# Adams–Bashforth 4 and Adams–Moulton 4 quadrature weights on the nodes
f_past = F(past)
f_all = F(all_nodes)
quad_ab = h * (55 * f_past[3] - 59 * f_past[2] + 37 * f_past[1] - 9 * f_past[0]) / 24.0
quad_am = h * (251 * f_all[4] + 646 * f_all[3] - 264 * f_all[2]
               + 106 * f_all[1] - 19 * f_all[0]) / 720.0

fig, ax = plt.subplots(figsize=(8.0, 4.8))

ax.fill_between(step, p_ab(step), color=BLUE, alpha=0.16, linewidth=0)
ax.fill_between(step, p_am(step), color=RED, alpha=0.16, linewidth=0)
ax.plot(grid, F(grid), color=BLACK, linewidth=2.2, label=r"$f(t) = 2 + \cos 6t$")
ax.plot(grid, p_ab(grid), color=BLUE, linewidth=1.8, linestyle="--",
        label=r"AB4 interpolant (degree 3)")
ax.plot(grid, p_am(grid), color=RED, linewidth=1.8,
        label=r"AM4 interpolant (degree 4)")
ax.plot(past, F(past), "o", color=BLACK, markersize=5.0)
ax.plot([tn + h], [F(tn + h)], "o", color=RED, markersize=5.0)

for x in (tn, tn + h):
    ax.axvline(x, color=GRAY, linewidth=0.9, linestyle=":")

ax.set_xlim(tn - 3 * h - 0.03, tn + h + 0.03)
ax.set_ylim(0.85, 2.8)
ax.set_xticks(np.round(all_nodes, 2))
ax.set_xticklabels([r"$t_{n-3}$", r"$t_{n-2}$", r"$t_{n-1}$", r"$t_n$",
                    r"$t_{n+1}$"], fontsize=9.5)
ax.set_xlabel(r"$t$")
ax.set_ylabel(r"$f(t)$")
ax.set_title(r"Adams formulas: integrate the interpolant over $[t_n, t_{n+1}]$",
             fontsize=10.5, loc="left")
ax.grid(True, which="major", color="0.9", linewidth=0.6)
ax.legend(fontsize=8.5, loc="lower left", frameon=False)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("exact integral %.10f" % exact_int)
print("AB4 interpolant %.10f, formula %.10f, error %.3e"
      % (int_ab, quad_ab, abs(quad_ab - exact_int)))
print("AM4 interpolant %.10f, formula %.10f, error %.3e"
      % (int_am, quad_am, abs(quad_am - exact_int)))
