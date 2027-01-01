"""Independent exact spectral checks for Conant's prime and square colours.
Run with Python 3, NumPy, SciPy and SymPy. No source data or network required.
"""
from collections import Counter
from itertools import product
from math import comb
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import connected_components
import sympy as sy


def weight(t, i, j):
    return comb(i + t, 2) + comb(j, 2)


def transfer(b, j, s, e):
    """Coefficients of the strict sum of order j on child data d^s F."""
    if not j:
        return [e**s]
    out = [sum(comb(e-d-1, j-1)*d**s for d in range(e))]
    v = [sum(comb(b*r+e-d-1, j-1)*d**s for d in range(b))
         for r in range(1, j+2)]
    while len(v) > 1:
        out.append(v[0])
        v = [y-x for x, y in zip(v, v[1:])]
    assert v == [0]
    return out


def halves(b, prime, k):
    """One digit, followed by an exchange of axes. Coordinates (P/R,i,j)."""
    g = [(t, i, j) for t, i, j in product(range(2), range(3), range(3))
         if weight(t, i, j) < k]
    d = np.array([prime**(k-weight(*a)) for a in g])
    ind = {a: i for i, a in enumerate(g)}
    H = np.zeros((b, len(g), len(g)), dtype=np.int64)
    for e in range(b):
        for row, (t, i, j) in enumerate(g):
            terms = [(0, 0, 0, 1)] if t else [(1, 0, 0, 1), (0, 0, 1, b-1), (0, 1, 0, 1)]
            for u, s, shift, factor in terms:
                for r, c in enumerate(transfer(b, j, s, e)):
                    a = u, r+shift, i
                    c *= factor
                    if a in ind:
                        H[e, row, ind[a]] += c
                        assert c*d[ind[a]] % d[row] == 0
                    else:
                        assert c % d[row] == 0
    v = np.array([int(i == j == 0) for _, i, j in g])
    assert np.array_equal((H[0] @ v) % d, v)
    return H, d, v


def orbit(b, prime, k):
    H, d, v = halves(b, prime, k)
    states = [v]
    seen = {tuple(v): 0}
    edges = []
    for s in states:
        row = []
        for t in (H @ s) % d:
            key = tuple(t)
            if key not in seen:
                seen[key] = len(states)
                states.append(t)
            row.append(seen[key])
        edges.append(row)
    return np.array(states), np.array(edges), d


def relabel(a):
    return np.unique(a, axis=0, return_inverse=True)[1].reshape(-1)


def minimize(y, T):
    # Equivalence is equality of P after every possible digit word.
    labels = relabel(y)
    while True:
        refined = relabel(np.column_stack([labels, labels[T]]))
        if refined.max() == labels.max():
            break
        labels = refined
    I = np.unique(labels, return_index=True)[1]
    assert np.array_equal(labels[T], labels[T[I]][labels])
    return labels, I


def graph(b, prime, k):
    S, T, d = orbit(b, prime, k)
    L, I = minimize(S[:, 0], T)
    t = L[T[I]]
    p = S[I, 0]
    sink, = np.where((t == np.arange(len(t))[:, None]).all(1) & (p == 0))[0]
    root = L[0]
    assert t[root, 0] == root
    A = csr_matrix((np.ones(t.size, int), (np.repeat(np.arange(len(t)), b),
                                          t.ravel())), shape=(len(t), len(t)))
    _, labels = connected_components(A, connection='strong')
    components = {}
    for i, c in enumerate(labels):
        if i != sink:
            components.setdefault(c, []).append(i)
    assert len(np.where(labels == labels[sink])[0]) == 1
    print(f"({b},{prime**k}) weighted={len(T)}, observable={len(t)}, "
          f"active={len(t)-1}, active SCCs={dict(Counter(map(len, components.values())))}")
    if b == 4:
        six = S[:, d == prime**k]
        six_labels = relabel(six)
        reps = np.unique(six_labels, return_index=True)[1]
        assert np.array_equal(six_labels[T], six_labels[T[reps]][six_labels])
        assert np.array_equal(L[reps][six_labels], L)
        print("  six-tally states, of which silent:", len(reps), int((L[reps] == sink).sum()))
    return A, t, p, sink, root, labels, components


x, y = sy.symbols('x y')


def char(A, g):
    return sy.Poly(sy.Matrix(A[g][:, g].toarray()).charpoly(x).as_expr(), x)


def verify(b, prime):
    low = {2: sy.Rational(19, 10), 3: sy.Rational(28, 10), 4: sy.Rational(37, 10)}[b]
    prime_graph = graph(b, prime, 1)
    A, t, p, sink, root, labels, groups = prime_graph
    base, = groups.values()
    assert root in base and A[root, root] > 0
    f = char(A, base)
    assert f.count_roots(low, b) == 1 and f.eval(b) != 0
    factor, = [h for h, _ in sy.factor_list(f)[1] if h.count_roots(low, b)]
    assert factor.is_irreducible
    folded = sy.expand((-1)**factor.degree()*factor.as_expr()*factor.as_expr().subs(x, -x))
    q = sy.Poly(sum(a*y**(i//2) for (i,), a in sy.Poly(folded, x).terms()), y)
    assert folded == q.as_expr().subs(y, x**2) and q.is_irreducible
    # The rational interval here is for display only.
    interval, = [r for r, mult in factor.intervals(eps=sy.Rational(1, 10**22)) if r[0] > low]
    mu = sum(interval)/2
    print("  p =", factor.as_expr(), "\n  q =", q.as_expr())
    print("  full radius, dimension (rounded):", (mu**2).evalf(16),
          (2*sy.log(mu)/sy.log(b)).evalf(16))

    A, t, p, sink, root, labels, groups = graph(b, prime, 2)
    U = groups[labels[root]]
    proj, reps = minimize(p % prime, t)
    assert len(reps) == len(base)+1
    assert set(U) == set(np.flatnonzero(proj != proj[sink]))
    assert A[root, root] > 0
    # Identify the projected graph with the prime graph digit by digit.
    _, t0, p0, sink0, root0, _, _ = prime_graph
    iso = {int(proj[root]): int(root0)}
    order = list(iso)
    for v in order:
        assert p[reps[v]] % prime == p0[iso[v]]
        for r, s in zip(proj[t[reps[v]]], t0[iso[v]]):
            if r not in iso:
                iso[r] = s
                order.append(r)
            assert iso[r] == s
    assert len(iso) == len(set(iso.values())) == len(t0) and iso[proj[sink]] == sink0

    V, = [g for g in groups.values() if len(g) == len(base)]
    assert np.any(A.diagonal()[V] > 0) and char(A, V) == f
    diag = A.diagonal()
    assert all(int(diag[g[0]]) < low for g in groups.values() if len(g) == 1)
    others = {}
    for g in groups.values():
        if g is U or g is V or len(g) == 1:
            continue
        h = char(A, g)
        assert h.count_roots(low, b) == 0
        others[len(g)] = sy.factor(h.as_expr())
    assert not any(labels[j] != labels[V[0]] and j != sink for i in V for j in t[i])
    print("  dominant blocks, direct edges, lesser nontrivial factors:",
          len(U), len(V), int(A[U][:, V].sum()), others)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O to keep the assertions enabled.")
    for b, prime in ((2, 2), (4, 2), (3, 3)):
        verify(b, prime)
    print("All exact spectral checks passed.")
