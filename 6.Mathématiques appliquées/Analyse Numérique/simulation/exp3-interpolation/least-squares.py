"""实验三 3.2：低碳钢拉伸数据 (s, F) 的多项式最小二乘拟合（1、2、3、5 次）。

数据：36 组，s 为拉伸程度 (mm)，F 为力 (N)；s 在 1–3 与 3.5–6 段为 0.5 间隔，之后为 1 间隔。
要求：1/2/3/5 次多项式拟合，每张图含散点、拟合曲线、次数与系数、R²（或残差平方和）；
      另出一张残差图说明"高次全局多项式追不上颈缩段的力学行为"。

方法：np.polyfit(x, y, deg)（内部做 SVD/缩放，法方程病态时比手算正规方程稳）；
指标：SSE = Σ(F_i − p(s_i))²，R² = 1 − SSE/SST，SST = Σ(F_i − F̄)²。

产物（output/exp3/）：
  fit-degrees.{svg,png}   2x2 四张拟合图
  fit-residuals.{svg,png} 四种次数的残差对比
  fit-coeffs.txt          降幂系数（6 位有效数字）与全部指标
  fit-summary.{csv,md}    次数 / SSE / R² / 最大残差 汇总表（可直接贴报告）
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import numpy as np  # noqa: E402
import matplotlib.pyplot as plt  # noqa: E402

from common import BLUE, GRAY, GREEN, RED, out_dir, poly_tex, save, write_table  # noqa: E402

# 报告表格里的 36 组 (s / mm, F / N)，逐行照抄，避免漏行
PAIRS = [
    (1, 10838), (2, 19123), (3, 28447.08), (3.5, 25946.35), (4, 25859.64), (4.5, 25895.24),
    (5, 25136.25), (5.5, 25346.2), (6, 24831.84), (7, 27896.14), (8, 29234.71), (9, 30859.45),
    (10, 31741.14), (11, 32045.36), (12, 32896.63), (13, 33748.65), (14, 33956.47), (15, 34029.52),
    (16, 34212.66), (17, 34512.21), (18, 34895.63), (19, 34984.63), (20, 35213.34), (21, 35489.47),
    (22, 35669.21), (23, 35675.14), (24, 35702.36), (25, 35711.92), (26, 35714.12), (27, 35701.25),
    (28, 35641.84), (29, 35148.15), (30, 34214.36), (31, 33021.15), (32, 30541.65), (33, 27584.31),
]
DEGREES = (1, 2, 3, 5)


def main() -> None:
    s = np.array([p[0] for p in PAIRS], float)
    f = np.array([p[1] for p in PAIRS], float)
    assert len(s) == 36, f"报告有 36 组数据，当前 {len(s)} 组"
    sst = float(((f - f.mean()) ** 2).sum())

    coefs, stats = {}, {}
    for deg in DEGREES:
        c = np.polyfit(s, f, deg)
        res = f - np.polyval(c, s)
        sse = float((res ** 2).sum())
        coefs[deg] = c
        stats[deg] = dict(sse=sse, r2=1 - sse / sst, maxres=float(np.abs(res).max()),
                          rmse=float(np.sqrt(sse / len(s))), res=res)

    # ---------------- 2x2 拟合图 ----------------
    fig, axes = plt.subplots(2, 2, figsize=(11.4, 8.6))
    sg = np.linspace(s.min() - 0.5, s.max() + 0.5, 400)
    for ax, deg in zip(axes.ravel(), DEGREES):
        st = stats[deg]
        ax.plot(s, f, "o", ms=4.5, mfc="white", mec="black", mew=1.1, label="data", zorder=3)
        ax.plot(sg, np.polyval(coefs[deg], sg), "-", lw=1.8, color=BLUE,
                label=f"deg {deg} fit")
        ax.set_title(
            f"degree {deg}:  $R^2$={st['r2']:.4f},  SSE={st['sse']:.3e}\n"
            f"$p(s)={poly_tex(coefs[deg], 's', 3)}$",
            fontsize=8.8, linespacing=1.7,
        )
        ax.set_xlabel("elongation  $s$  / mm")
        ax.set_ylabel("force  $F$  / N")
        ax.grid(True, ls=":", lw=0.6, alpha=0.6)
        ax.legend(fontsize=7.5, loc="lower right")
    fig.suptitle("Experiment 3.2: polynomial least-squares fits of low-carbon steel", fontsize=11)
    fig.tight_layout(rect=(0, 0, 1, 0.96))
    save(fig, 3, "fit-degrees")

    # ---------------- 残差图 ----------------
    fig, ax = plt.subplots(figsize=(7.8, 4.6))
    for deg, color, marker in zip(DEGREES, (BLUE, GREEN, RED, "#7a4fbf"), ("o", "s", "^", "d")):
        ax.plot(s, stats[deg]["res"], marker + "-", ms=4, lw=1.0, color=color, alpha=0.85,
                label=f"deg {deg}  (SSE={stats[deg]['sse']:.2e})")
    ax.axhline(0, color="black", lw=0.9)
    ax.set_xlabel("elongation  $s$  / mm")
    ax.set_ylabel("residual  $F-p(s)$  / N")
    ax.set_title("Experiment 3.2: residuals of the four fits", fontsize=10.5)
    ax.grid(True, ls=":", lw=0.6, alpha=0.6)
    ax.legend(fontsize=8, ncol=2)
    fig.tight_layout()
    save(fig, 3, "fit-residuals")

    # ---------------- 系数与指标 ----------------
    lines = [
        "实验三 3.2  低碳钢拉伸 36 组数据的多项式最小二乘拟合",
        "自变量：s = 拉伸程度 (mm)，因变量：F = 力 (N)",
        "拟合方式：np.polyfit(s, F, deg)；系数按降幂排列；SSE = Σ(F-p(s))^2，R2 = 1 - SSE/SST。",
        "=" * 78,
        "",
    ]
    for deg in DEGREES:
        st = stats[deg]
        lines += [
            f"[{deg} 次]  SSE = {st['sse']:.6e},  R^2 = {st['r2']:.6f},  "
            f"最大残差 = {st['maxres']:.2f} N,  RMSE = {st['rmse']:.2f} N",
            "  系数（降幂）：" + ", ".join(f"{v:+.6e}" for v in coefs[deg]),
            f"  LaTeX: $p(s) = {poly_tex(coefs[deg], 's', 6)}$",
            "",
        ]
    path = out_dir(3) / "fit-coeffs.txt"
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))

    # ---------------- 汇总表 ----------------
    write_table(
        3,
        "fit-summary",
        ["拟合次数", "残差平方和 SSE", "$R^2$", "最大残差 / N", "RMSE / N"],
        [[deg, f"{stats[deg]['sse']:.4e}", f"{stats[deg]['r2']:.4f}",
          f"{stats[deg]['maxres']:.1f}", f"{stats[deg]['rmse']:.1f}"] for deg in DEGREES],
        note=(
            "> $R^2$ 从 1 次的 0.46 升到 5 次的 0.91，但 3 次到 5 次提升有限，"
            "说明整体形状主要由 2 次项决定，高次项只是在补偿颈缩段的局部弯曲。\n"
            "> 残差图 `fit-residuals.png`：1 次直线在 $s=1$ 处偏低 $1.45\\times10^{4}$ N、"
            "$s=33$ 处偏低 $9.9\\times10^{3}$ N；5 次拟合最好，但最大残差仍有 "
            "$6.4\\times10^{3}$ N（出现在 $s=3$ 的初始段）。"
            "弹性段、屈服平台、颈缩段三段用一条全局多项式贴不平。"
        ),
        float_fmt=None,
    )


if __name__ == "__main__":
    main()
