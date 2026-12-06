"""实验四 3.2 程序流程图（三栏并排）：显式 Euler / 隐式 Euler / 4 级 4 阶 RK。

  (a) 显式 Euler：X_{k+1} = X_k + h f(X_k)，只用旧值，不需要解方程；
  (b) 隐式 Euler：X_{k+1} = X_k + h f(X_{k+1})，每步要解 (I-hA)X_{k+1} = X_k + hb（2x2 方程组）；
  (c) RK4：四段斜率加权，一步算到四阶精度。

三栏共用同一套外层结构：初始化 → 单步推进 → 判定是否到达 t=T → 回边（k←k+1）或输出，
差别集中在中部的推进框里（用不同底色标出）。

产物：output/exp4/flowcharts.{svg,png}
绘制细节见 simulation/flowchart_kit.py。
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))  # → simulation/

import matplotlib.pyplot as plt  # noqa: E402

from common import save  # noqa: E402
from flowchart_kit import panel  # noqa: E402

HEAD = {"kind": "in", "h": 1.15,
        "text": "输入 $A,b,c$、$X_0=\\mathbf{0}$\n步长 $h$，终点 $T=3$"}
INIT = {"kind": "proc", "h": 1.00, "text": "$k\\leftarrow 0$，$t\\leftarrow 0$"}
STOP = {"kind": "if", "text": "$t\\geq T$ ?", "label": "是"}
OUT = {"kind": "out", "h": 1.05, "text": "输出 $X_k$ 与 $y=cX_k$"}

EXPLICIT = dict(
    title="（a）显式 Euler 方法",
    spine=[
        {"kind": "start", "text": "开始"},
        HEAD,
        INIT,
        {"kind": "proc", "w": 5.0, "h": 1.85, "fs": 8.4, "ls": 1.8, "fc": "#eff4fb",
         "text": "$X_{k+1}=X_k+h\\,(AX_k+b)$\n（只用旧值，无需解方程）"},
        STOP,
        OUT,
    ],
    sides=[
        {"row": 4, "kind": "proc", "h": 1.10, "text": "$k\\leftarrow k+1$\n$t\\leftarrow t+h$",
         "label": "否", "back": True, "fs": 8.6},
    ],
    back_target=3,
)

IMPLICIT = dict(
    title="（b）隐式 Euler 方法",
    spine=[
        {"kind": "start", "text": "开始"},
        HEAD,
        INIT,
        {"kind": "proc", "w": 5.0, "h": 2.30, "fs": 8.2, "ls": 1.9, "fc": "#fbeeee",
         "text": "解 2x2 线性方程组：\n$(I-hA)\\,X_{k+1}=X_k+h\\,b$\n"
                 "$X_{k+1}=(I-hA)^{-1}(X_k+hb)$"},
        STOP,
        OUT,
    ],
    sides=[
        {"row": 4, "kind": "proc", "h": 1.10, "text": "$k\\leftarrow k+1$\n$t\\leftarrow t+h$",
         "label": "否", "back": True, "fs": 8.6},
    ],
    back_target=3,
)

RK4 = dict(
    title="（c）4 级 4 阶 Runge-Kutta",
    spine=[
        {"kind": "start", "text": "开始"},
        HEAD,
        INIT,
        {"kind": "proc", "w": 5.3, "h": 3.10, "fs": 7.8, "ls": 1.8, "fc": "#f0f8f1",
         "text": "四段斜率（$f(Z)=AZ+b$）：\n"
                 "$k_1=f(X_k)$，$k_2=f(X_k+\\frac{h}{2}k_1)$\n"
                 "$k_3=f(X_k+\\frac{h}{2}k_2)$，$k_4=f(X_k+h k_3)$\n"
                 "$X_{k+1}=X_k+\\frac{h}{6}(k_1+2k_2+2k_3+k_4)$"},
        STOP,
        OUT,
    ],
    sides=[
        {"row": 4, "kind": "proc", "h": 1.10, "text": "$k\\leftarrow k+1$\n$t\\leftarrow t+h$",
         "label": "否", "back": True, "fs": 8.6},
    ],
    back_target=3,
)


def main() -> None:
    fig, axes = plt.subplots(1, 3, figsize=(14.4, 7.8))
    for ax, spec in zip(axes, (EXPLICIT, IMPLICIT, RK4)):
        panel(ax, spec, back_label="返回推进")
    fig.subplots_adjust(left=0.01, right=0.995, top=0.95, bottom=0.01, wspace=0.03)
    save(fig, 4, "flowcharts")


if __name__ == "__main__":
    main()
