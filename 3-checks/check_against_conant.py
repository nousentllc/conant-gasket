"""Does our model draw the same picture as Conant's own program, and match the published counts?

conant_2019() is a line-by-line port of Jim Conant's Mathematica program (12 Oct 2019) from
https://oeis.org/A328078, used under CC BY-SA 4.0; this file is shared under the same licence.
The published counts are Remy Sigrist's table for that sequence.   Run: python3 check_against_conant.py
"""
import contextlib, io, os
import numpy as np
here = os.path.dirname(os.path.abspath(__file__))

def conant_2019(n):
    size = 2 ** n
    V = [[0] * (size + 1) for _ in range(size + 1)]          # V[i][j]: segment (i,j-1)-(i,j), j >= 1
    H = [[0] * (size + 1) for _ in range(size + 1)]          # H[i][j]: segment (i-1,j)-(i,j), i >= 1
    vcol = hcol = 2 ** (n - 1)
    while hcol > .9:
        for i in range(int(vcol), size, 2 * int(vcol)):
            pen = "down"
            for j in range(1, size + 1):
                if pen == "up":
                    if H[i][j]: pen = "down"
                else:
                    V[i][j] = 1
                    if H[i][j]: pen = "up"
        vcol //= 2
        for j in range(int(hcol), size, 2 * int(hcol)):
            pen = "down"
            for i in range(1, size + 1):
                if pen == "up":
                    if V[i][j]: pen = "down"
                else:
                    H[i][j] = 1
                    if V[i][j]: pen = "up"
        hcol = hcol // 2
        if hcol == 0: break
    return V, H

def ours(n):
    """the model of the notes: parity recurrence, one level at a time; also returns the odd stage before the last"""
    v = np.ones((1, 1), np.uint8); h = v.copy()
    for _ in range(n):
        N = len(v); P = np.bitwise_xor.accumulate(h, axis=1); v2 = np.zeros((2 * N, 2 * N), np.uint8)
        v2[0::2] = np.repeat(v, 2, axis=1); v2[1::2] = np.repeat(P, 2, axis=1)
        old = np.zeros((2 * N, 2 * N), np.uint8); old[:, 0::2] = np.repeat(h, 2, axis=0)
        R = np.bitwise_xor.accumulate(v2, axis=0); h2 = old.copy(); h2[:, 1::2] = R[:, 1::2]; v, h = v2, h2
    return v, h, old

ns = {"__name__": "lib"}
with contextlib.redirect_stdout(io.StringIO()): exec(open(os.path.join(here, "verify_bubbles.py")).read(), ns)
for n in range(1, 11):
    V, H = conant_2019(n); v, h, _ = ours(n); N = 2 ** n
    assert all(V[x][y + 1] == v[x][y] for x in range(1, N) for y in range(N))
    assert all(H[x + 1][y] == h[x][y] for x in range(N) for y in range(1, N))
    if n <= 8:
        a, b = ns["simulate"](n)
        assert all(a[x][y] == v[x][y] for x in range(N) for y in range(N)) and all(b[x][y] == h[x][y] for x in range(N) for y in range(N))
print("Conant's 2019 program and our model draw identical pictures, every segment, stages 2-20")

table = dict(tuple(map(int, l.split()[:2])) for l in open(os.path.join(here, "../4-sources/sigrist/region-counts-n0-to-42.txt")) if l.strip() and not l.startswith("#"))
assert table[0] == 1
for n in range(1, 14):
    v, h, old = ours(n)
    even = int((v & h).sum()); odd = int((v & old).sum())    # a region is counted at its first corner
    assert (even, odd) == (table[2 * n], table[2 * n - 1]), (n, even, odd)
print("region counts agree with the published table, stages 1-26; last:", table[26])
