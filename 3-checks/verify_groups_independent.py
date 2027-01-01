#!/usr/bin/env python3
"""The permanent white area of the quaternion and dihedral gaskets, from the drawing alone.

Uses only the pen rule with ordered products in the group: no running sums, no formulas for a central extension.
1. Draw the gasket ray by ray with the multiplication table.
2. The colours inserted in a cell, written as bits, are a linear function over F_2 of a finite state.  Which one is
   read off from the drawing: the row space of the table (address of a cell) x (what happens inside it later).
   The machine is then tested on a deeper drawing that was not used to build it.
3. Follow random addresses in the machine.  State 0 means that nothing is ever drawn there again.
Needs numpy.  About a minute."""
import itertools
import numpy as np
DIG = list(itertools.product((0, 1), repeat=2))
NAMES = ("quaternion: top i, left j", "dihedral: top reflection, left rotation", "dihedral: top rotation, left reflection")

def group(name):
    """multiplication table; element a + 2b + 4c is h^a v^b (-1)^c, h = top label, v = left label, as 2x2 matrices"""
    i, j = np.array([[1j, 0], [0, -1j]]), np.array([[0, 1], [-1, 0]], complex)
    r, s = np.array([[0, -1], [1, 0]], complex), np.array([[1, 0], [0, -1]], complex)
    h, v = {NAMES[0]: (i, j), NAMES[1]: (s, r), NAMES[2]: (r, s)}[name]
    els = [np.linalg.matrix_power(h, a) @ np.linalg.matrix_power(v, b) * (-1) ** c for c in (0, 1) for b in (0, 1) for a in (0, 1)]
    find = lambda m: next(k for k, e in enumerate(els) if np.allclose(e, m))
    assert [find(e) for e in els] == list(range(8))
    return np.array([[find(x @ y) for y in els] for x in els], np.uint8)

def products(M, a, axis):
    """ordered products along an axis, each new factor on the right"""
    a = np.moveaxis(a, axis, 0); out = np.empty_like(a); cur = np.zeros(a.shape[1:], np.uint8)
    for k in range(len(a)): cur = M[cur, a[k]]; out[k] = cur
    return np.moveaxis(out, 0, axis)

def draw(M, n):
    """after each level: colours of the new lines in every cell, and the picture itself (left sides V, top sides H)"""
    V, H = np.array([[2]], np.uint8), np.array([[1]], np.uint8)
    for _ in range(n + 1):
        P = products(M, H, 1); N = len(V)
        V2 = np.empty((2 * N, N), np.uint8); V2[0::2] = V; V2[1::2] = P
        T = products(M, V2, 0)
        yield P, T[0::2], T[1::2], V, H
        H2 = np.empty((2 * N, 2 * N), np.uint8); H2[:, 0::2] = np.repeat(H, 2, axis=0); H2[:, 1::2] = T
        V, H = np.repeat(V2, 2, axis=1), H2

class Machine:
    def __init__(s, name, LP=5, LS=5):
        n = LP + 1 + LS; code = lambda t: sum(t[k].astype(np.uint16) << (3 * k) for k in range(3))
        pics = [code(t) for t in draw(group(name), n + 1)]; piv = {}; basis = []
        def row(l, x, y):
            r = sh = 0
            for t in range(LS + 1):
                k = 1 << t; b = pics[l + t][x * k:(x + 1) * k, y * k:(y + 1) * k].ravel()
                r |= int.from_bytes(b.astype("<u2").tobytes(), "little") << sh; sh += 16 * k * k
            return r
        def reduce(r):
            c = 0
            while r and r.bit_length() - 1 in piv: p = piv[r.bit_length() - 1]; r ^= p[0]; c ^= p[1]
            return r, c
        s.ranks = []
        for l in range(LP + 1):
            for x in range(1 << l):
                for y in range(1 << l):
                    r, c = reduce(row(l, x, y))
                    if r: piv[r.bit_length() - 1] = (r, c ^ (1 << len(basis))); basis.append((l, x, y))
            s.ranks.append(len(basis))
        s.d = len(basis); assert s.d <= 64 and s.ranks[-1] == s.ranks[-2]
        def move(l, x, y):
            r, c = reduce(row(l, x, y)); assert r == 0; return c
        s.A = {(e, f): [move(l + 1, 2 * x + e, 2 * y + f) for l, x, y in basis] for e, f in DIG}
        s.out = [int(pics[l][x, y]) for l, x, y in basis]
        s.tab = np.zeros((4, 8, 256), np.uint64)
        for q, w in enumerate(DIG):
            for by in range(8):
                for v in range(256):
                    a = 0
                    for i in range(8):
                        if v >> i & 1 and 8 * by + i < s.d: a ^= s.A[w][8 * by + i]
                    s.tab[q, by, v] = a
        # test on the deepest drawing, which was not used above
        rng = np.random.default_rng(0); l = n + 1; x, y = rng.integers(0, 1 << l, (2, 20000)); t = np.full(20000, 1, np.uint64)
        for k in range(l - 1, -1, -1): t = s.step(t, 2 * (x >> k & 1) + (y >> k & 1))
        got = np.zeros(20000, np.uint16)
        for i in range(s.d): got ^= np.where(t >> np.uint64(i) & np.uint64(1), s.out[i], 0).astype(np.uint16)
        s.errors = int((got != pics[l][x, y]).sum())
    def step(s, t, q):
        """states t, digit pairs q = 2e + f"""
        o = np.zeros(t.shape, np.uint64)
        for by in range(8): o ^= s.tab[q, by, (t >> np.uint64(8 * by) & np.uint64(255)).astype(int)]
        return o
    def grid(s, n):
        S = np.array([[1]], np.uint64)
        for _ in range(n):
            T = np.empty((2 * len(S),) * 2, np.uint64)
            for q, (e, f) in enumerate(DIG): T[e::2, f::2] = s.step(S, q)
            S = T
        return S

if __name__ == "__main__":
    EXACT = 69586331268731788381513466415969427427903 / 880075062527324828342307837540551259130800
    ms = {n: Machine(n) for n in NAMES}; N = 400_000; rng = np.random.default_rng(1)
    st = {n: np.full(N, 1, np.uint64) for n in NAMES}; when = {}
    for t in range(1, 1201):
        q = rng.integers(0, 4, N)
        for n in NAMES: st[n] = ms[n].step(st[n], q)
        if t in (20, 50, 100, 200, 400, 1200): when[t] = [float((st[n] == 0).mean()) for n in NAMES]
    for n in NAMES:
        z = {l: np.argwhere(ms[n].grid(l) == 0).tolist() for l in range(1, 9)}
        print(f"{n}: {ms[n].d} state bits (found after {ms[n].ranks}), {ms[n].errors} errors in 20000 tests; first permanent white cells, level 8: {z[8]}; earlier: {sum(map(len, list(z.values())[:-1]))}")
    print("white share of", N, "random points after so many levels:"); [print("  ", t, v) for t, v in when.items()]
    a, b, c = (st[n] == 0 for n in NAMES)
    print("exact value from the review", EXACT, " standard error", (EXACT * (1 - EXACT) / N) ** .5)
    print("points that end white in one gasket but not in another:", int(((a != b) | (a != c)).sum()), "of", N, "| white in all three:", int((a & b & c).sum()))
    assert all(m.errors == 0 for m in ms.values()) and abs(a.mean() - EXACT) < 4 * (EXACT * (1 - EXACT) / N) ** .5 and (a == b).all() and (a == c).all()
