"""实验三程序流程图（三栏并排）：Lagrange 插值 / 三次样条 / 最小二乘拟合。

  (a) Lagrange：中心化变量 → 对每个求值点做双重循环累加基函数，回边回到累加步；
  (b) 三次样条：由二阶差商建三对角方程组解出 M_i，再逐区间构造分段三次，回边扫区间；
  (c) 最小二乘：构造 Vandermonde 与正规方程，解出系数后算 SSE / R²，回边换下一个次数。

产物：output/exp3/flowcharts.{svg,png}
绘制细节见 simulation/flowchart_kit.py。
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import matplotlib.pyplot as plt  # noqa: E402

from common import save  # noqa: E402
from flowchart_kit import panel  # noqa: E402

LAGRANGE = dict(
    title="（a）Lagrange 插值",
    spine=[
        {"kind": "start", "text": "开始"},
        {"kind": "in", "h": 1.15,
         "text": "输入节点 $(x_i,y_i)$，$i=0,\\dots,n$\n（本实验 $n=4$）与求值点集"},
        {"kind": "proc", "h": 1.40, "fs": 8.6,
         "text": "中心化 $t_i=(x_i-\\bar x)/h$\n（直接用 $x$ 系数会到 $10^{8}$ 量级）"},
        {"kind": "proc", "w": 5.3, "h": 2.45, "fs": 8.2, "ls": 1.9, "fc": "#f7f3ea",
         "text": "对当前求值点 $t$：\n"
                 "$l_i(t)=\\prod_{j\\neq i}\\frac{t-t_j}{t_i-t_j}$\n"
                 "$L(t)\\leftarrow\\sum_{i=0}^{n}y_i\\,l_i(t)$"},
        {"kind": "if", "text": "求值点已全部算完 ?", "label": "否"},
        {"kind": "out", "text": "输出 $L(t)$ 与\n多项式系数"},
    ],
    sides=[
        {"row": 4, "kind": "proc", "text": "取下一个求值点 $t$", "label": "是",
         "back": True, "fs": 8.6},
    ],
    back_target=3,
)

SPLINE = dict(
    title="（b）三次样条插值（自然边界）",
    spine=[
        {"kind": "start", "text": "开始"},
        {"kind": "in", "h": 1.15,
         "text": "输入节点 $(x_i,y_i)$，$i=0,\\dots,n$\n自然边界 $M_0=M_n=0$"},
        {"kind": "proc", "h": 1.40, "fs": 8.4,
         "text": "由二阶差商建三对角方程组\n解 $M_1,\\dots,M_{n-1}$（追赶法 $O(n)$）"},
        {"kind": "proc", "w": 5.3, "h": 2.30, "fs": 7.8, "ls": 1.9, "fc": "#eef3ea",
         "text": "构造区间 $[x_i,x_{i+1}]$ 上的三次段：\n"
                 "$S_i(x)=a_i+b_i(x-x_i)$\n"
                 "$\\quad\\;+c_i(x-x_i)^{2}+d_i(x-x_i)^{3}$"},
        {"kind": "if", "text": "还有下一个区间 ?", "label": "否"},
        {"kind": "out", "text": "输出分段多项式 $S(x)$"},
    ],
    sides=[
        {"row": 4, "kind": "proc", "text": "$i\\leftarrow i+1$", "label": "是", "back": True},
    ],
    back_target=3,
)

LEAST_SQUARES = dict(
    title="（c）多项式最小二乘拟合",
    spine=[
        {"kind": "start", "text": "开始"},
        {"kind": "in", "h": 1.15,
         "text": "输入 $(x_i,y_i)$，$i=1,\\dots,m$\n与待拟合次数 $d$"},
        {"kind": "proc", "h": 1.55, "fs": 8.4,
         "text": "构造 Vandermonde 矩阵 $V$\n与正规方程 $V^{T}V a=V^{T}y$"},
        {"kind": "proc", "h": 1.20, "fs": 8.6,
         "text": "解方程得系数 $a_0,\\dots,a_d$\n（或直接用 SVD 分解）"},
        {"kind": "proc", "h": 1.10, "fs": 8.6,
         "text": "计算残差平方和 SSE 与 $R^{2}$"},
        {"kind": "if", "text": "所有次数都试完 ?", "label": "否"},
        {"kind": "out", "text": "输出 $d$、系数、SSE、$R^{2}$"},
    ],
    sides=[
        {"row": 5, "kind": "proc", "text": "换下一个次数 $d$", "label": "是",
         "back": True, "fs": 8.6},
    ],
    back_target=2,
)


def main() -> None:
    fig, axes = plt.subplots(1, 3, figsize=(14.4, 8.2))
    for ax, spec in zip(axes, (LAGRANGE, SPLINE, LEAST_SQUARES)):
        panel(ax, spec, back_label="返回继续")
    fig.subplots_adjust(left=0.01, right=0.995, top=0.95, bottom=0.01, wspace=0.03)
    save(fig, 3, "flowcharts")


if __name__ == "__main__":
    main()
