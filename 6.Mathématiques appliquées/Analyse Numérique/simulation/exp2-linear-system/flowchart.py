"""实验二 3.2 程序流程图：Jacobi 迭代法与 Gauss-Seidel 迭代法并排。

两栏等高，唯一的实质差别画在中间那个处理框里：
  (a) Jacobi：用**旧**向量 x 整体算出新向量 y，最后一次性赋值 x ← y；
  (b) Gauss-Seidel：按分量 i=1..n **就地**更新，j<i 的分量已用新值、j>i 仍用旧值。
两者共用同一套停止准则 ‖x^(k+1) − x^k‖_∞ < ε 与最大迭代数保护。

产物：output/exp2/flowcharts.{svg,png}
绘制细节见 simulation/flowchart_kit.py。
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import matplotlib.pyplot as plt  # noqa: E402

from common import save  # noqa: E402
from flowchart_kit import panel  # noqa: E402

HEAD = {"kind": "in", "h": 1.30,
        "text": "输入 $A,b$，初值 $x^{(0)}=\\mathbf{0}$\n"
                "精度 $\\varepsilon=10^{-6}$，最大迭代数 $N$"}

JACOBI = dict(
    title="（a）Jacobi 迭代法",
    spine=[
        {"kind": "start", "text": "开始"},
        HEAD,
        {"kind": "proc", "h": 1.05, "text": "$k\\leftarrow 0$，$x\\leftarrow x^{(0)}$"},
        {
            "kind": "proc",
            "w": 4.90,
            "h": 2.20,
            "fs": 8.6,
            "ls": 1.8,
            "fc": "#eff4fb",
            "text": "用旧向量 $x$ 整体算出新向量 $y$\n"
                    "$y_i=\\left(b_i-\\sum_{j\\neq i}a_{ij}x_j\\right)/a_{ii}$\n"
                    "（每个 $y_i$ 都只用 $x$ 的旧值）",
        },
        {"kind": "if", "text": "$\\Vert y-x\\Vert_\\infty<\\varepsilon$ ?", "label": "否"},
        {"kind": "if", "text": "$k\\geq N$ ?", "label": "否"},
        {"kind": "proc", "h": 1.05, "text": "$x\\leftarrow y$，$k\\leftarrow k+1$"},
    ],
    sides=[
        {"row": 4, "kind": "end", "text": "输出 $x^{(k+1)}=y$\n迭代次数 $n=k+1$", "label": "是"},
        {"row": 5, "kind": "end", "text": "未收敛\n输出 $x$ 并标注", "label": "是"},
    ],
    back_target=3,
)

GAUSS_SEIDEL = dict(
    title="（b）Gauss-Seidel 迭代法",
    spine=[
        {"kind": "start", "text": "开始"},
        HEAD,
        {"kind": "proc", "h": 1.05, "text": "$k\\leftarrow 0$，$x\\leftarrow x^{(0)}$"},
        {
            "kind": "proc",
            "w": 5.40,
            "h": 3.05,
            "fs": 8.2,
            "ls": 1.9,
            "fc": "#eef7f1",
            "text": "记 $\\overline{x}\\leftarrow x$（旧向量），再按 $i=1,\\dots,n$ 就地更新：\n"
                    "$j<i$ 用新值，$j>i$ 用旧值 $\\overline{x}_j$\n"
                    "$x_i=\\left(b_i-\\sum_{j<i}a_{ij}x_j-\\sum_{j>i}a_{ij}\\overline{x}_j\\right)/a_{ii}$",
        },
        {"kind": "if", "text": "$\\Vert x-\\overline{x}\\Vert_\\infty<\\varepsilon$ ?", "label": "否"},
        {"kind": "if", "text": "$k\\geq N$ ?", "label": "否"},
        {"kind": "proc", "h": 1.05, "text": "$k\\leftarrow k+1$"},
    ],
    sides=[
        {"row": 4, "kind": "end", "text": "输出 $x$\n迭代次数 $n=k+1$", "label": "是"},
        {"row": 5, "kind": "end", "text": "未收敛\n输出 $x$ 并标注", "label": "是"},
    ],
    back_target=3,
)


def main() -> None:
    fig, axes = plt.subplots(1, 2, figsize=(11.6, 8.4))
    for ax, spec in zip(axes, (JACOBI, GAUSS_SEIDEL)):
        panel(ax, spec)
    fig.subplots_adjust(left=0.01, right=0.99, top=0.95, bottom=0.01, wspace=0.03)
    save(fig, 2, "flowcharts")


if __name__ == "__main__":
    main()
