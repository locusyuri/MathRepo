"""实验三 3.1：共晶陶瓷 Al2O3/YAG:Ce3+ 强度–应变数据的 Lagrange 与三次样条插值。

数据（每个温度 5 组，按 i 一一配对，再按应变升序重排 —— 插值要求节点递增）：
    298 K ：强度 314,329,341,360,372 MPa；应变 0.734,0.738,0.747,0.755,0.768 %
    1073 K：强度 308,331,320,357,365 MPa；应变 0.692,0.778,0.745,0.967,0.969 %
    1273 K：强度 261,332,335,365,378 MPa；应变 0.653,0.796,0.703,0.724,0.841 %
自变量约定：x = 应变 (%)，y = 弯曲强度 (MPa)。

量纲处理：298 K 的 x 只在 [0.734, 0.768] 内，直接对 x 建 4 次多项式系数会到 1e8 量级，
故统一在中心化变量 t = (x - xbar)/h 上插值（xbar = 节点均值，h = 半跨度），
报告里给的多项式就按 t 写；脚本同时把"原始 x 下的系数"写进 coeffs 文件作为对照。
自然边界的三次样条在仿射变换下不变，故样条直接在 x 上构造（CubicSpline, bc_type="natural"）。

产物（output/exp3/）：
  lagrange-298.{svg,png}    lagrange-1073.{svg,png}    lagrange-1273.{svg,png}
  lagrange-coeffs.txt       3 个温度的多项式（t 变量与 x 变量两套）与样条分段系数
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import numpy as np  # noqa: E402
import matplotlib.pyplot as plt  # noqa: E402
from scipy.interpolate import CubicSpline  # noqa: E402

from common import BLUE, GRAY, RED, out_dir, poly_tex, save  # noqa: E402

# 每个温度：(弯曲强度 MPa, 应变 %) —— 按报告表格的列序一一配对
DATA = {
    298: ([314, 329, 341, 360, 372], [0.734, 0.738, 0.747, 0.755, 0.768]),
    1073: ([308, 331, 320, 357, 365], [0.692, 0.778, 0.745, 0.967, 0.969]),
    1273: ([261, 332, 335, 365, 378], [0.653, 0.796, 0.703, 0.724, 0.841]),
}


def load(T: int):
    """取出数据并按 x 升序排列（插值节点必须单调）。"""
    y, x = DATA[T]
    x, y = np.array(x, float), np.array(y, float)
    order = np.argsort(x)
    return x[order], y[order], order


def lagrange_coeffs(t: np.ndarray, y: np.ndarray) -> np.ndarray:
    """解 Vandermonde 方程得到 t 的幂次系数（与 Lagrange 基函数展开等价），降幂返回。"""
    V = np.vander(t, len(t), increasing=True)
    return np.linalg.solve(V, y)[::-1]


def lagrange_eval(t: np.ndarray, y: np.ndarray, tg: np.ndarray) -> np.ndarray:
    """按基函数形式逐点求和，避免高次系数在两端放大误差。"""
    out = np.zeros_like(tg)
    for i in range(len(t)):
        basis = np.ones_like(tg)
        for j in range(len(t)):
            if j != i:
                basis *= (tg - t[j]) / (t[i] - t[j])
        out += y[i] * basis
    return out


def main() -> None:
    lines = [
        "实验三 3.1  共晶陶瓷 Al2O3/YAG:Ce3+  强度–应变插值结果",
        "自变量：x = 应变 (%)，y = 弯曲强度 (MPa)",
        "中心化变量：t = (x - xbar) / h（xbar = 节点均值，h = 半跨度）；报告里的多项式按 t 给出。",
        "三次样条：自然边界（两端二阶导为 0），S_i(x) = d_i(x-x_i)^3 + c_i(x-x_i)^2 + b_i(x-x_i) + a_i。",
        "=" * 78,
        "",
    ]

    for T, (ystr, xstr) in DATA.items():
        x, y, order = load(T)
        t, xm, xh = (x - x.mean()) / (np.ptp(x) / 2), x.mean(), np.ptp(x) / 2
        c_t = lagrange_coeffs(t, y)                      # t 变量下的 4 次系数（降幂）
        c_x = np.polyfit(x, y, 4)                        # 原始 x 下（仅作对照，量级 1e8）
        spl = CubicSpline(x, y, bc_type="natural")

        # ---- 曲线上的对照 ----
        # 横向留 6% 余量：绝不能像 [min-0.02, max+0.02] 那样在 298 K（跨度仅 0.034）外推出去
        pad = 0.06 * (x.max() - x.min())
        xg = np.linspace(x.min() - pad, x.max() + pad, 400)
        tg = (xg - xm) / xh
        y_lag = lagrange_eval(t, y, tg)
        y_spl = spl(xg)
        err_node_lag = float(np.abs(lagrange_eval(t, y, t) - y).max())
        err_node_spl = float(np.abs(spl(x) - y).max())

        # ---- 作图 ----
        fig, ax = plt.subplots(figsize=(7.2, 4.8))
        ax.plot(xg, y_lag, "-", lw=1.8, color=BLUE, label="Lagrange ($P_4$, 5 nodes)")
        ax.plot(xg, y_spl, "--", lw=1.8, color=RED, label="cubic spline (natural)")
        ax.plot(x, y, "o", ms=7, mfc="white", mec="black", mew=1.4, label="data", zorder=3)

        # 数据空缺带（>2.5 倍中位间隔）标出来：高次插值在这里最容易失控
        gaps = np.diff(x)
        med = np.median(gaps)
        if gaps.max() > 2.5 * med:
            i = int(np.argmax(gaps))
            ax.axvspan(x[i], x[i + 1], color=GRAY, alpha=0.10, zorder=0)
            ax.text((x[i] + x[i + 1]) / 2, ax.get_ylim()[1], "data gap", fontsize=8,
                    ha="center", va="top", color=GRAY)

        ax.text(0.03, 0.97,
                "$t=(x-%.4f)/%.4f$\n$L(t)=%s$" % (xm, xh, poly_tex(c_t, "t", 3)),
                transform=ax.transAxes, fontsize=8.2, va="top", ha="left",
                bbox=dict(fc="white", ec=GRAY, lw=0.6, alpha=0.92))
        ax.set_xlabel("strain  $x$  / %")
        ax.set_ylabel("flexural strength  $y$  / MPa")
        ax.set_title(f"Experiment 3.1: interpolation at {T} K", fontsize=10.5)
        ax.grid(True, ls=":", lw=0.6, alpha=0.6)
        ax.legend(fontsize=8, loc="lower right")
        fig.tight_layout()
        save(fig, 3, f"lagrange-{T}")

        # ---- 文本结果 ----
        lines += [
            f"[{T} K]  xbar = {xm:.6f}, h = {xh:.6f}   →  t = (x - {xm:.6f}) / {xh:.6f}",
            f"  节点 (x, y)："
            + "  ".join(f"({a:.3f}, {b:.0f})" for a, b in zip(x, y)),
            f"  原始列序（未排序）的配对：应变 {xstr} ↔ 强度 {ystr}",
            "  Lagrange（4 次，过 5 点）：",
            f"    L(t) = {poly_tex(c_t, 't', 6)}",
            f"    LaTeX: $L(t) = {poly_tex(c_t, 't', 6)}$",
            f"  原始 x 下的系数（对照，量级 ~{np.abs(c_x).max():.2e}，故必须中心化）：",
            "    " + ", ".join(f"{v:.4e}" for v in c_x),
            "  三次样条（自然边界）各段系数，区间 [x_i, x_(i+1)]：",
        ]
        for i in range(len(x) - 1):
            d, c2, b, a = spl.c[:, i]
            lines.append(
                f"    [{x[i]:.3f}, {x[i+1]:.3f}]: d={d:+.6e}, c={c2:+.6e}, b={b:+.6e}, a={a:.4f}"
            )
        lines += [
            f"  节点校验：max|L(x_i)-y_i| = {err_node_lag:.2e}，max|S(x_i)-y_i| = {err_node_spl:.2e}",
            f"  曲线端点外插范围：x ∈ [{xg[0]:.4f}, {xg[-1]:.4f}]，"
            f"L 端点值 {y_lag[0]:.1f}/{y_lag[-1]:.1f}，样条端点值 {y_spl[0]:.1f}/{y_spl[-1]:.1f}",
            "",
        ]

    path = out_dir(3) / "lagrange-coeffs.txt"
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))
    print("written:", path)


if __name__ == "__main__":
    main()
