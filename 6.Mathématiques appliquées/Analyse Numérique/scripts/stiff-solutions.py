"""Stiff equation: explicit Euler versus implicit Euler and BDF2.

Problem: y' = -100 (y - cos t) - sin t, y(0) = 1, exact solution y = cos t.
(a) Trajectories on [0, 0.55]: explicit Euler with h = 0.03 oscillates and
    leaves the frame, while implicit Euler and BDF2 with h = 0.1 follow cos t.
(b) Logarithmic error |y_n - cos t_n| on [0, 1].
"""

import matplotlib.pyplot as plt
import numpy as np

BLUE = "#3b6fb6"
RED = "#c74440"
GREEN = "#3a8a5f"
BLACK = "#222222"
GRAY = "#777777"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/stiff-solutions.svg"
PREVIEW = "tmp/preview-stiff-solutions.png"

F = lambda t, y: -100.0 * (y - np.cos(t)) - np.sin(t)  # noqa: E731
EXACT = np.cos


def explicit_euler(t0, y0, T, h):
    n = int(np.floor((T - t0) / h + 1e-9))
    ts = [t0]
    ys = [y0]
    t, y = t0, y0
    for _ in range(n):
        y = y + h * F(t, y)
        t = t + h
        ts.append(t)
        ys.append(y)
    return np.array(ts), np.array(ys)


def implicit_euler(t0, y0, T, h):
    n = int(round((T - t0) / h))
    ts = [t0]
    ys = [y0]
    t, y = t0, y0
    for _ in range(n):
        tn = t + h
        # y_new = y + h (-100 (y_new - cos tn) - sin tn)
        y = (y + h * (100.0 * np.cos(tn) - np.sin(tn))) / (1.0 + 100.0 * h)
        t = tn
        ts.append(t)
        ys.append(y)
    return np.array(ts), np.array(ys)


def bdf2(t0, y0, T, h):
    ts, ys = implicit_euler(t0, y0, t0 + h, h)
    t, y_prev = ts[-1], ys[-1]
    t_prev = ts[-2]
    y_prev2 = ys[-2]
    while t < T - 1e-12:
        tn = t + h
        # (1.5 + 100h) y_new = 2 y_prev - 0.5 y_prev2 + h(100 cos tn - sin tn)
        y_new = (2.0 * y_prev - 0.5 * y_prev2
                 + h * (100.0 * np.cos(tn) - np.sin(tn))) / (1.5 + 100.0 * h)
        y_prev2, y_prev = y_prev, y_new
        t = tn
        ts = np.append(ts, t)
        ys = np.append(ys, y_new)
    return ts, ys


fig, axes = plt.subplots(1, 2, figsize=(9.8, 3.9))

# (a) trajectories
ax = axes[0]
t_dense = np.linspace(0.0, 0.55, 500)
ax.plot(t_dense, EXACT(t_dense), color=BLACK, linewidth=2.2, label=r"exact $\cos t$")
te, ye = explicit_euler(0.0, 1.0, 0.55, 0.03)
ax.plot(te, ye, color=BLUE, linewidth=1.5, label=r"explicit Euler, $h=0.03$")
ti, yi = implicit_euler(0.0, 1.0, 0.55, 0.1)
ax.plot(ti, yi, color=RED, marker="o", markersize=3.2, linewidth=1.3,
        label=r"implicit Euler, $h=0.1$")
tb, yb = bdf2(0.0, 1.0, 0.55, 0.1)
ax.plot(tb, yb, color=GREEN, marker="s", markersize=3.2, linewidth=1.3,
        label=r"BDF2, $h=0.1$")
ax.set_xlim(0.0, 0.55)
ax.set_ylim(-4.0, 1.5)
ax.set_xlabel(r"$t$")
ax.set_ylabel(r"$y$")
ax.set_title(r"(a) trajectories on $[0, 0.55]$", fontsize=10, loc="left")
ax.grid(True, color="0.9", linewidth=0.6)
ax.legend(fontsize=7.6, loc="lower left", frameon=False)

# (b) error on log scale
ax = axes[1]
te, ye = explicit_euler(0.0, 1.0, 1.0, 0.03)
ti, yi = implicit_euler(0.0, 1.0, 1.0, 0.1)
tb, yb = bdf2(0.0, 1.0, 1.0, 0.1)
ax.semilogy(te[1:], np.abs(ye[1:] - EXACT(te[1:])), color=BLUE, linewidth=1.5,
            label=r"explicit Euler, $h=0.03$")
ax.semilogy(ti[1:], np.abs(yi[1:] - EXACT(ti[1:])), color=RED, marker="o",
            markersize=3.0, linewidth=1.3, label=r"implicit Euler, $h=0.1$")
ax.semilogy(tb[1:], np.abs(yb[1:] - EXACT(tb[1:])), color=GREEN, marker="s",
            markersize=3.0, linewidth=1.3, label=r"BDF2, $h=0.1$")
ax.set_xlim(0.0, 1.0)
ax.set_xlabel(r"$t$")
ax.set_ylabel(r"error $|y_n - \cos t_n|$")
ax.set_title(r"(b) error growth on $[0, 1]$", fontsize=10, loc="left")
ax.grid(True, which="major", color="0.9", linewidth=0.6)
ax.legend(fontsize=7.6, loc="upper left", frameon=False)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("explicit h=0.03 y(0.55):", explicit_euler(0.0, 1.0, 0.55, 0.03)[1][-1])
print("implicit h=0.1 y(1):", implicit_euler(0.0, 1.0, 1.0, 0.1)[1][-1], "exact", np.cos(1))
print("BDF2 h=0.1 y(1):", bdf2(0.0, 1.0, 1.0, 0.1)[1][-1])
