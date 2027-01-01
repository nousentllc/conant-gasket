"""Draws the three figures of the paper. Python 3.10+, numpy, matplotlib. About a minute.
Usage: python3 make_figures.py [folder]. The ranks are read from verify_lineage.txt, the rest is computed here."""
import math, os, re, sys
from collections import Counter
from fractions import Fraction as F
import numpy as np
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap, ListedColormap
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from gasket import machine, types
OUT = sys.argv[1] if len(sys.argv) > 1 else '.'
plt.rcParams.update({'font.family': 'sans-serif', 'font.size': 8, 'axes.titlesize': 9, 'axes.labelsize': 9, 'xtick.labelsize': 7, 'ytick.labelsize': 7,
                     'axes.spines.top': False, 'axes.spines.right': False, 'legend.frameon': False, 'savefig.bbox': 'tight'})
c1, c2, c3, grey = '#1F6F8B', '#B5442E', '#6B5CA5', '#6B6B6B'
def letter(ax, l, dx, dy): ax.text(dx, dy, l, transform=ax.transAxes, weight='bold', size=10)

# entropy of the type of a random cell, dimension 3, two colours
def entropy(sign, swap, last=40):
    ph, em, ch = machine(3, [(j + sign) % 3 for j in range(3)]); q = types(ph, em, ch, swap); C = {}
    for i, a in enumerate(q): C[a] = (q[ch[i][0]], q[ch[i][1]])
    v = Counter({q[0]: 1}); h = []
    for t in range(last + 1):
        p = [float(F(x, 8**t)) for x in v.values()]; h.append(-sum(x*math.log2(x) for x in p if x > 0))
        for _ in range(3):
            w = Counter()
            for a, x in v.items():
                for y in C[a]: w[y] += x
            v = w
    return h
fo, ff, ro, rf = entropy(1, False), entropy(1, True), entropy(-1, False), entropy(-1, True)
fig, ax = plt.subplots(figsize=(4.9, 2.9))
for y, c, ls in ((fo, c1, '-'), (ff, c1, '--'), (ro, c2, '-'), (rf, c2, '--')): ax.plot(y, color=c, ls=ls, lw=1.5)
ax.plot([np.argmax(fo), np.argmax(ff)], [max(fo), max(ff)], 'o', color=c1, ms=4)
ax.text(14, 6.98, 'natural order, halves told apart', color=c1); ax.text(5.2, 4.72, 'natural order, halves not told apart', color=c1)
ax.text(5.2, 3.45, 'order 1 3 2, halves told apart', color=c2); ax.text(5.2, 1.78, 'order 1 3 2, halves not told apart', color=c2)
ax.set(xlim=(0, 40), ylim=(0, 7.9), xlabel='levels', ylabel='entropy of the type (bits)')
fig.savefig(os.path.join(OUT, 'fig_entropy.png'), dpi=300); plt.close(fig)

# ranks
R = {3: [], 4: []}
for line in open(os.path.join(HERE, 'verify_lineage.txt')):
    m = re.match(r'D=([34]) L=(\d+) (.*)', line)
    if m: x = [int(s.rstrip('*')) for s in m[3].split()]; R[int(m[1])].append([int(m[2])] + x + [0]*(5 - len(x)))
fig, axs = plt.subplots(1, 3, figsize=(6.3, 2.6), gridspec_kw=dict(wspace=.42, left=.07, right=.985, top=.88, bottom=.19))
for ax, n, D in ((axs[0], 45, 3), (axs[1], 196, 4)):
    L = np.array(R[D])
    for (c, ls, name), col in zip(((grey, ':', 'one path'), (c1, '-', 'two paths'), (c3, '-.', 'three paths'), (c2, '--', 'opposite halves')), (2, 3, 4, 5)):
        m = L[:, col] > 0; ax.plot(L[m, 0], n - L[m, col], color=c, ls=ls, lw=1.5, marker='o', ms=3, label=name, clip_on=False)
    ax.set_yscale('symlog', linthresh=1, linscale=.5); ax.set_ylim(0, 300); ax.set_yticks([0, 1, 10, 100]); ax.set_yticklabels(['0', '1', '10', '100']); ax.minorticks_off()
    ax.set_xticks(range(1, 11)); ax.set_xlim(1, L[-1, 0]); ax.set_xlabel('cuts read on each path'); ax.set_title(f'dimension {D}, {n} types', loc='left')
axs[0].set_ylabel('weights not determined')
fig.legend(*axs[0].get_legend_handles_labels(), loc='lower center', ncols=4, bbox_to_anchor=(.36, -.10), handlelength=2.6, columnspacing=1.2)
ax = axs[2]
for x in (0, .5): ax.plot([x, x], [-.12, 1.12], color='#BBBBBB', lw=1, zorder=0)
for (x, y), w in {(0, 0): -3, (0, .25): 4, (0, 1): -1, (.5, 0): 6, (.5, .25): -12, (.5, .5): 6}.items():
    c = c1 if w > 0 else c2; ax.plot(x, y, 'o' if w > 0 else 's', ms=6, color=c if w > 0 else 'white', mec=c, mew=1.4)
    ax.text(x + .05, y, f'{w:+d}'.replace('-', '\u2212'), va='center', color=c)
ax.set(xlim=(-.12, .85), ylim=(-.12, 1.12), xticks=[0, .5], yticks=[0, .25, .5, .75, 1], xlabel='first coordinate'); ax.set_title('six laws in a plane', loc='left')
ax.set_ylabel('second coordinate', labelpad=1)
for a, l in zip(axs, 'abc'): letter(a, l, -.20, 1.04)
fig.savefig(os.path.join(OUT, 'fig_ranks.png'), dpi=300); plt.close(fig)

# two boards
def weave(field, levels):
    G = [field.copy() for _ in range(3)]
    for _ in range(levels):
        for j in range(3):
            s = G[j]; st = np.cumsum(s, axis=j) - s; G = [np.repeat(g, 2, axis=j) for g in G]; t = (j + 1) % 3
            G[t] = (G[t] + np.stack([st, st + s], axis=j + 1).reshape(G[t].shape)) % 16
    return G[0]
def board(blocks):
    f = np.zeros(48, dtype=np.int64)
    for b in blocks: f[4*b:4*b + 4] = (1, 13, 3, 15)
    return f.reshape(-1, 1, 1)
A, B = (0, 1, 4, 6), (0, 1, 3, 7)
cm = LinearSegmentedColormap.from_list('k', ['#C9DDE6', '#1F6F8B', '#12303B'], N=15); lut = ListedColormap(['#FFFFFF'] + [cm(i) for i in range(15)])
fig = plt.figure(figsize=(6.3, 3.6)); th = np.pi/2 - 2*np.pi*np.arange(12)/12; x, y = np.cos(th), np.sin(th); t = np.linspace(0, 2*np.pi, 200)
for k, (S, name, c) in enumerate(((A, 'first: 0, 1, 4, 6', c1), (B, 'second: 0, 1, 3, 7', c2))):
    ax = fig.add_axes([.02 + k*.30, .47, .26, .42]); ax.set_aspect('equal'); ax.axis('off'); ax.plot(np.cos(t), np.sin(t), color='#BBBBBB', lw=1)
    for i in range(4):
        for j in range(i): ax.plot([x[S[i]], x[S[j]]], [y[S[i]], y[S[j]]], color=c, lw=1)
    ax.plot(x, y, 'o', ms=3, color='#BBBBBB'); ax.plot(x[list(S)], y[list(S)], 'o' if k == 0 else 's', ms=6, color=c)
    for i in range(12): ax.text(1.2*x[i], 1.2*y[i], str(i), ha='center', va='center', size=7)
    ax.set(xlim=(-1.35, 1.35), ylim=(-1.35, 1.35)); ax.set_title(name, loc='center'); letter(ax, 'ab'[k], -.04, 1.045)
ax = fig.add_axes([.67, .50, .32, .36])
for k, (S, c) in enumerate(((A, c1), (B, c2))):
    ax.bar(np.arange(12) + (k - .5)*.38, [sum((b - a) % 12 == s for a in S for b in S) for s in range(12)], .36, color=c, hatch=None if k == 0 else '////', edgecolor='white', lw=.4)
ax.set(xticks=range(12), yticks=range(5), xlabel='distance round the clock', ylabel='pairs'); ax.set_title('the same distances', loc='left'); letter(ax, 'c', -.16, 1.045)
rows = [('start, first', board(A)[:, 0, 0]), ('start, second', board(B)[:, 0, 0]), ('level 2, first', weave(board(A), 2)[:, 2, 1]), ('level 2, second', weave(board(B), 2)[:, 2, 1])]
for i, (name, v) in enumerate(rows):
    ax = fig.add_axes([.145, .315 - .072*i - (.03 if i > 1 else 0), .84, .052])
    ax.imshow(v[None, :], aspect='auto', cmap=lut, vmin=0, vmax=15, interpolation='nearest', extent=(0, 12, 0, 1)); ax.set_yticks([])
    for s in ax.spines.values(): s.set_visible(True); s.set_linewidth(.5)
    for b in range(1, 12): ax.axvline(b, color='#BBBBBB', lw=.5)
    ax.text(-.12, .5, name, ha='right', va='center'); ax.set_xticks(np.arange(12) + .5 if i == 3 else [])
    if i == 3: ax.set_xticklabels(range(12)); ax.tick_params(length=0); ax.set_xlabel('block')
    if i == 0: letter(ax, 'd', -.165, .7)
fig.savefig(os.path.join(OUT, 'fig_strips.png'), dpi=300); plt.close(fig)
