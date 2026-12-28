"""Convergence of composite trapezoidal and composite Simpson rules.

Test integral: int_0^1 e^x dx = e - 1.  The absolute errors of the composite
trapezoidal rule (order h^2) and composite Simpson rule (order h^4) are plotted
against the number of subintervals n on a log-log scale.
"""

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.ticker import NullFormatter

BLUE = "#3b6fb6"
RED = "#c74440"
GRAY = "#777777"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/quadrature-convergence.svg"
PREVIEW = "tmp/preview-quadrature-convergence.png"

a, b = 0.0, 1.0
exact = np.e - 1.0
ns = np.array([2, 4, 8, 16, 32, 64], dtype=int)
err_t = []
err_s = []

for n in ns:
    h = (b - a) / n
    x = np.linspace(a, b, n + 1)
    f = np.exp(x)
    T = h * (0.5 * f[0] + np.sum(f[1:-1]) + 0.5 * f[-1])
    S = (h / 3.0) * (f[0] + 4.0 * np.sum(f[1:-1:2]) + 2.0 * np.sum(f[2:-1:2]) + f[-1])
    err_t.append(abs(T - exact))
    err_s.append(abs(S - exact))

err_t = np.array(err_t)
err_s = np.array(err_s)

fig, ax = plt.subplots(figsize=(7.6, 4.8))
ax.loglog(ns, err_t, color=GRAY, marker="o", markersize=5.0, linewidth=1.8,
          label=r"composite trapezoidal, $O(h^2)$")
ax.loglog(ns, err_s, color=RED, marker="s", markersize=5.0, linewidth=1.8,
          label=r"composite Simpson, $O(h^4)$")

# reference slopes
n_ref = np.array([2.0, 64.0])
c_t = err_t[0] * (ns[0] ** 2)
c_s = err_s[0] * (ns[0] ** 4)
ax.loglog(n_ref, c_t / n_ref**2, color=GRAY, linestyle=":", linewidth=1.0)
ax.loglog(n_ref, c_s / n_ref**4, color=RED, linestyle=":", linewidth=1.0)
ax.text(8.5, c_t / 8.5**2 * 1.6, r"slope $-2$", fontsize=8.5, color=GRAY)
ax.text(8.5, c_s / 8.5**4 * 0.45, r"slope $-4$", fontsize=8.5, color=RED)

ax.set_xticks(ns)
ax.set_xticklabels([str(int(n)) for n in ns])
ax.xaxis.set_minor_formatter(NullFormatter())
ax.set_xlabel(r"number of subintervals $n$")
ax.set_ylabel(r"absolute error")
ax.set_title(r"Composite quadrature for $\int_0^1 e^x\,dx$", fontsize=10.5, loc="left")
ax.legend(fontsize=8.5, loc="lower left", frameon=False)
ax.grid(True, which="major", color="0.92", linewidth=0.6)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("trapezoidal errors", ["%.3e" % e for e in err_t])
print("Simpson errors", ["%.3e" % e for e in err_s])
