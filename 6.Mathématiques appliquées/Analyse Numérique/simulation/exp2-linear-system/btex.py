"""实验二 3.3：BTEX 四组分吸光度反演（4x4 线性方程组，Jacobi / Gauss-Seidel）。

朗伯–比尔定律加和性 A_i = Σ_j ε_ij c_j b（b 并入系数），方程组：
    1.5020 x1 + 0.0514 x3 + 0.0408 x4                    = 0.10130
    0.0261 x1 + 1.1516 x3 + 0.0320 x4                    = 0.09943
    0.0342 x1 + 2.5320 x2 + 0.0355 x3 + 0.2933 x4        = 0.21940
    0.0340 x1 + 0.0684 x3 + 0.3470 x4                    = 0.03396
x1..x4 依次为 对二甲苯 / 邻二甲苯 / 间二甲苯 / 乙苯 的浓度，单位 mol·dm^-3。

关键处理：a22 = 0（邻二甲苯只出现在第 3 个方程），直接套 Jacobi / G-S 会除零。
先交换第 2、3 个方程（**只换行，未知量次序不变**），交换后对角线
(1.5020, 2.5320, 1.1516, 0.3470) 严格对角占优，ρ(B_J)=0.1047 < 1，两法都收敛。

停止准则（报告"误差上限"一栏）：‖x^(k+1) − x^k‖_∞ < 1e-6，初值 x^(0) = 0。
参考实测：Jacobi 7 步、Gauss-Seidel 4 步；精确解
(0.06256053, 0.07590919, 0.08282739, 0.07541080)。

产物（output/exp2/）：
  btex.{csv,md}            主表 2 行（列头照抄报告 3.3）
  btex-detail.{csv,md}     每次迭代的 ‖Δx‖_∞ 与 ‖Ax−b‖_∞
  btex-spectral.{csv,md}   ‖B‖_∞、ρ(B)、实测平均收敛因子
  btex-convergence.{svg,png}   误差–迭代半对数曲线（含 ρ(B)^k 参考线）
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import numpy as np  # noqa: E402
import matplotlib.pyplot as plt  # noqa: E402

from common import BLUE, GRAY, RED, save, write_table  # noqa: E402

EPS = 1e-6
MAXIT = 200

# 原始系数矩阵与右端项（每行对应一个波长下的方程）
A_RAW = np.array(
    [
        [1.5020, 0.0000, 0.0514, 0.0408],
        [0.0261, 0.0000, 1.1516, 0.0320],
        [0.0342, 2.5320, 0.0355, 0.2933],
        [0.0340, 0.0000, 0.0684, 0.3470],
    ]
)
B_RAW = np.array([0.10130, 0.09943, 0.21940, 0.03396])
PERM = [0, 2, 1, 3]           # 交换第 2、3 个方程
A, B = A_RAW[PERM], B_RAW[PERM]  # 只换行 → 未知量次序不变


def jacobi(A: np.ndarray, b: np.ndarray, eps: float = EPS, maxit: int = MAXIT):
    """Jacobi：用整条旧向量算出新向量。返回 (解, 迭代次数, 逐步记录, 是否收敛)。"""
    d = np.diag(A).copy()
    if np.any(np.abs(d) < 1e-14):
        raise ValueError("对角元含 0，Jacobi 无法进行（需先交换方程）")
    R = A - np.diag(d)
    x = np.zeros_like(b)
    hist = []
    for k in range(1, maxit + 1):
        y = (b - R @ x) / d
        dk = float(np.abs(y - x).max())
        hist.append((k, dk, float(np.abs(A @ y - b).max())))
        x = y
        if dk < eps:
            return x, k, hist, True
    return x, maxit, hist, False


def gauss_seidel(A: np.ndarray, b: np.ndarray, eps: float = EPS, maxit: int = MAXIT):
    """Gauss-Seidel：按分量就地更新，j<i 用新值、j>i 用旧值。"""
    n = len(b)
    if np.any(np.abs(np.diag(A)) < 1e-14):
        raise ValueError("对角元含 0，G-S 无法进行（需先交换方程）")
    x = np.zeros(n)
    hist = []
    for k in range(1, maxit + 1):
        xo = x.copy()
        for i in range(n):
            x[i] = (b[i] - A[i, :i] @ x[:i] - A[i, i + 1:] @ xo[i + 1:]) / A[i, i]
        dk = float(np.abs(x - xo).max())
        hist.append((k, dk, float(np.abs(A @ x - b).max())))
        if dk < eps:
            return x, k, hist, True
    return x, maxit, hist, False


def iteration_matrix(method: str) -> np.ndarray:
    """迭代矩阵 B：Jacobi 为 -D^{-1}(L+U)，G-S 为 -(D+L)^{-1}U。"""
    d = np.diag(np.diag(A))
    L = np.tril(A, -1)
    U = np.triu(A, 1)
    if method == "jacobi":
        return -np.linalg.solve(d, L + U)
    return -np.linalg.solve(d + L, U)


def fmt_vec(x: np.ndarray) -> str:
    return "(" + ", ".join(f"{v:.8f}" for v in x) + ")"


def tex_sci(v: float, nd: int = 2) -> str:
    """把 6.61e-08 写成 LaTeX 的 $6.61\\times10^{-8}$（mathtext 里的 e 会被排成斜体变量）。"""
    mant, exp = f"{v:.{nd}e}".split("e")
    return f"{mant}\\times10^{{{int(exp)}}}"


def main() -> None:
    x_j, n_j, hist_j, ok_j = jacobi(A, B)
    x_g, n_g, hist_g, ok_g = gauss_seidel(A, B)
    x_star = np.linalg.solve(A, B)   # 直接法给出的"真值"，仅用于画误差曲线
    BJ, BGS = iteration_matrix("jacobi"), iteration_matrix("gs")
    rho_j = float(np.max(np.abs(np.linalg.eigvals(BJ))))
    rho_g = float(np.max(np.abs(np.linalg.eigvals(BGS))))

    # ---------------- 主表：列头与报告 3.3 逐字一致 ----------------
    write_table(
        2,
        "btex",
        ["数值方法", "方程的数值解", "迭代次数 $n$"],
        [["Jacobi 迭代法", fmt_vec(x_j), n_j], ["Gauss-Seidel 迭代法", fmt_vec(x_g), n_g]],
        note=(
            f"> 误差上限为：$\\varepsilon=10^{{-6}}$（$\\Vert x^{{(k+1)}}-x^{{(k)}}\\Vert_\\infty$），"
            "初值 $x^{(0)}=\\mathbf{0}$。\n"
            "> 为保证对角元非零，先交换第 2、3 个方程（只换行，未知量次序不变，"
            "故 $x_1$–$x_4$ 仍是 对/邻/间二甲苯、乙苯的顺序）。\n"
            "> 数值解 $x_1$–$x_4$ 单位 $\\mathrm{mol\\cdot dm^{-3}}$；"
            "两个解的 $\\Vert Ax-b\\Vert_\\infty$ 分别为 "
            f"${tex_sci(np.abs(A @ x_j - B).max())}$、${tex_sci(np.abs(A @ x_g - B).max())}$。"
        ),
        float_fmt=None,
    )

    # ---------------- 每次迭代的记录 ----------------
    write_table(
        2,
        "btex-detail",
        ["数值方法", "迭代 $k$", "$\\Vert x^{(k)}-x^{(k-1)}\\Vert_\\infty$", "$\\Vert Ax^{(k)}-b\\Vert_\\infty$"],
        [[name, k, f"{dk:.3e}", f"{r:.3e}"]
         for name, hist in (("Jacobi", hist_j), ("Gauss-Seidel", hist_g))
         for k, dk, r in hist],
        note=(
            "> 增量序列每步大致乘以 $\\rho(B)$：Jacobi 约 ×0.10、G-S 约 ×0.01，"
            "与 $\\rho(B_J)=0.1047$、$\\rho(B_{GS})=0.00965$ 吻合。\n"
            "> 报告表格只写最终迭代次数；本表用于 3.4 的收敛性分析。"
        ),
        float_fmt=None,
    )

    # ---------------- 谱半径与实测收敛因子 ----------------
    write_table(
        2,
        "btex-spectral",
        ["数值方法", "$\\Vert B\\Vert_\\infty$", "$\\rho(B)$", "迭代次数 $n$", "实测平均收敛因子"],
        [
            [
                "Jacobi 迭代法",
                f"{np.abs(BJ).sum(axis=1).max():.6f}",
                f"{rho_j:.6f}",
                n_j,
                f"{(hist_j[-1][1] / hist_j[0][1]) ** (1 / max(n_j - 1, 1)):.4f}",
            ],
            [
                "Gauss-Seidel 迭代法",
                f"{np.abs(BGS).sum(axis=1).max():.6f}",
                f"{rho_g:.6f}",
                n_g,
                f"{(hist_g[-1][1] / hist_g[0][1]) ** (1 / max(n_g - 1, 1)):.4f}",
            ],
        ],
        note=(
            "> 判定迭代是否终止：$\\Vert B\\Vert<1$（充分条件）或 $\\rho(B)<1$（充要条件）都保证收敛；"
            "本题交换行后 $A$ 严格对角占优，故两法必收敛，$\\rho$ 越小收敛越快。\n"
            "> $\\rho(B_{GS})\\approx\\rho(B_J)^2$，这正是 G-S 步数约为 Jacobi 一半的原因。"
        ),
        float_fmt=None,
    )

    # ---------------- 误差–迭代曲线 ----------------
    fig, ax = plt.subplots(figsize=(7.8, 4.8))

    def err_curve(xs, x_star, floor=1e-18):
        """逐次迭代的 ‖x_k − x*‖_∞（对分量取最大值，故是 1D 序列）。"""
        e = np.abs(np.array(xs) - x_star).max(axis=1)
        return np.maximum(e, floor)

    # 逐次迭代的解序列用于计算 ‖x_k − x*‖_∞
    def solve_path(method: str):
        x = np.zeros_like(B)
        xs = [x.copy()]
        if method == "jacobi":
            d, R = np.diag(A).copy(), A - np.diag(np.diag(A))
            for _ in range(max(n_j, n_g)):
                x = (B - R @ x) / d
                xs.append(x.copy())
        else:
            for _ in range(max(n_j, n_g)):
                xo = x.copy()
                for i in range(len(B)):
                    x[i] = (B[i] - A[i, :i] @ x[:i] - A[i, i + 1:] @ xo[i + 1:]) / A[i, i]
                xs.append(x.copy())
        return np.array(xs)

    path_j, path_g = solve_path("jacobi"), solve_path("gauss_seidel")
    path_j, path_g = path_j[: n_j + 1], path_g[: n_g + 1]  # 画到各自的终止步为止
    ax.semilogy(np.arange(len(path_j)), err_curve(path_j, x_star), "o-", ms=4, lw=1.4, color=BLUE,
                label=f"Jacobi  (n={n_j}, $\\rho(B)$={rho_j:.4f})")
    ax.semilogy(np.arange(len(path_g)), err_curve(path_g, x_star), "s-", ms=4, lw=1.4, color=RED,
                label=f"Gauss-Seidel  (n={n_g}, $\\rho(B)$={rho_g:.4f})")
    kk_j = np.arange(1, len(path_j))
    kk_g = np.arange(1, len(path_g))
    ax.semilogy(kk_j, err_curve(path_j, x_star)[0] * rho_j**kk_j, "--", lw=1.0, color=GRAY,
                label=r"reference $\rho(B_J)^k$")
    ax.semilogy(kk_g, err_curve(path_g, x_star)[0] * rho_g**kk_g, ":", lw=1.0, color=GRAY,
                label=r"reference $\rho(B_{GS})^k$")
    ax.axhline(EPS, color=GRAY, ls="-.", lw=0.9, alpha=0.8)
    ax.text(0.4, EPS * 1.4, r"$\varepsilon=10^{-6}$", fontsize=8, color=GRAY)

    ax.set_xlabel("iteration  $k$")
    ax.set_ylabel(r"$\Vert x^{(k)}-x^\ast\Vert_\infty$")
    ax.set_title("Experiment 2.3.3: convergence of Jacobi vs. Gauss-Seidel", fontsize=10.5)
    ax.grid(True, which="both", ls=":", lw=0.6, alpha=0.6)
    ax.legend(fontsize=8, loc="lower left", framealpha=0.95)
    fig.tight_layout()
    save(fig, 2, "btex-convergence")

    print("solution (Jacobi)     :", fmt_vec(x_j), " n =", n_j, " converged:", ok_j)
    print("solution (Gauss-Seidel):", fmt_vec(x_g), " n =", n_g, " converged:", ok_g)
    print("direct solve          :", fmt_vec(x_star))
    print(f"rho(B_J) = {rho_j:.6f}   rho(B_GS) = {rho_g:.6f}")
    print("diag after row swap:", np.diag(A))
    print("diag of raw A      :", np.diag(A_RAW), "  <- a22 = 0，必须先换行")


if __name__ == "__main__":
    main()
