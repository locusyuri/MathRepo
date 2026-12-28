"""Unshifted versus Wilkinson-shifted QR iteration on a symmetric tridiagonal matrix.

A = tridiag(-1, 2, -1) of order 10.  The bottom subdiagonal entry |a_{n,n-1}|
is tracked during the extraction of the smallest eigenvalue (before deflation).
The unshifted iteration decreases it linearly; the Wilkinson-shifted iteration
decreases it quadratically.
"""

import matplotlib.pyplot as plt
import numpy as np

BLUE = "#3b6fb6"
RED = "#c74440"
GRAY = "#777777"
OUT = "6.Mathématiques appliquées/Analyse Numérique/img/qr-convergence.svg"
PREVIEW = "tmp/preview-qr-convergence.png"

n = 10
A = np.diag(2.0 * np.ones(n)) - np.diag(np.ones(n - 1), 1) - np.diag(np.ones(n - 1), -1)
max_iter = 20


def run_qr(shifted):
    Ak = A.copy()
    vals = []
    for k in range(max_iter):
        b = abs(Ak[n - 1, n - 2])
        vals.append(b)
        if b < 1e-18:
            break
        if shifted:
            B = Ak[n - 2:n, n - 2:n]
            eig = np.linalg.eigvals(B)
            mu = eig[np.argmin(np.abs(eig - Ak[n - 1, n - 1]))]
            Q, R = np.linalg.qr(Ak - mu * np.eye(n))
            Ak = R @ Q + mu * np.eye(n)
        else:
            Q, R = np.linalg.qr(Ak)
            Ak = R @ Q
    return np.array(vals)


unshifted = run_qr(False)
shifted = run_qr(True)

fig, ax = plt.subplots(figsize=(7.6, 4.5))
ax.semilogy(np.arange(len(unshifted)), unshifted, color=GRAY, linewidth=1.8,
            label="unshifted QR (linear)")
ax.semilogy(np.arange(len(shifted)), shifted, color=RED, linewidth=1.8,
            marker="o", markersize=4.0, label="Wilkinson shift (quadratic)")
ax.set_xlim(0, max_iter)
ax.set_ylim(1e-22, 3.0)
ax.set_xlabel(r"iteration $k$")
ax.set_ylabel(r"$|a_{n,n-1}^{(k)}|$")
ax.set_title(r"QR iteration on symmetric tridiagonal $A=\mathrm{tridiag}(-1,2,-1)$, $n=10$",
             fontsize=10, loc="left")
ax.legend(fontsize=8.5, loc="upper right", frameon=False)
ax.grid(True, which="major", color="0.93", linewidth=0.6)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("unshifted", ["%.2e" % x for x in unshifted[:8]])
print("shifted", ["%.2e" % x for x in shifted])
