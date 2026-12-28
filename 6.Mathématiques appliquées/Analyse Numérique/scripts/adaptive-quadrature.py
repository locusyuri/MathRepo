"""Adaptive Simpson subdivision for f(x) = 1 / (1 + 100 (x - 0.3)^2).

Top panel: the function with accepted panel endpoints colored by depth.
Bottom panel: lengths of the accepted panels on a logarithmic scale.
"""

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.cm import ScalarMappable
from matplotlib.colors import Normalize

OUT = "6.Mathématiques appliquées/Analyse Numérique/img/adaptive-quadrature.svg"
PREVIEW = "tmp/preview-adaptive-quadrature.png"

f = lambda x: 1.0 / (1.0 + 100.0 * (x - 0.3) ** 2)  # noqa: E731


def adaptive_simpson(a, b, tol, fa=None, fm=None, fb=None, depth=0, maxdepth=20):
    if fa is None:
        fa, fm, fb = f(a), f((a + b) / 2.0), f(b)
    m = 0.5 * (a + b)
    h = 0.5 * (b - a)
    S = (h / 3.0) * (fa + 4.0 * fm + fb)
    lm, rm = 0.5 * (a + m), 0.5 * (m + b)
    flm, frm = f(lm), f(rm)
    S2 = (h / 6.0) * (fa + 4.0 * flm + 2.0 * fm + 4.0 * frm + fb)
    err = abs(S2 - S) / 15.0
    if err <= tol or depth >= maxdepth:
        return [(a, b, depth, err)], S2
    left, ql = adaptive_simpson(a, m, tol / 2.0, fa, flm, fm, depth + 1, maxdepth)
    right, qr = adaptive_simpson(m, b, tol / 2.0, fm, frm, fb, depth + 1, maxdepth)
    return left + right, ql + qr


panels, value = adaptive_simpson(0.0, 1.0, 1e-4)
depths = np.array([p[2] for p in panels])
widths = np.array([p[1] - p[0] for p in panels])
mids = np.array([0.5 * (p[0] + p[1]) for p in panels])
norm = Normalize(vmin=depths.min(), vmax=depths.max())
cmap = plt.get_cmap("viridis")

fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(8.0, 5.6), sharex=True,
                               gridspec_kw={"height_ratios": [2.0, 1.0]})

x = np.linspace(0.0, 1.0, 800)
ax1.plot(x, f(x), color="#333333", linewidth=1.8)
for (a, b, d, err) in panels:
    ax1.axvline(a, color=cmap(norm(d)), linewidth=1.0, alpha=0.9)
ax1.axvline(1.0, color=cmap(norm(depths[-1])), linewidth=1.0, alpha=0.9)
ax1.set_ylabel(r"$f(x)$")
ax1.set_title(r"Adaptive Simpson: $f(x)=1/(1+100(x-0.3)^2)$, tol $=10^{-4}$, %d panels" % len(panels),
              fontsize=10, loc="left")
ax1.set_ylim(0.0, 1.1)

ax2.semilogy(mids, widths, linestyle="none", marker="s", markersize=6.0,
             color="#3b6fb6")
for mid, w, d in zip(mids, widths, depths):
    ax2.plot([mid, mid], [w * 0.6, w * 1.6], color=cmap(norm(d)), linewidth=2.0)
ax2.set_xlabel(r"$x$")
ax2.set_ylabel("panel length")
ax2.set_xlim(0.0, 1.0)
ax2.grid(True, which="major", color="0.93", linewidth=0.6)

sm = ScalarMappable(norm=norm, cmap=cmap)
sm.set_array([])
fig.subplots_adjust(left=0.09, right=0.84, top=0.92, bottom=0.11, hspace=0.08)
cax = fig.add_axes([0.87, 0.15, 0.025, 0.70])
cbar = fig.colorbar(sm, cax=cax)
cbar.set_label("refinement depth")

fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("panels", len(panels), "value", value)
print("depths", depths.tolist())
print("widths", ["%.4f" % w for w in widths])
