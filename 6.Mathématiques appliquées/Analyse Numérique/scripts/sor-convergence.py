"""SOR spectral radius and convergence comparison.

Left panel: rho(B_omega) for a consistently ordered tridiagonal matrix with
mu = rho(B_J) = 0.8.  Young's relation (lambda + omega - 1)^2 = lambda omega^2 mu^2
gives the eigenvalues; the minimum is at omega_opt = 2/(1 + sqrt(1 - mu^2)) = 1.25
with rho = 0.25.

Right panel: errors of Jacobi, Gauss-Seidel and SOR(omega_opt) on the model
problem A = tridiag(-1, 4, -1) of order n = 20 with exact solution x = (1,...,1).
"""

import matplotlib.pyplot as plt
import numpy as np

BLUE = "#3b6fb6"
RED = "#c74440"
GRAY = "#777777"
GREEN = "#3a8a5f"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/sor-convergence.svg"
PREVIEW = "tmp/preview-sor-convergence.png"


def rho_young(omega, mu):
    """Spectral radius from Young's relation for a single mu."""
    b = 2.0 * (omega - 1.0) - omega**2 * mu**2
    c = (omega - 1.0) ** 2
    disc = b * b - 4.0 * c
    if disc >= 0.0:
        r1 = (-b + np.sqrt(disc)) / 2.0
        r2 = (-b - np.sqrt(disc)) / 2.0
        return max(abs(r1), abs(r2))
    return abs(omega - 1.0)


mu = 0.8
omega_opt = 2.0 / (1.0 + np.sqrt(1.0 - mu**2))
omega = np.linspace(1e-3, 1.999, 600)
rho = np.array([rho_young(w, mu) for w in omega])

n = 20
A = 4.0 * np.eye(n) - np.eye(n, k=1) - np.eye(n, k=-1)
b = A @ np.ones(n)
D = np.diag(np.diag(A))
L = -np.tril(A, -1)
U = -np.triu(A, 1)
BJ = np.linalg.solve(D, L + U)
BGS = np.linalg.solve(D - L, U)
muJ = max(abs(np.linalg.eigvals(BJ)))
muGS = max(abs(np.linalg.eigvals(BGS)))
wopt_n = 2.0 / (1.0 + np.sqrt(1.0 - muJ**2))
rho_opt_n = wopt_n - 1.0


def iterate(method, omega_val=None, iters=30):
    x = np.zeros(n)
    errs = [np.linalg.norm(x - 1.0)]
    for _ in range(iters):
        if method == "jacobi":
            x = np.linalg.solve(D, b - (A - D) @ x)
        elif method == "gs":
            x = np.linalg.solve(D - L, b + U @ x)
        else:
            x = np.linalg.solve(D - omega_val * L,
                                ((1.0 - omega_val) * D + omega_val * U) @ x + omega_val * b)
        errs.append(np.linalg.norm(x - 1.0))
    return np.array(errs)


iters = 30
err_j = iterate("jacobi", iters=iters)
err_gs = iterate("gs", iters=iters)
err_sor = iterate("sor", omega_val=wopt_n, iters=iters)

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.0, 4.4))

ax1.plot(omega, rho, color=BLUE, linewidth=2.0)
ax1.axhline(1.0, color=GRAY, linewidth=0.9, linestyle=":")
ax1.axvline(omega_opt, color=RED, linewidth=1.1, linestyle="--")
ax1.plot([omega_opt], [omega_opt - 1.0], marker="o", markersize=6.0, color=RED)
ax1.plot([1.0], [mu**2], marker="s", markersize=5.5, color=GREEN)
ax1.annotate(r"$\omega_{\mathrm{opt}}=1.25$" + "\n" + r"$\rho=0.25$",
             xy=(omega_opt, omega_opt - 1.0), xytext=(1.35, 0.62),
             fontsize=8.5, color=RED,
             arrowprops=dict(arrowstyle="->", color=RED, linewidth=0.9))
ax1.annotate(r"$\omega=1$ (GS)" + "\n" + r"$\rho=\mu^2=0.64$",
             xy=(1.0, mu**2), xytext=(0.28, 0.74), fontsize=8.5, color=GREEN,
             arrowprops=dict(arrowstyle="->", color=GREEN, linewidth=0.9))
ax1.set_xlim(0.0, 2.0)
ax1.set_ylim(0.0, 1.02)
ax1.set_xlabel(r"relaxation parameter $\omega$")
ax1.set_ylabel(r"$\rho(B_\omega)$")
ax1.set_title(r"(a) spectral radius for $\mu=0.8$", fontsize=10, loc="left")
ax1.grid(True, color="0.92", linewidth=0.6)

k = np.arange(iters + 1)
ax2.semilogy(k, np.maximum(err_j, 1e-16), color=GRAY, linewidth=1.5,
             label=r"Jacobi, $\rho=%.3f$" % muJ)
ax2.semilogy(k, np.maximum(err_gs, 1e-16), color=GREEN, linewidth=1.5,
             label=r"Gauss-Seidel, $\rho=%.3f$" % muGS)
ax2.semilogy(k, np.maximum(err_sor, 1e-16), color=RED, linewidth=1.5,
             label=r"SOR, $\omega=%.3f$, $\rho=%.3f$" % (wopt_n, rho_opt_n))
ax2.set_xlim(0, iters)
ax2.set_ylim(1e-16, 1e1)
ax2.set_xlabel(r"iteration $k$")
ax2.set_ylabel(r"$\|x^{(k)}-x\|_2$")
ax2.set_title(r"(b) model problem $n=20$, $A=\mathrm{tridiag}(-1,4,-1)$",
              fontsize=10, loc="left")
ax2.legend(fontsize=8, loc="lower left", frameon=False)
ax2.grid(True, which="major", color="0.92", linewidth=0.6)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("omega_opt(mu=0.8) =", omega_opt, "rho_opt =", omega_opt - 1.0)
print("n=20: muJ=%.6f muGS=%.6f wopt=%.6f rho_opt=%.6f" %
      (muJ, muGS, wopt_n, rho_opt_n))
print("errors at k=20:", err_j[20], err_gs[20], err_sor[20])
