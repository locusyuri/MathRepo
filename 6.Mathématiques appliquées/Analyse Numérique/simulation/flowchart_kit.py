"""流程图绘制工具箱：FancyBboxPatch + FancyArrowPatch 手绘竖向流程图。

被 exp1-nonlinear/flowchart.py 与 exp2-linear-system/flowchart.py 共用：

    import sys
    from pathlib import Path
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from flowchart_kit import panel

    panel(ax, dict(title="（a）二分法", spine=[...], sides=[...], back_target=2))

节点类型 ``kind``：
    start / end  圆角框（起止）
    in / out     浅灰方框（输入输出）
    proc         白方框（处理）
    if           菱形（判定）

``spine`` 是自上而下的主干节点列表，每个元素可带：
    text        框内文字（支持 $...$ 数学片段，可含 \\n 换行）
    label       本条节点指向下一节点箭头上的文字（如 "否"）
    h / fs      单独指定框高、字号
    fc          单独指定填充色（用来高亮关键步骤）
``sides`` 是挂在主干某一行的右侧分支框，元素可带：
    row / kind / text / fs / fc
    label       主干指向该分支的箭头文字（如 "是"）
    back        True 表示分支也要汇入左侧回边总线
``back_target`` 是回边箭头指向的主干行号；``back_label`` 是回边旁边的文字。

画布坐标约定：xlim = 0..11.2，主干列 x = 3.4，分支列 x = 8.75，回边竖线 x = 0.55。
"""

from __future__ import annotations

from matplotlib.patches import FancyArrowPatch, FancyBboxPatch, Polygon
from matplotlib.path import Path as MPath

from common import BLUE, GRAY, RED  # noqa: F401  (RED 供调用方复用时保持配色一致)

FS = 9.2          # 框内默认字号
HGT = {"start": 0.80, "end": 0.80, "in": 1.00, "out": 1.00, "proc": 1.30, "if": 1.75}
WID = {"start": 2.70, "end": 3.60, "in": 4.40, "out": 3.80, "proc": 4.40, "if": 5.40}
GAP = 0.52        # 相邻节点竖向间隙
XC, XS = 3.40, 8.75   # 主干列 / 右侧分支列的中心 x
X_BUS = 0.55      # 回边的竖直走线位置

FILL = {"start": "#e8eff8", "end": "#e8eff8", "in": "#f5f5f5", "out": "#f5f5f5", "proc": "white"}


def node(ax, kind: str, x: float, y: float, text: str, w=None, h=None, fs: float = FS, fc=None,
         ls: float = 1.5) -> None:
    """在 (x, y) 处画一个节点框；菱形按判定框处理。``ls`` 是行距（多行公式放大到 1.8 左右）。"""
    w = WID[kind] if w is None else w
    h = HGT[kind] if h is None else h
    if kind == "if":
        pts = [(x - w / 2, y), (x, y + h / 2), (x + w / 2, y), (x, y - h / 2)]
        ax.add_patch(Polygon(pts, closed=True, fc=fc or "#fffdf5", ec=GRAY, lw=1.3, zorder=2))
    else:
        style = "round,pad=0,rounding_size=0.34" if kind in ("start", "end") else "square,pad=0"
        ax.add_patch(
            FancyBboxPatch(
                (x - w / 2, y - h / 2), w, h, boxstyle=style,
                fc=fc or FILL[kind], ec=GRAY, lw=1.3, zorder=2,
            )
        )
    ax.text(x, y, text, ha="center", va="center", fontsize=fs, zorder=3, linespacing=ls)


def arrow(ax, p0, p1, label: str = "", dx: float = 0.0, dy: float = 0.0, color=GRAY) -> None:
    """两点之间的直箭头，可在中点处加文字标签。"""
    ax.add_patch(
        FancyArrowPatch(
            p0, p1, arrowstyle="-|>", mutation_scale=13, lw=1.25, color=color, shrinkA=0, shrinkB=0, zorder=1
        )
    )
    if label:
        mx = (p0[0] + p1[0]) / 2 + dx
        my = (p0[1] + p1[1]) / 2 + dy
        ax.text(mx, my, label, fontsize=8.6, color=RED, ha="center", va="center",
                bbox=dict(fc="white", ec="none", pad=0.9), zorder=4)


def bus(ax, starts, y_bus: float, y_target: float, x_entry: float, label: str = "") -> None:
    """回边：各分支下沿 → 横向汇到左侧竖线 → 上行 → 箭头指回目标行的左边界/左顶点。"""
    for sx, sy in starts:
        ax.plot([sx, sx], [sy, y_bus], color=BLUE, lw=1.25, zorder=1)
        ax.plot([sx, X_BUS], [y_bus, y_bus], color=BLUE, lw=1.25, zorder=1)
    verts = [(X_BUS, y_bus), (X_BUS, y_target), (x_entry, y_target)]
    codes = [MPath.MOVETO, MPath.LINETO, MPath.LINETO]
    ax.add_patch(
        FancyArrowPatch(path=MPath(verts, codes), arrowstyle="-|>", mutation_scale=13, lw=1.25,
                        color=BLUE, zorder=1)
    )
    if label:
        ax.text(X_BUS, (y_bus + y_target) / 2, label, fontsize=8.6, color=BLUE,
                ha="center", va="center", rotation=90,
                bbox=dict(fc="white", ec="none", pad=1.0), zorder=4)


def panel(ax, spec: dict, back_label: str = "k ← k+1，返回判定") -> None:
    """按 spec 画一个完整面板：主干自上而下排布，右侧分支，左侧回边。"""
    spine = spec["spine"]
    sides = spec.get("sides", ())
    hs = [n.get("h", HGT[n["kind"]]) for n in spine]
    ws = [n.get("w", WID[n["kind"]]) for n in spine]
    total = sum(hs) + GAP * (len(spine) - 1)

    ys, ycur = [], total
    for h in hs:
        ys.append(ycur - h / 2)
        ycur -= h + GAP

    ax.set_xlim(0, 11.2)
    ax.set_ylim(-0.85, total + 0.25)
    ax.axis("off")
    ax.set_title(spec["title"], fontsize=11, pad=2)

    for n, y, h, w in zip(spine, ys, hs, ws):
        node(ax, n["kind"], XC, y, n["text"], w=w, h=h, fs=n.get("fs", FS), fc=n.get("fc"),
             ls=n.get("ls", 1.5))

    for i in range(len(spine) - 1):
        y0 = ys[i] - hs[i] / 2
        y1 = ys[i + 1] + hs[i + 1] / 2
        arrow(ax, (XC, y0), (XC, y1), spine[i].get("label", ""), dx=0.30)

    for side in sides:
        y = ys[side["row"]]
        w = side.get("w", WID[side["kind"]])
        node(ax, side["kind"], side.get("x", XS), y, side["text"], w=w,
             fs=side.get("fs", FS), fc=side.get("fc"), ls=side.get("ls", 1.5))
        x0 = XC + ws[side["row"]] / 2
        arrow(ax, (x0, y), (side.get("x", XS) - w / 2, y), side.get("label", ""), dy=0.32)

    back_target = spec.get("back_target")
    if back_target is not None:
        starts = [(XC, ys[-1] - hs[-1] / 2)]
        starts += [(side.get("x", XS), ys[side["row"]] - HGT[side["kind"]] / 2) for side in sides
                   if side.get("back")]
        y_bus = min(s[1] for s in starts) - 0.42
        x_entry = XC - ws[back_target] / 2  # 正好落在左顶点/左边界
        bus(ax, starts, y_bus, ys[back_target], x_entry, spec.get("back_label", back_label))
