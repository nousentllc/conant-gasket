"""Reconstruct candidate settling words for D=4,5,6. Standard Python 3.10+.
Search takes place only in the quotient retaining orders zero and one.
A final check on the full space uses explicit trit-index rows. The Lean
witnesses are independent of these Python searches or tie-breaking order.
"""
from crosscheck import entries, xor_sum
from functools import cache
from itertools import product

@cache
def shape(D, j, full, lanes):
    b = 3 if full else 2
    f = b ** D * lanes
    stride = b ** (D - 1 - j) * lanes
    N = f * D
    m0 = ((1 << N) - 1) // sum((1 << stride * i for i in range(b)))
    return (f, stride, m0, m0 << stride, m0 << 2 * stride, (1 << f) - 1)

def step(x, D, j, e, full=False, lanes=1):
    f, s, m, n, h, u = shape(D, j, full, lanes)
    a, b = (x & m, x & n)
    y = (x >> (j - 1) % D * f & u) << j * f
    c, d = (y & m, y & n)
    z = a ^ d >> s ^ (a << s ^ c if e else d)
    if full:
        z ^= b << s ^ y & h ^ (d << s if e else 0)
    return z

def sweep(x, D, w, full=False, lanes=1):
    for i, c in enumerate(w):
        x = step(x, D, i % D, int(c), full, lanes)
    return x

def shortest(x, D, limit=50000):
    if not x:
        return ''
    out = {x: ''}
    todo = [x]
    for y in todo:
        prev = [(y, '')]
        for j in range(D):
            prev = [(step(t, D, j, e), p + str(e)) for t, p in prev for e in (0, 1)]
        for t, p in prev:
            if not t:
                return out[y] + p
            if t not in out:
                out[t] = out[y] + p
                todo.append(t)
        if len(out) > limit:
            break
    return None

def word(D):
    """Breadth-first searches on individual vectors of the binary quotient."""
    w = '0' * (3 * D - 1) + '1' + '0' * D
    C = [1 << i * 2 ** D for i in range(D)]
    while any(C):
        options = []
        for t in set(C):
            if t:
                u = shortest(t, D)
                if u:
                    options.append(u)
        if not options:
            raise ValueError(C)
        q = min(options, key=lambda a: len(a))
        print(D, 'segment', q, flush=True)
        C = [sweep(t, D, q) for t in C]
        w += q
    return w + '0' * (2 * D) + '1' * (2 * D)

def get_word(D):
    """Search on maps of the constant subspace, then remove redundant sweeps."""
    Z = '0' * D
    C = [1 << i * 2 ** D for i in range(D)]

    def keep(w):
        v = [sweep(x, D, w) for x in C]
        if not all((x == x & sum(C) for x in v)):
            return None
        V = tuple((sum(((x >> i * 2 ** D & 1) << i for i in range(D))) for x in v))
        return V
    w = Z * 2 + Z[:-1] + '1' + Z
    A = {}
    for bits in product('01', repeat=D):
        q = ''.join(bits) + Z * 2
        M = keep(q)
        if M is not None:
            A[M] = q
    for a in range(D):
        for l in range(1, 3):
            q = '1' * D + Z * l + '0' * a + '1' + '0' * (D - 1 - a) + Z * 2
            M = keep(q)
            if M is not None:
                A[M] = q

    def apply(x, M):
        y = 0
        for i, v in enumerate(M):
            if x >> i & 1:
                y ^= v
        return y

    def kill(x):
        obj = {x: []}
        todo = [x]
        for a in todo:
            for M in A:
                b = apply(a, M)
                if b not in obj:
                    obj[b] = obj[a] + [M]
                    todo.append(b)
                    if b == 0:
                        return obj[b]
        raise ValueError('unreachable')

    def space(states):
        s = {0}
        for x in states:
            s |= {x ^ a for a in s}
        return s
    S = space([1 << i for i in range(D)])
    while len(S) > 1:
        k = min((kill(x) for x in S if x), key=len)
        for M in k:
            w += A[M]
            S = {apply(x, M) for x in S}
    print('raw length', len(w), flush=True)
    i = 0
    while i < len(w):
        t = w[:i] + w[i + D:]
        n = D * 2 ** D
        X = ((1 << n * (n + 1)) - 1) // ((1 << n + 1) - 1)
        if not sweep(X, D, t, False, n):
            w = t
        else:
            i += D
    return w + Z * 2 + '1' * D * 2

def verify(D, w):
    names = [(i, a) for i in range(D) for a in product(range(3), repeat=D)]
    n = len(names)
    tables = {(j, e): list(entries(D, j, e, names)) for j in range(D) for e in (0, 1)}
    M = [1 << i for i in range(n)]
    for k, e in enumerate(w):
        M = [xor_sum(row, M) for row in tables[k % D, int(e)]]
    assert not any(M[:-1]) and M[-1] >> (n-1) == 1
    frame = [int(not any(a)) for _, a in names]
    prefixes = {}
    for digits in product((0, 1), repeat=D):
        v = frame
        for j, e in enumerate(digits):
            v = [xor_sum(row, v) for row in tables[j, e]]
        bit = (M[-1] & sum(t << i for i, t in enumerate(v))).bit_count() % 2
        prefixes.setdefault(bit, ''.join(map(str, digits)))
        if len(prefixes) == 2:
            break
    assert set(prefixes) == {0, 1}
    print("D", D, "levels", len(w)//D, "word", w, "prefixes", prefixes)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Please run without -O.")
    for dim in (4, 5, 6):
        verify(dim, word(dim) if dim < 6 else get_word(dim))
