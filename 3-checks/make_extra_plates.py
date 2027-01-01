#!/usr/bin/env python3
"""Two extra plates: plate_twins.png (quaternion and dihedral colours) and plate_jim.png (a name that stays white).
Needs numpy, matplotlib and verify_groups_independent.py beside it."""
import multiprocessing, os, sys
from concurrent.futures import ProcessPoolExecutor
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np, matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import LineCollection
from matplotlib.colors import to_rgb
from verify_groups_independent import NAMES, Machine, group, draw
out = sys.argv[1] if len(sys.argv) > 1 else "."
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 9, "axes.titlesize": 9, "axes.titlelocation": "left"})

def lines(ax, V, H, colour, lw):
    """V[x][y] left sides, H[x][y] top sides, drawn as line segments"""
    N = len(V); seg = [[(x, y), (x, y + 1)] for x, y in np.argwhere(V)] + [[(x, y), (x + 1, y)] for x, y in np.argwhere(H)]
    ax.add_collection(LineCollection(seg, colors=[colour[V[x, y]] for x, y in np.argwhere(V)] + [colour[H[x, y]] for x, y in np.argwhere(H)], linewidths=lw, capstyle="projecting"))
    ax.set_xlim(0, N); ax.set_ylim(N, 0); ax.set_aspect("equal")

# ---- twins
col = {k: to_rgb(c) for k, c in {4: "#1a1a1a", 1: "#1f5fa8", 5: "#6fa8dc", 2: "#c2571a", 6: "#eda06b", 3: "#1b7f4d", 7: "#7cc49a"}.items()}
lev, K, n, LEVELS = 5, 1500, 6, 300
def chance(name):
    """share of points that end white in each cell; the same points for every group"""
    m = Machine(name); S = np.repeat(m.grid(n)[:, :, None], K, axis=2)
    for d in np.random.default_rng(5).integers(0, 4, (LEVELS, K)): S = m.step(S, np.broadcast_to(d, S.shape))
    return (S == 0).mean(axis=2)
table = f"{out}/plate_twins_map.csv"                            # slow (about five minutes), so kept for the next run
if not os.path.exists(table):
    with ProcessPoolExecutor(2, multiprocessing.get_context("fork")) as pool: maps = list(pool.map(chance, NAMES[:2]))
    with open(table, "w") as f:
        f.write("column,row,quaternion_share_white,dihedral_share_white\n")
        for x in range(2 ** n):
            for y in range(2 ** n): f.write(f"{x},{y},{maps[0][x, y]:.6f},{maps[1][x, y]:.6f}\n")
maps = [np.loadtxt(table, delimiter=",", skiprows=1, usecols=2 + i).reshape(2 ** n, 2 ** n) for i in (0, 1)]
fig, ax = plt.subplots(2, 2, figsize=(7.2, 6.5), layout="constrained")
for k, name in enumerate(NAMES[:2]):
    *_, V, H = [t[3:] for t in draw(group(name), lev)][-1]
    lines(ax[0, k], V, H, col, 1.0)
same = np.array_equal(*maps); print("chance maps identical:", same, " range", maps[0].min(), maps[0].max(), " mean", maps[0].mean()); assert same
for k in (0, 1):
    im = ax[1, k].imshow(maps[k].T, cmap="viridis", vmin=0, vmax=maps[0].max(), interpolation="nearest")
for a, t in zip(ax.flat, ("Quaternion group: the drawing", "Dihedral group: the drawing", "Quaternion: where it ends white", "Dihedral: where it ends white")):
    a.set_title(t); a.set_xticks([]); a.set_yticks([])
for a, l in zip(ax.flat, "abcd"): a.text(-0.02, 1.02, l, transform=a.transAxes, fontweight="bold", fontsize=11, ha="right", va="bottom")
fig.colorbar(im, ax=ax[1, :], shrink=0.7, label="share of points in the cell that end white")
# Shows: Quaternion and dihedral gaskets: two drawings with coloured lines above, two maps of the share of points that end white below. The drawings differ; the two maps are identical.
# Methods:
# 1. Both gaskets are drawn ray by ray to level 5; the colour of a ray is the ordered product, in the group, of the labels it has crossed.
# 2. Blank is the identity, black the central element; blue, orange and green are the other three classes, light and dark for the two signs.
# 3. A finite machine is read off from each drawing separately and tested on a deeper drawing.
# 4. In every cell of a 64 by 64 grid, 1500 random points are followed for 300 levels; the map shows the share where nothing is ever drawn again.
fig.savefig(f"{out}/plate_twins.png", dpi=200); plt.close(fig)

# ---- a name that stays white: Theorem 7.1 with Conant's own pen
def level(V, H):
    P = np.bitwise_xor.accumulate(H, axis=1); N = len(V); V2 = np.empty((2 * N, N), np.uint8); V2[0::2] = V; V2[1::2] = P
    T = np.bitwise_xor.accumulate(V2, axis=0); H2 = np.empty((2 * N, 2 * N), np.uint8); H2[:, 0::2] = np.repeat(H, 2, axis=0); H2[:, 1::2] = T
    return np.repeat(V2, 2, axis=1), H2
V, H = np.ones((1, 1), np.uint8), np.ones((1, 1), np.uint8)
for _ in range(6): V, H = level(V, H)
S = np.zeros((64, 64), bool)                                   # S[x, y]
def bar(x0, x1, y0, y1): S[x0:x1, y0:y1] = True
bar(8, 21, 17, 22); bar(14, 19, 17, 47); bar(6, 19, 42, 47); bar(6, 11, 36, 47)               # J
bar(26, 37, 17, 22); bar(29, 34, 17, 47); bar(26, 37, 42, 47)                                 # I
bar(42, 47, 17, 47); bar(55, 60, 17, 47)                                                      # M
for k in range(5): bar(46 + k, 48 + k, 19 + 2 * k, 26 + 2 * k); bar(54 - k, 56 - k, 19 + 2 * k, 26 + 2 * k)
P = np.bitwise_xor.accumulate(H, axis=1); R = np.bitwise_xor.accumulate(V, axis=0)
a = np.zeros((65, 65), np.uint8); a[1:, 1:] = np.bitwise_xor.accumulate(np.bitwise_xor.accumulate(P, axis=0), axis=1)
r = np.zeros((64, 65), np.uint8); r[:, 1:] = np.bitwise_xor.accumulate(R, axis=1)
for x, y in np.argwhere(S): a[x:x + 2, y:y + 2] = 0; r[x, y:y + 2] = 0
P2 = a[1:, 1:] ^ a[:-1, 1:] ^ a[1:, :-1] ^ a[:-1, :-1]; R2 = r[:, 1:] ^ r[:, :-1]
H1 = P2.copy(); H1[:, 1:] ^= P2[:, :-1]; V1 = R2.copy(); V1[1:] ^= R2[:-1]
near = np.zeros_like(S)
for x, y in np.argwhere(S): near[max(0, x - 1):x + 2, max(0, y - 1):y + 2] = True
changed = int(((V1 != V) | (H1 != H)).sum()); A, B = V, H; W, G = V1, H1
for _ in range(2): A, B = level(A, B); W, G = level(W, G)
big = np.kron(S, np.ones((4, 4), bool)); far = ~np.kron(near, np.ones((4, 4), bool))
inner = lambda M, ax: M & np.kron(np.ones((64, 64), bool), np.fromfunction(lambda i, j: ((i, j)[ax] % 4 != 0), (4, 4), dtype=int))
assert not W[inner(big, 0)].any() and not G[inner(big, 1)].any()                              # nothing inside the letters
assert (W[inner(far, 0)] == A[inner(far, 0)]).all() and (G[inner(far, 1)] == B[inner(far, 1)]).all()   # nothing new elsewhere
zero = a[:-1, :-1] | a[1:, :-1] | a[:-1, 1:] | a[1:, 1:] | r[:, :-1] | r[:, 1:]; assert not zero[S].any()     # zero tally: white for ever
print("JIM: letter cells", int(S.sum()), "of 4096; cells whose left or top side was altered:", changed)
s = 8; N = 256; im = np.ones((N * s + 2, N * s + 2, 3)); im[:-2, :-2][np.kron(S.T, np.ones((32, 32), bool))] = to_rgb("#ffe100")
for x, y in np.argwhere(W): im[y * s:(y + 1) * s + 2, x * s:x * s + 2] = to_rgb("#1a1a1a")
for x, y in np.argwhere(G): im[y * s:y * s + 2, x * s:(x + 1) * s + 2] = to_rgb("#1a1a1a")
im[-2:] = im[:, -2:] = to_rgb("#1a1a1a")
# Shows: Conant's gasket at level 8 with the letters J, I, M kept empty: a line drawing in a square, letters tinted. No line enters the letters, and they stay empty for ever.
# Methods:
# 1. The original gasket is drawn to level 6 on a 64 by 64 grid with Conant's on/off pen.
# 2. The cells of the letters get zero tally and the picture is rebuilt from its running sums (the cut-and-paste theorem); only lines within one cell of the letters change.
# 3. The ordinary rule then continues for two more levels.
# 4. The program checks that no line enters a letter, that all six parities vanish there, and that new lines elsewhere are the original ones.
plt.imsave(f"{out}/plate_jim.png", im)
