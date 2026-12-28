"""Small-pivot system with and without partial pivoting.

System:
    [1e-4  1] [x1]   [1]
    [1     1] [x2] = [2]
Exact solution: (1.00010001, 0.99989999).

Without pivoting: multiplier l = 1e4, updated entries a22 = -9999, b2 = -9998;
in three-digit arithmetic these round to -1.00e4, giving x2 = 1.00, x1 = 0.00.

With partial pivoting: swap rows, multiplier l = 1e-4, updated entries
0.9999 and 0.9998; three-digit arithmetic gives x2 = 1.00, x1 = 1.00.
"""

import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch, Rectangle

BLUE = "#3b6fb6"
RED = "#c74440"
GREEN = "#3a8a5f"
GRAY = "#777777"
LIGHT = "#eef3fa"

OUT = "6.Mathématiques appliquées/Analyse Numérique/img/pivoting-small-pivot.svg"
PREVIEW = "tmp/preview-pivoting-small-pivot.png"


def draw_matrix(ax, x0, y0, rows, pivot_col=None, pivot_row=0, highlight_rows=()):
    cw, ch = 1.75, 0.85
    for i, row in enumerate(rows):
        for j, val in enumerate(row):
            fill = "white"
            edge = GRAY
            if pivot_col is not None and j == pivot_col and i == pivot_row:
                fill = LIGHT
                edge = BLUE
            if i in highlight_rows:
                fill = "#fdecea"
                edge = RED
            rect = Rectangle((x0 + j * cw, y0 - (i + 1) * ch), cw, ch,
                             facecolor=fill, edgecolor=edge, linewidth=1.0)
            ax.add_patch(rect)
            ax.text(x0 + (j + 0.5) * cw, y0 - (i + 0.5) * ch, val,
                    ha="center", va="center", fontsize=10.5)
    # augmented separator
    ax.plot([x0 + 2 * cw, x0 + 2 * cw], [y0 - 2 * ch, y0], color="black", linewidth=1.4)
    # brackets
    ax.plot([x0 - 0.12, x0 - 0.12], [y0 - 2 * ch, y0], color="black", linewidth=1.3)
    ax.plot([x0 + 3 * cw + 0.12, x0 + 3 * cw + 0.12], [y0 - 2 * ch, y0], color="black", linewidth=1.3)
    ax.plot([x0 - 0.12, x0], [y0, y0], color="black", linewidth=1.3)
    ax.plot([x0 - 0.12, x0], [y0 - 2 * ch, y0 - 2 * ch], color="black", linewidth=1.3)
    ax.plot([x0 + 3 * cw, x0 + 3 * cw + 0.12], [y0, y0], color="black", linewidth=1.3)
    ax.plot([x0 + 3 * cw, x0 + 3 * cw + 0.12], [y0 - 2 * ch, y0 - 2 * ch],
            color="black", linewidth=1.3)


def arrow(ax, x, y0, y1, text):
    arr = FancyArrowPatch((x, y0), (x, y1), arrowstyle="->", mutation_scale=12,
                          color=GRAY, linewidth=1.2)
    ax.add_patch(arr)
    ax.text(x + 0.15, 0.5 * (y0 + y1), text, fontsize=9, color=GRAY, va="center")


fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.6, 4.9))
for ax in (ax1, ax2):
    ax.set_xlim(0, 11)
    ax.set_ylim(0, 10)
    ax.axis("off")

# (a) no pivoting
ax1.set_title("(a) no pivoting: multiplier $l=10^4$", fontsize=10.5, loc="left")
draw_matrix(ax1, 1.8, 9.0, [["$10^{-4}$", "$1$", "$1$"], ["$1$", "$1$", "$2$"]])
arrow(ax1, 4.4, 7.15, 5.15, "$l=10^4$")
draw_matrix(ax1, 1.8, 4.9, [["$10^{-4}$", "$1$", "$1$"], ["$0$", "$-9999$", "$-9998$"]],
            pivot_col=0, pivot_row=0, highlight_rows=(1,))
ax1.text(7.15, 3.55, "3-digit:\n$-1.00\\times10^4$", fontsize=8.5, color=RED, va="center")
ax1.text(4.7, 2.15, "back substitution: $x_2=1.00$, $x_1=0.00$", fontsize=9.2, ha="center")
ax1.text(4.7, 1.25, "exact $(1.0001,\\,0.9999)$, error $\\approx 1$", fontsize=9.2,
         ha="center", color=RED)

# (b) partial pivoting
ax2.set_title("(b) partial pivoting: swap rows, $l=10^{-4}$", fontsize=10.5, loc="left")
draw_matrix(ax2, 1.8, 9.0, [["$1$", "$1$", "$2$"], ["$10^{-4}$", "$1$", "$1$"]])
ax2.text(4.7, 9.2, "rows 1 and 2 exchanged", fontsize=8.5, ha="center", color=BLUE)
arrow(ax2, 4.4, 7.15, 5.15, "$l=10^{-4}$")
draw_matrix(ax2, 1.8, 4.9, [["$1$", "$1$", "$2$"], ["$0$", "$0.9999$", "$0.9998$"]],
            pivot_col=0, pivot_row=0, highlight_rows=(1,))
ax2.text(7.25, 3.55, "3-digit:\n$1.00$", fontsize=8.5, color=GREEN, va="center")
ax2.text(4.7, 2.15, "back substitution: $x_2=1.00$, $x_1=1.00$", fontsize=9.2, ha="center")
ax2.text(4.7, 1.25, "exact $(1.0001,\\,0.9999)$, error $\\approx 10^{-4}$", fontsize=9.2,
         ha="center", color=GREEN)

fig.tight_layout()
fig.savefig(OUT, format="svg")
fig.savefig(PREVIEW, format="png", dpi=140)
plt.close(fig)

print("exact (1.00010001, 0.99989999)")
print("no pivot l=1e4, updated -9999, -9998")
print("pivot l=1e-4, updated 0.9999, 0.9998")
