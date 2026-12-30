"""实验四 3.3：状态方程 Xdot = AX + bu, y = cX, X(0)=0 的三种数值解法。

    A = [[0, 1], [-wn^2, -2*xi*wn]],  b = (0, 1)^T,  c = (wn^2, 0),  u(t) = 1
    wn = 10 rad/s, xi in {0.2, 0.5, 0.707, 0.9}, t in [0, 3], h in {1, 0.5, 0.25}

三种方法（f(X) = AX + b）：
    显式 Euler：X_{k+1} = X_k + h f(X_k)
    隐式 Euler：X_{k+1} = X_k + h f(X_{k+1})  ⇒  (I - hA) X_{k+1} = X_k + h b（每步解一个 2x2 方程组）
    RK4：        X_{k+1} = X_k + h/6 (k1 + 2k2 + 2k3 + k4)

精确解（用于对照）：
    wd = wn*sqrt(1-xi^2),  y(t) = 1 - e^{-xi*wn*t}(cos wd t + xi*wn/wd sin wd t)
    X1 = y/wn^2,  X2 = e^{-xi*wn*t} sin(wd t)/wd

本实验真正的考点是**稳定性**：lambda = -xi*wn ± i*wn*sqrt(1-xi^2)，|lambda| = wn = 10，
故 h|lambda| = 10 / 5 / 2.5（h = 1 / 0.5 / 0.25）：
    显式 Euler 稳定域 |1+h lambda|<1，本题等价于 h<0.04 → 三档全部发散；
    RK4 稳定域 |R(h lambda)|<1，沿本题 lambda 方向边界约 h≈0.294（h|lambda|≈2.94）→ 只有 h=0.25 稳定；
    隐式 Euler 无条件稳定（A-稳定）    → 三档都收敛，误差是纯截断误差。

产物（output/exp4/）：
  y3-table.{csv,md}      报告 3.3 那张 7 列表（xi=0.2）
  y3-detail.{csv,md}     4 个阻尼比 × 3 方法 × 3 步长的完整 y(3) 与误差
  stability.{csv,md}     h|lambda| 与稳定性判定
  state-curves.{svg,png} 4 个 xi 的 X1、X2 曲线（数值 vs 精确）
  output-curves.{svg,png} 三种方法 × 三个步长的 y(t) 对比（含精确解）
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import numpy as np  # noqa: E402
import matplotlib.pyplot as plt  # noqa: E402

from common import BLUE, GRAY, GREEN, RED, save, write_table  # noqa: E402

WN = 10.0
T_END = 3.0
XIS = (0.2, 0.5, 0.707, 0.9)
HS = (1.0, 0.5, 0.25)
MAIN_XI = 0.2          # 报告表格没写 xi，取 0.2（有超调，最能看出差别）


def system(xi: float):
    A = np.array([[0.0, 1.0], [-WN**2, -2 * xi * WN]])
    b = np.array([0.0, 1.0])
    c = np.array([WN**2, 0.0])
    return A, b, c


def exact(xi: float, t):
    """精确解：返回 (X1, X2, y)。"""
    t = np.asarray(t, dtype=float)
    wd = WN * np.sqrt(1 - xi**2)
    sigma = xi * WN
    e = np.exp(-sigma * t)
    y = 1 - e * (np.cos(wd * t) + sigma / wd * np.sin(wd * t))
    X1 = y / WN**2
    X2 = e * np.sin(wd * t) / wd
    return X1, X2, y


def integrate(method: str, xi: float, h: float):
    """返回 (时间序列, 状态轨迹 (N+1)x2)。"""
    A, b, c = system(xi)
    n = int(round(T_END / h))
    X = np.zeros(2)
    ts, xs = [0.0], [X.copy()]
    I = np.eye(2)
    for k in range(n):
        if method == "explicit":
            X = X + h * (A @ X + b)
        elif method == "implicit":
            X = np.linalg.solve(I - h * A, X + h * b)
        elif method == "rk4":
            f = lambda Z: A @ Z + b  # noqa: E731
            k1 = f(X)
            k2 = f(X + 0.5 * h * k1)
            k3 = f(X + 0.5 * h * k2)
            k4 = f(X + h * k3)
            X = X + h / 6.0 * (k1 + 2 * k2 + 2 * k3 + k4)
        else:
            raise ValueError(method)
        ts.append((k + 1) * h)
        xs.append(X.copy())
    return np.array(ts), np.array(xs)


def y_of(xi: float, xs: np.ndarray) -> np.ndarray:
    _, _, c = system(xi)
    return xs @ c


def fmt(v: float) -> str:
    """正常量级用 6 位小数，爆炸值用科学计数法（否则表格里一长串数字没有信息量）。"""
    return f"{v:.6f}" if 1e-3 <= abs(v) <= 1e4 else f"{v:.3e}"


def main() -> None:
    exact_y3 = {xi: float(exact(xi, T_END)[2]) for xi in XIS}

    # ---- 全部组合 ----
    table = {}   # (xi, method, h) -> y(3)
    for xi in XIS:
        for method in ("explicit", "implicit", "rk4"):
            for h in HS:
                ts, xs = integrate(method, xi, h)
                table[(xi, method, h)] = float(y_of(xi, xs)[-1])

    names = {"explicit": "显式 Euler 方法", "implicit": "隐式 Euler 方法",
             "rk4": "4 级 4 阶 Runge-Kutta 公式"}

    # ---- 主表：列头与报告 3.3 逐字一致 ----
    # 显式 Euler 的放大因子直接从特征值算，别手写（曾经把 h=0.25 的 2.50 写成 2.93）
    amp = [float(np.abs(1 + h * np.linalg.eigvals(system(MAIN_XI)[0])).max()) for h in HS]
    rows = []
    for method in ("explicit", "implicit", "rk4"):
        row = [names[method]]
        for h in HS:
            row += [f"{h:g}", fmt(table[(MAIN_XI, method, h)])]
        rows.append(row)
    write_table(
        4,
        "y3-table",
        ["数值方法", "步长 $h$", "$y(3)$", "步长 $h$", "$y(3)$", "步长 $h$", "$y(3)$"],
        rows,
        note=(
            f"> 表中 $y(3)$ 对应 $\\xi={MAIN_XI}$（报告未注明阻尼比，本实验默认取 0.2；"
            "其余 3 个 $\\xi$ 见 `y3-detail`）。\n"
            f"> 精确解 $y(3)={exact_y3[MAIN_XI]:.6f}$。$\\omega_n=10$，故 $h|\\lambda|=$"
            " $10/5/2.5$（$h=1/0.5/0.25$）：显式 Euler 三档全部发散"
            f"（放大因子 $|1+h\\lambda|$ 分别为 {amp[0]:.2f}、{amp[1]:.2f}、{amp[2]:.2f}，都大于 1），"
            "RK4 只有 $h=0.25$ 可用，隐式 Euler 三档都收敛。"
        ),
        float_fmt=None,
    )

    # ---- 完整明细（4 个 xi） ----
    detail = []
    for xi in XIS:
        for method in ("explicit", "implicit", "rk4"):
            for h in HS:
                v = table[(xi, method, h)]
                detail.append([f"{xi:g}", names[method], f"{h:g}", fmt(v),
                               f"{abs(v - exact_y3[xi]):.3e}"])
    write_table(
        4,
        "y3-detail",
        ["阻尼比 $\\xi$", "数值方法", "步长 $h$", "$y(3)$", "$|y(3)-y_{exact}(3)|$"],
        detail,
        note=(
            "> 误差一列只在稳定时才有意义：发散档的"
            "误差等于爆炸值本身（$10^{2}$–$10^{7}$ 量级）。\n"
            "> 值得写进分析的一点：$h=0.25$ 时 RK4 的误差 $1.53\\times10^{-3}$ 与一阶的隐式 "
            "Euler $1.54\\times10^{-3}$ 几乎相同。原因是 $h|\\lambda|=2.5$ 时 RK4 对振荡模态的放大因子 "
            "$|R(h\\lambda)|\\approx0.345$ 远小于精确放大因子 $e^{-0.5}\\approx0.607$，数值阻尼过强，"
            "把 $t=3$ 处约 $1.5\\times10^{-3}$ 的衰减振荡尾项压掉了，四阶优势还没兑现。"
        ),
        float_fmt=None,
    )

    # ---- 稳定性表 ----
    stab = []
    for method, domain in (("explicit", "$|1+h\\lambda|<1$（本题 $h<0.04$）"),
                           ("implicit", "无条件稳定（A-稳定）"),
                           ("rk4", "$|R(h\\lambda)|<1$（本题 $h\\lesssim0.294$）")):
        row = [names[method], domain]
        for h in HS:
            v = table[(MAIN_XI, method, h)]
            ok = abs(v) < 10 and abs(v - exact_y3[MAIN_XI]) < 1.0
            row.append(("稳定" if ok else "发散") + f"（$y(3)$={fmt(v)}）")
        stab.append(row)
    write_table(
        4,
        "stability",
        ["数值方法", "绝对稳定域", "$h=1$（$h|\\lambda|=10$）", "$h=0.5$（5）", "$h=0.25$（2.5）"],
        stab,
        note=(
            "> 判定用实际算出来的 $y(3)$：$|y(3)|$ 远超真值即发散。"
            "$\\xi=0.2$，特征值 $-2\\pm9.798j$，模长恒为 $\\omega_n=10$，与 $\\xi$ 无关，"
            "所以这张表对 4 个阻尼比都成立。"
        ),
        float_fmt=None,
    )

    # ---- 状态曲线：4 个 xi，各一条 X1、X2（数值 vs 精确） ----
    fig, axes = plt.subplots(2, 2, figsize=(11.0, 7.4))
    tt = np.linspace(0, T_END, 400)
    for ax, xi in zip(axes.ravel(), XIS):
        X1e, X2e, _ = exact(xi, tt)
        ts, xs = integrate("rk4", xi, 0.05)
        X1n, X2n = xs[:, 0], xs[:, 1]
        ax.plot(tt, X1e, "-", lw=1.6, color=BLUE, label="exact $X_1$")
        ax.plot(ts, X1n, "--", lw=1.2, color=BLUE, alpha=0.8, label="RK4 $X_1$ (h=0.05)")
        ax.plot(tt, X2e, "-", lw=1.6, color=RED, label="exact $X_2$")
        ax.plot(ts, X2n, "--", lw=1.2, color=RED, alpha=0.8, label="RK4 $X_2$ (h=0.05)")
        X1g, X2g, _ = exact(xi, ts)  # 在数值网格上比，避免插值
        dev = max(np.abs(X1n - X1g).max(), np.abs(X2n - X2g).max())
        ax.text(0.97, 0.62, f"max|RK4-exact| = {dev:.1e}\n(curves coincide)", transform=ax.transAxes,
                fontsize=7, ha="right", va="top", color=GRAY)
        ax.set_title(f"$\\xi$ = {xi}", fontsize=10)
        ax.set_xlabel("time  $t$  / s")
        ax.set_ylabel("state  $X_1,\\ X_2$")
        ax.grid(True, ls=":", lw=0.6, alpha=0.6)
        ax.legend(fontsize=7, loc="upper left")
    fig.suptitle("Experiment 4.3.3: state responses for four damping ratios", fontsize=11)
    fig.tight_layout(rect=(0, 0, 1, 0.96))
    save(fig, 4, "state-curves")

    # ---- 输出曲线：三种方法 × 三个步长 ----
    def tag(method: str, h: float) -> str:
        """图例文字：把发散档标出来（否则曲线冲出图框，读者不知道发生了什么）。"""
        v = table[(MAIN_XI, method, h)]
        return f"h={h:g}" + ("  (diverges)" if abs(v) > 10 else "")

    fig, axes = plt.subplots(2, 2, figsize=(11.0, 7.4))
    for ax, method, title, mk_list in zip(
        axes.ravel()[:3],
        ("explicit", "implicit", "rk4"),
        ("(a) explicit Euler", "(b) implicit Euler", "(c) RK4"),
        (("-", "--", ":"),) * 3,
    ):
        for h, mk in zip(HS, mk_list):
            ts, xs = integrate(method, MAIN_XI, h)
            ax.plot(ts, y_of(MAIN_XI, xs), mk, lw=1.5, label=tag(method, h))
        ax.set_title(title, fontsize=10)
    ax = axes[1, 1]
    ax.plot(tt, exact(MAIN_XI, tt)[2], "-", lw=2.2, color="black", label="exact")
    for method, color in (("implicit", RED), ("rk4", GREEN)):
        ts, xs = integrate(method, MAIN_XI, 0.25)
        ax.plot(ts, y_of(MAIN_XI, xs), "--", lw=1.4, color=color,
                label="implicit Euler" if method == "implicit" else "RK4")
    ax.text(0.97, 0.05, "explicit Euler diverges at h=0.25\n($|y(3)|\\approx5.3\\times10^{4}$), not shown",
            transform=ax.transAxes, fontsize=7, ha="right", va="bottom", color=BLUE)
    ax.set_title(f"(d) stable methods, h=0.25 ($\\xi$={MAIN_XI})", fontsize=10)
    for ax in axes.ravel():
        ax.set_xlabel("time  $t$  / s")
        ax.set_ylabel("output  $y$")
        ax.grid(True, ls=":", lw=0.6, alpha=0.6)
        # 线性轴 + 固定窗高：发散档直接冲出图框（"发散"已写进图例），精确解与响应细节保持可读；
        # 若改 symlog，为了容下 1e4~1e7 的爆炸值，y≈1 的整段响应会被压成一条线。
        ax.set_ylim(-2.5, 3.5)
        ax.axhline(1.0, color=GRAY, ls=":", lw=0.8)
        ax.legend(fontsize=7, loc="upper left")
    fig.suptitle("Experiment 4.3.3: output $y(t)$ — method and step-size comparison", fontsize=11)
    fig.tight_layout(rect=(0, 0, 1, 0.96))
    save(fig, 4, "output-curves")

    # ---- 自检：细步长 RK4 与精确解的一致性 ----
    ts, xs = integrate("rk4", 0.5, 1e-3)
    X1e, X2e, _ = exact(0.5, ts)
    print("exact y(3):", {xi: f"{v:.6f}" for xi, v in exact_y3.items()})
    print("RK4 h=1e-3 与精确解的最大偏差：X1 %.2e, X2 %.2e"
          % (np.abs(xs[:, 0] - X1e).max(), np.abs(xs[:, 1] - X2e).max()))
    print("h|lambda| =", [f"{h * WN:g}" for h in HS])


if __name__ == "__main__":
    main()
