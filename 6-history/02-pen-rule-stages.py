"""
Conant gasket, rule from the G4G16 talk transcript:
  - Stage k odd: new vertical rays, one at the midpoint of each gap in the top edge
    (gaps set by the x-positions of earlier vertical rays, which all reach the top edge).
    Stage k even: new horizontal rays, one at the midpoint of each gap in the left edge.
  - Each ray runs across the whole square. Pen starts down at the edge; the pen
    lifts at every existing drawn segment it meets and drops again at the next one.
  - Drawn pieces are the pen-down intervals.
Exact arithmetic with Fraction; stats and a largest-empty-square measure on a 256 grid.
"""
import csv, os, sys
from fractions import Fraction as F
import bisect
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection

N = int(sys.argv[1]) if len(sys.argv) > 1 else 12
G = 256  # grid for empty-square measure (exact for stages <= 15)
OUT = "out"
os.makedirs(OUT, exist_ok=True)

# drawn pieces: ('V', x, y0, y1) vertical piece at x; ('H', y, x0, x1) horizontal piece at y
pieces = []
ray_pos = {"V": [], "H": []}  # positions of rays per orientation (they touch the edge)
rows = []
snap = {}

def gap_midpoints(positions):
    pts = sorted(set([F(0), F(1)] + positions))
    return [(pts[i] + pts[i + 1]) / 2 for i in range(len(pts) - 1)]

for k in range(1, N + 1):
    o = "V" if k % 2 == 1 else "H"
    cands = gap_midpoints(ray_pos[o])
    new_pieces = []
    hits_total = 0
    for c in cands:
        # crossings with drawn pieces of the other orientation
        if o == "V":
            hits = sorted(p[1] for p in pieces if p[0] == "H" and p[2] < c < p[3])
        else:
            hits = sorted(p[1] for p in pieces if p[0] == "V" and p[2] < c < p[3])
        hits_total += len(hits)
        pen = True; cur = F(0); ivs = []
        for h in hits:
            if pen:
                ivs.append((cur, h))
            pen = not pen
            cur = h
        if pen:
            ivs.append((cur, F(1)))
        for a, b in ivs:
            if o == "V":
                new_pieces.append(("V", c, a, b))
            else:
                new_pieces.append(("H", c, a, b))
        ray_pos[o].append(c)
    pieces += new_pieces
    total_len = sum(float(p[3] - p[2]) for p in pieces)
    rows.append({
        "stage": k, "rays": len(cands), "crossings": hits_total,
        "pieces_added": len(new_pieces), "pieces_total": len(pieces),
        "total_drawn_length": round(total_len, 6),
    })
    if k <= 6:
        snap[k] = list(pieces)

# --- largest empty axis-parallel square on a G x G grid, after each stage ---
def largest_empty_square(plist):
    Hb = np.zeros((G + 1, G), dtype=np.int32)  # Hb[y, x]: horizontal edge from x to x+1 at height y
    Vb = np.zeros((G, G + 1), dtype=np.int32)  # Vb[y, x]: vertical edge at x from y to y+1
    for p in plist:
        if p[0] == "H":
            y = int(p[1] * G); x0 = int(p[2] * G); x1 = int(p[3] * G)
            Hb[y, x0:x1] = 1
        else:
            x = int(p[1] * G); y0 = int(p[2] * G); y1 = int(p[3] * G)
            Vb[y0:y1, x] = 1
    # prefix sums
    PH = np.zeros((G + 2, G + 1), dtype=np.int64); PH[1:, 1:] = Hb.cumsum(0).cumsum(1)
    PV = np.zeros((G + 1, G + 2), dtype=np.int64); PV[1:, 1:] = Vb.cumsum(0).cumsum(1)
    def rect(P, r0, r1, c0, c1):  # sum over rows r0..r1-1, cols c0..c1-1
        return P[r1, c1] - P[r0, c1] - P[r1, c0] + P[r0, c0]
    best = 0
    for x in range(G):
        for y in range(G):
            lo, hi = 1, min(G - x, G - y)
            # binary search largest s with empty interior
            while lo < hi:
                s = (lo + hi + 1) // 2
                okH = rect(PH, y + 1, y + s, x, x + s) == 0 if s > 1 else True
                okV = rect(PV, y, y + s, x + 1, x + s) == 0 if s > 1 else True
                if okH and okV:
                    lo = s
                else:
                    hi = s - 1
            best = max(best, lo)
    return best / G

# recompute square measure per stage using stored pieces history
hist = []
pieces2 = []
ray_pos2 = {"V": [], "H": []}
for k in range(1, N + 1):
    o = "V" if k % 2 == 1 else "H"
    cands = gap_midpoints(ray_pos2[o])
    newp = []
    for c in cands:
        if o == "V":
            hits = sorted(p[1] for p in pieces2 if p[0] == "H" and p[2] < c < p[3])
        else:
            hits = sorted(p[1] for p in pieces2 if p[0] == "V" and p[2] < c < p[3])
        pen = True; cur = F(0); ivs = []
        for h in hits:
            if pen: ivs.append((cur, h))
            pen = not pen; cur = h
        if pen: ivs.append((cur, F(1)))
        newp += [(o, c, a, b) for a, b in ivs]
        ray_pos2[o].append(c)
    pieces2 += newp
    rows[k - 1]["largest_empty_square_side"] = round(largest_empty_square(pieces2), 6)
    print(k, o, "rays", len(cands), "pieces", len(pieces2),
          "len", rows[k - 1]["total_drawn_length"],
          "largest empty square", rows[k - 1]["largest_empty_square_side"], flush=True)

with open(os.path.join(OUT, "gasket_v2_stats.csv"), "w", newline="") as f:
    w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
    w.writeheader(); w.writerows(rows)

# --- figure: stages 1..6 and final ---
def draw(ax, plist, title):
    segs = []
    for p in plist:
        if p[0] == "V":
            segs.append([(float(p[1]), float(p[2])), (float(p[1]), float(p[3]))])
        else:
            segs.append([(float(p[2]), float(p[1])), (float(p[3]), float(p[1]))])
    ax.add_collection(LineCollection(segs, colors="red", linewidths=1.5))
    ax.plot([0, 1, 1, 0, 0], [0, 0, 1, 1, 0], color="black", lw=1.5)
    ax.set_xlim(-0.03, 1.03); ax.set_ylim(1.03, -0.03); ax.set_aspect("equal")
    ax.set_xticks([]); ax.set_yticks([]); ax.set_title(title, fontsize=10)

fig, axes = plt.subplots(2, 4, figsize=(16, 8.5)); axes = axes.ravel()
for i, k in enumerate(range(1, 7)):
    draw(axes[i], snap[k], f"stage {k}")
draw(axes[6], pieces2, f"stage {N}")
axes[7].axis("off")
axes[7].text(0, 0.9, "Rule: rays cross the whole square;\npen lifts at each drawn segment\nand drops at the next one.\n\n"
             f"Stage {N}: pieces = {rows[-1]['pieces_total']}\n"
             f"drawn length = {rows[-1]['total_drawn_length']:.4f}\n"
             f"largest empty square = {rows[-1]['largest_empty_square_side']:.4f}",
             va="top", fontsize=10, family="monospace")
fig.tight_layout()
fig.savefig(os.path.join(OUT, "gasket_v2_stages.png"), dpi=130)
print("done")
