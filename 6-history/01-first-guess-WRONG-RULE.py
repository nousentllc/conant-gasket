"""
Reconstruction of the G4G16 'fractal gasket' construction (Conant) from the slide.

Rule used (inferred from the slide, see notes in the reply):
  - Start with the unit square as one empty cell.
  - Step k odd  -> V-step: every empty cell that touches the TOP edge is bisected
                   at its x-midpoint by a vertical cut spanning the cell's height.
  - Step k even -> H-step: every empty cell that touches the LEFT edge is bisected
                   at its y-midpoint by a horizontal cut spanning the cell's width.
  - Cuts are only ever inserted inside existing empty cells, so the result is a
    rectangular partition; every new cut stops at an existing boundary.
"""
import csv
import os
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection

N = int(sys.argv[1]) if len(sys.argv) > 1 else 12
OUT = "out"
os.makedirs(OUT, exist_ok=True)

cells = [(0.0, 0.0, 1.0, 1.0)]  # (x0, y0, x1, y1); y grows downward for drawing
cut_segments = []               # list of ((xa, ya), (xb, yb))
rows = []
snapshots = {}

for k in range(1, N + 1):
    vertical = (k % 2 == 1)
    new_cells = []
    arrows = 0
    added_len = 0.0
    for (x0, y0, x1, y1) in cells:
        if vertical and y0 == 0.0:
            xm = (x0 + x1) / 2
            new_cells += [(x0, y0, xm, y1), (xm, y0, x1, y1)]
            cut_segments.append(((xm, y0), (xm, y1)))
            arrows += 1
            added_len += (y1 - y0)
        elif (not vertical) and x0 == 0.0:
            ym = (y0 + y1) / 2
            new_cells += [(x0, y0, x1, ym), (x0, ym, x1, y1)]
            cut_segments.append(((x0, ym), (x1, ym)))
            arrows += 1
            added_len += (x1 - x0)
        else:
            new_cells.append((x0, y0, x1, y1))
    cells = new_cells

    total_len = sum(
        abs(b[0] - a[0]) + abs(b[1] - a[1]) for a, b in cut_segments
    )
    area = sum((c[2] - c[0]) * (c[3] - c[1]) for c in cells)
    touch_top = sum(1 for c in cells if c[1] == 0.0)
    touch_left = sum(1 for c in cells if c[0] == 0.0)
    min_w = min(c[2] - c[0] for c in cells)
    min_h = min(c[3] - c[1] for c in cells)
    rows.append({
        "step": k,
        "orientation": "V (arrows top)" if vertical else "H (arrows left)",
        "new_cuts": arrows,
        "cells": len(cells),
        "total_cut_length": round(total_len, 6),
        "added_length": round(added_len, 6),
        "cells_touching_top": touch_top,
        "cells_touching_left": touch_left,
        "min_cell_width": min_w,
        "min_cell_height": min_h,
        "area_check": round(area, 12),
    })
    if k <= 6:
        snapshots[k] = (list(cut_segments), list(cells))

# --- stats file ---
with open(os.path.join(OUT, "gasket_stats.csv"), "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
    w.writeheader()
    w.writerows(rows)

for r in rows:
    print(r["step"], r["orientation"], "new_cuts=", r["new_cuts"],
          "cells=", r["cells"], "cut_len=", r["total_cut_length"],
          "min_w=", f'{r["min_cell_width"]:.4g}', "min_h=", f'{r["min_cell_height"]:.4g}',
          "area=", r["area_check"])

# --- figure: stages 1..6 as on the slide, plus final stage ---
def draw(ax, segs, title):
    lines = [[a, b] for a, b in segs]
    ax.add_collection(LineCollection(lines, colors="red", linewidths=1.6))
    ax.plot([0, 1, 1, 0, 0], [0, 0, 1, 1, 0], color="black", lw=1.6)
    ax.set_xlim(-0.03, 1.03)
    ax.set_ylim(1.03, -0.03)
    ax.set_aspect("equal")
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_title(title, fontsize=10)

fig, axes = plt.subplots(2, 4, figsize=(16, 8.5))
axes = axes.ravel()
for i, k in enumerate(range(1, 7)):
    segs, _ = snapshots[k]
    draw(axes[i], segs, f"stage {k}")
# final stage: rebuild segments up to N
draw(axes[6], cut_segments, f"stage {N} (all cuts)")
axes[7].axis("off")
axes[7].text(0.0, 0.8,
             "Model: step k bisects every empty\n"
             "cell touching the arrow edge\n"
             "(top for odd k, left for even k).\n\n"
             f"Stats after stage {N}:\n"
             f"cells = {rows[-1]['cells']}\n"
             f"cut length = {rows[-1]['total_cut_length']:.4f}",
             va="top", fontsize=10, family="monospace")
fig.tight_layout()
fig.savefig(os.path.join(OUT, "gasket_stages.png"), dpi=130)
print("wrote", OUT)
