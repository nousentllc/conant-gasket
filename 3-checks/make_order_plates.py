"""Draws the figures "How fragile the outcome is" and "The order of the cuts". Python 3.10+, numpy, matplotlib.
Several minutes, most of it for the random points in space with sixteen colours. Usage: python3 make_order_plates.py [folder]
Program axis j reads field j and feeds field j+1; this is the rule of the paper with the fields renamed."""
import contextlib, io, os, sys
import numpy as np
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
OUT = sys.argv[1] if len(sys.argv) > 1 else '.'; HERE = os.path.dirname(os.path.abspath(__file__))
plt.rcParams.update({'font.size': 8, 'axes.titlesize': 9, 'axes.labelsize': 9, 'xtick.labelsize': 7, 'ytick.labelsize': 7,
                     'axes.spines.top': False, 'axes.spines.right': False, 'savefig.bbox': 'tight'})

# 1. fragility: the chain of verify_fragile.py on a grid of flip chances
g = {}
with contextlib.redirect_stdout(io.StringIO()): exec(open(os.path.join(HERE, 'verify_fragile.py')).read(), g)
xs = np.unique(np.round(np.r_[np.linspace(0, .1, 41), np.linspace(.1, .3, 21), np.linspace(.3, .9, 13), np.linspace(.9, 1, 21)], 4))
ys = [0. if x == 0 else g['disagree'](x)[g['r'], g['r']] for x in xs]
fig, ax = plt.subplots(figsize=(4.6, 2.7)); ax.plot(xs, ys, color='#1F6F8B', lw=1.6); ax.axhline(391/800, color='#6B6B6B', lw=.7, ls=':')
ax.plot([.01, 1], [g['disagree'](.01)[g['r'], g['r']], .55], 'o', color='#1F6F8B', ms=4)
line = dict(arrowstyle='-', lw=.6, color='#6B6B6B')
ax.annotate('one digit in a hundred: 0.17', (.01, .1699), (.09, .155), arrowprops=line, va='center')
ax.annotate('every digit: 0.55', (1, .55), (.71, .60), arrowprops=line, va='center')
ax.text(.33, .505, 'two unrelated points: 0.48875', color='#6B6B6B')
ax.set(xlim=(-.02, 1.03), ylim=(0, .65), xlabel='chance that a digit is flipped', ylabel='chance that the outcome differs')
fig.savefig(os.path.join(OUT, 'plate_fragile.png'), dpi=300); plt.close(fig)

# 2. one slice of the cube, two colours, exact
def slab(period, levels, z):
    """0: white for good; 1, 2, 3: number of odd fields; 4: all fields even, but not white for good"""
    n = 8; low = [sum(1 << i for i in range(n) if not i >> j & 1) for j in range(3)]; L = len(period)
    start = (0, (1, 1, 1)); ix = {start: 0}; st = [start]; ch = []; i = 0
    while i < len(st):
        q, x = st[i]; j = period[q]; s = 1 << j; M = low[j]; r = []
        for e in (0, 1):
            a = x[j] & M; b = (x[j] >> s) & M; y = [(v & M) | (((v & M) << s) if e else 0) for v in x]
            y[(j+1) % 3] ^= ((a if e else 0) ^ b) | ((0 if e else b) << s); k = ((q+1) % L, tuple(y))
            if k not in ix: ix[k] = len(st); st.append(k)
            r.append(ix[k])
        ch.append(r); i += 1
    S = {i for i, (q, x) in enumerate(st) if not x[period[q]] & 1}
    while True:
        T = {i for i in S if ch[i][0] in S and ch[i][1] in S}
        if T == S: break
        S = T
    W = 1 << levels; out = np.zeros((W, W), int)
    for a in range(W):
        for b in range(W):
            pos = (a, b, z); c = [levels - 1]*3; i = 0
            for t in range(3*levels): j = period[t % L]; e = pos[j] >> c[j] & 1; c[j] -= 1; i = ch[i][e]
            k = sum(v & 1 for v in st[i][1]); out[b, a] = 0 if i in S else (k or 4)
    return out

# 3. random points in space, sixteen colours, exact arithmetic
def last_colour(D, h, period, N, levels, seed):
    """the last level at which a coloured sheet is put next to each random point"""
    m = 2**h; R = h + 2
    def row(b, j, e):
        if j == 0: return [e, 1] + [0]*(R + 2) if b else [1] + [0]*(R + 3)
        a, c = row(b, j-1, 0), row(b, j-1, 1); s = [0] + [x + y for x, y in zip(a, c)][:-1]
        return [x + y for x, y in zip(s, a)] if e else s
    A, B = (np.array([[row(b, j, e)[:R] for j in range(R)] for e in (0, 1)], dtype=np.float32) % m for b in (False, True))
    rng = np.random.default_rng(seed); X = np.zeros((N, D) + (R,)*D, dtype=np.float32); z = (0,)*D
    X[(slice(None), slice(None)) + z] = 1; last = np.zeros(N, int); c = 0
    for t in range(levels):
        for _ in range(D):
            ax = period[c % len(period)]; c += 1
            last = np.where(X[(slice(None), ax) + z] != 0, t + 1, last); e = rng.integers(0, 2, N); Y = np.empty_like(X)
            for b in (0, 1):
                i = np.where(e == b)[0]
                if not len(i): continue
                Z = X[i]; C = np.moveaxis(np.moveaxis(Z, 2+ax, -1) @ A[b].T, -1, 2+ax)
                C[:, (ax+1) % D] += np.moveaxis(np.moveaxis(Z[:, ax], 1+ax, -1) @ B[b].T, -1, 1+ax) % m; Y[i] = C % m
            X = Y
    return last

INK = ListedColormap(['#FFFFFF', '#BFD3E6', '#7A9CC6', '#2F4B7C', '#F2D9A6'])
orders = [('1 2 3, the natural order', (0, 1, 2)), ('1 3 2', (0, 2, 1)), ('1 2 3 and 1 3 2 in turn', (0, 1, 2, 0, 2, 1))]
fig = plt.figure(figsize=(6.3, 4.55))
for k, (name, per) in enumerate(orders):
    ax = fig.add_axes([.09 + k*.305, .545, .285, .395]); ax.imshow(slab(per, 6, 36), cmap=INK, vmin=0, vmax=4, interpolation='nearest')
    ax.set_xticks([]); ax.set_yticks([]); ax.set_title(name, loc='left'); ax.text(-.09, 1.03, 'abc'[k], transform=ax.transAxes, weight='bold', size=10)
    for s in ax.spines.values(): s.set_visible(True); s.set_linewidth(.6)
ax = fig.add_axes([.09, .115, .735, .35]); X = np.arange(0, 1001, 10)
std, alt = last_colour(3, 4, (0, 1, 2), 1500, 1100, 41), last_colour(3, 4, (0, 1, 2, 0, 2, 1), 1500, 1100, 42)
wrong = last_colour(3, 4, (0, 2, 1), 400, 200, 34); assert wrong.min() >= 195
print('white by level 1000: natural', (std < 1000).mean(), ' in turn', (alt < 1000).mean(), ' order 1 3 2', 0.0)
for v, c, ls, name in ((std, '#1F6F8B', '-', 'natural order'), (None, '#B5442E', '--', '1 3 2'), (alt, '#6B5CA5', '-.', 'in turn')):
    y = [0]*len(X) if v is None else [((v <= x) & (v < 1000)).mean() for x in X]
    ax.plot(X, y, color=c, ls=ls, lw=1.5); ax.text(1012, y[-1], name, color=c, va='center')
ax.axhline(294619023251/569055820288, color='#6B6B6B', lw=.7, ls=':'); ax.text(8, .535, '0.5177', color='#6B6B6B', size=7)
ax.set(xlim=(0, 1000), ylim=(-.03, 1.03), xlabel='levels', ylabel='share white for good'); ax.text(-.075, 1.03, 'd', transform=ax.transAxes, weight='bold', size=10)
fig.savefig(os.path.join(OUT, 'plate_order.png'), dpi=300)
