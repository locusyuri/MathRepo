"""Global errors of one-step and multistep methods on an initial value problem.

Test problem: y' = y - t^2 + 1, y(0) = 1/2, exact y(t) = (t + 1)^2 - e^t / 2
on [0, 1].  The errors at t = 1 of explicit Euler, improved Euler, RK4 and
AB2 (started by one RK4 step) are plotted against the step size h on a
log-log scale; the slopes are the orders 1, 2, 4 and 2.
"""

import matplotlib.pyplot as plt
import numpy as np

BLUE = "#3b6fb6"
RED = "#c74440"
GREEN = "#3a8a5f"
PURPLE = "#8a5ab8"
GRAY = "#777777"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/ode-convergence.svg"
PREVIEW = "tmp/preview-ode-convergence.png"

F = lambda t, y: y - t**2 + 1.0  # noqa: E731
EXACT = lambda t: (t + 1.0) ** 2 - 0.5 * np.exp(t)  # noqa: E731


def euler(f, t0, y0, T, h):
    n = int(round((T - t0) / h))
    t, y = t0, y0
    for _ in range(n):
        y = y + h * f(t, y)
        t = t + h
    return y


def improved_euler(f, t0, y0, T, h):
    n = int(round((T - t0) / h))
    t, y = t0, y0
    for _ in range(n):
        yp = y + h * f(t, y)
        tn = t + h
        y = y + 0.5 * h * (f(t, y) + f(tn, yp))
        t = tn
    return y


def rk4(f, t0, y0, T, h):
    n = int(round((T - t0) / h))
    t, y = t0, y0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + 0.5 * h, y + 0.5 * h * k1)
        k3 = f(t + 0.5 * h, y + 0.5 * h * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6.0 * (k1 + 2 * k2 + 2 * k3 + k4)
        t = t + h
    return y


def ab2(f, t0, y0, T, h, y1):
    n = int(round((T - t0) / h))
    ys = [y0, y1]
    for i in range(1, n):
        t_n = t0 + i * h
        ys.append(ys[-1] + h / 2.0 * (3 * f(t_n, ys[-1]) - f(t_n - h, ys[-2])))
    return ys[-1]


hs = np.array([1.0 / 10, 1.0 / 20, 1.0 / 40, 1.0 / 80, 1.0 / 160])
exact = EXACT(1.0)

err_euler = []
err_heun = []
err_rk4 = []
err_ab2 = []
for h in hs:
    err_euler.append(abs(euler(F, 0.0, 0.5, 1.0, h) - exact))
    err_heun.append(abs(improved_euler(F, 0.0, 0.5, 1.0, h) - exact))
    err_rk4.append(abs(rk4(F, 0.0, 0.5, 1.0, h) - exact))
    y1 = rk4(F, 0.0, 0.5, h, h)
    err_ab2.append(abs(ab2(F, 0.0, 0.5, 1.0, h, y1) - exact))

fig, ax = plt.subplots(figsize=(7.8, 4.9))
ax.loglog(hs, err_euler, color=BLUE, marker="o", markersize=5.0, linewidth=1.8,
          label=r"explicit Euler, order $1$")
ax.loglog(hs, err_heun, color=RED, marker="s", markersize=5.0, linewidth=1.8,
          label=r"improved Euler, order $2$")
ax.loglog(hs, err_ab2, color=PURPLE, marker="D", markersize=4.8, linewidth=1.6,
          linestyle="--", label=r"AB2, order $2$")
ax.loglog(hs, err_rk4, color=GREEN, marker="^", markersize=5.2, linewidth=1.8,
          label=r"RK4, order $4$")

ax.set_xlabel(r"step size $h$")
ax.set_ylabel(r"global error at $t = 1$")
ax.set_title(r"Global error of $y' = y - t^2 + 1$, $y(0) = 1/2$ on $[0, 1]$",
             fontsize=10.5, loc="left")
ax.grid(True, which="major", color="0.9", linewidth=0.6)
ax.legend(fontsize=8.5, loc="lower right", frameon=False)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

for h, ee, eh, er, ea in zip(hs, err_euler, err_heun, err_rk4, err_ab2):
    print("h=%.5f Euler=%.3e HE=%.3e RK4=%.3e AB2=%.3e" % (h, ee, eh, er, ea))
