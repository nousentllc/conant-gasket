#!/usr/bin/env python3
"""Draw the picture ray by ray on a fine grid and compare with the output of Eval.lean.

    lake env lean Eval.lean > lean.txt ; python3 simulate_pen.py lean.txt

The grid has N = b**n cells per side from the start.  Lines are stored as unit segments:
V[x][y] = colour of the vertical unit segment at abscissa x between heights y and y+1, H likewise.
A ray walks one unit at a time and adds the colour of every line it crosses.  No running sums, no blocks.
"""
import sys

def draw(b, m, n):
    N = b ** n
    V = [[0] * N for _ in range(N)]; H = [[0] * N for _ in range(N)]   # H[y][x]
    for i in range(N): V[0][i] = 1 % m; H[0][i] = 1 % m               # frame: left and top side
    for level in range(1, n + 1):
        step = b ** (n - level); old = step * b
        new = [k for k in range(0, N, step) if k % old]
        for x in new:                     # vertical rays, from the top edge downwards
            c = 0
            for y in range(N):
                c = (c + H[y][x]) % m     # crosses (or starts on) the horizontal line at height y
                V[x][y] = c
        for y in new:                     # then horizontal rays, from the left edge to the right
            c = 0
            for x in range(N):
                c = (c + V[x][y]) % m
                H[y][x] = c
    return V, H

rows = {}
for line in open(sys.argv[1]):
    w = line.split()
    if len(w) > 4 and w[0].isdigit():
        b, m, n, q = map(int, w[:4])
        rows.setdefault((b, m, n), {})[q] = [tuple(map(int, t.split(","))) for t in w[4:]]
ok = True
for (b, m, n), r in rows.items():
    V, H = draw(b, m, n); N = b ** n
    bad = sum(r[q][p] != (V[p][q], H[q][p]) for q in range(N) for p in range(N))
    ok &= bad == 0 and len(r) == N
    print(f"b={b} m={m} level {n}: {2*N*N} segment colours compared, {bad} cells differ")
assert ok and rows
print("Lean definition and ray-by-ray drawing agree")
