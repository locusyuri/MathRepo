"""实验一程序流程图：3.1.1 的二分法与 Newton 法 + 3.2 的方程组 Newton。

割线法按指导老师要求删除，故 3.1.1 只剩两个面板（左右并排）：
  (a) 二分法     while (b-a)/2 >= ε，f(a)f(m) 定号更新
  (b) Newton 法  x_{k+1}=x_k-f/f'，|dx|<ε 终止，f'≈0 保护
另外单独一张 3.2 用的面板：
  (c) 非线性方程组 Newton  J*dX=-F，‖dX‖_inf<ε 终止

产物：output/exp1/flowcharts.{svg,png}          → 贴 3.1.1
      output/exp1/catenary-flowchart.{svg,png}  → 贴 3.2（可选附录）

每个面板都画齐：输入、判定菱形、更新框、循环回边（左侧蓝线）、终止输出。
绘制细节（节点类型、分支、回边）见 simulation/flowchart_kit.py。
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import matplotlib.pyplot as plt  # noqa: E402

from common import save  # noqa: E402
from flowchart_kit import panel  # noqa: E402

BISECT = dict(
    title="（a）二分法",
    spine=[
        {"kind": "start", "text": "开始"},
        {"kind": "in", "text": "输入 a, b 与精度 ε\n需 f(a)·f(b) < 0"},
        {"kind": "if", "text": "(b − a) / 2 ≥ ε ?", "label": "是"},
        {"kind": "proc", "text": "m ← (a + b) / 2\n计算 f(m)"},
        {"kind": "if", "text": "f(a)·f(m) < 0 ?", "label": "否"},
        {"kind": "proc", "text": "a ← m，f(a) ← f(m)"},
    ],
    sides=[
        {"row": 2, "kind": "end", "text": "输出 x = (a + b) / 2\n及迭代次数 n", "label": "否"},
        {"row": 4, "kind": "proc", "text": "b ← m，f(b) ← f(m)", "label": "是", "back": True},
    ],
    back_target=2,
)

NEWTON = dict(
    title="（b）Newton 法",
    spine=[
        {"kind": "start", "text": "开始"},
        {"kind": "in", "text": "输入初值 $x_0$ 与精度 $\\varepsilon$"},
        {"kind": "if", "text": "$f'(x_k) = 0$ ?", "label": "否"},
        {"kind": "proc", "text": "$x_{k+1}=x_k-f(x_k)/f'(x_k)$"},
        {"kind": "if", "text": "$|x_{k+1}-x_k|<\\varepsilon$ ?", "label": "否"},
        {"kind": "proc", "text": "$k\\leftarrow k+1$"},
    ],
    sides=[
        {"row": 2, "kind": "end", "text": "导数近零，迭代失败\n输出 $x_k$ 并标注", "label": "是"},
        {"row": 4, "kind": "end", "text": "输出 $x_{k+1}$\n与迭代次数 $n$", "label": "是"},
    ],
    back_target=2,
)

SYSTEM = dict(
    title="（c）非线性方程组 Newton 法（实验 3.2）",
    spine=[
        {"kind": "start", "text": "开始"},
        {"kind": "in", "text": "输入 $X_0=(x_0,y_0)^{T}$ 与 $\\varepsilon$"},
        {"kind": "proc", "text": "计算 $F(X_k)$ 与 Jacobian $J(X_k)$"},
        {"kind": "if", "text": "$\\det J(X_k)=0$ ?", "label": "否"},
        {"kind": "proc", "text": "解 $J\\,\\Delta X=-F(X_k)$\n$X_{k+1}\\leftarrow X_k+\\Delta X$"},
        {"kind": "if", "text": "$\\|\\Delta X\\|_\\infty<\\varepsilon$ ?", "label": "否"},
        {"kind": "proc", "text": "$k\\leftarrow k+1$"},
    ],
    sides=[
        {"row": 3, "kind": "end", "text": "$J$ 奇异，迭代失败", "label": "是"},
        {"row": 5, "kind": "end", "text": "输出 $X_{k+1}$\n与迭代次数 $n$", "label": "是"},
    ],
    back_target=2,
)


def main() -> None:
    # 3.1.1：二分法 + Newton 法左右并排
    fig, axes = plt.subplots(1, 2, figsize=(11.6, 7.6))
    for ax, spec in zip(axes, (BISECT, NEWTON)):
        panel(ax, spec)
    fig.subplots_adjust(left=0.01, right=0.99, top=0.945, bottom=0.01, wspace=0.03)
    save(fig, 1, "flowcharts")

    # 3.2：方程组 Newton 单独一张（可选附录）
    fig, ax = plt.subplots(figsize=(5.9, 8.6))
    panel(ax, SYSTEM)
    fig.subplots_adjust(left=0.01, right=0.99, top=0.955, bottom=0.01)
    save(fig, 1, "catenary-flowchart")


if __name__ == "__main__":
    main()
