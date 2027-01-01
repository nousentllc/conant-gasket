"""Binary cyclic sheet sweeps, settling and exact volume. Python 3, no imports
outside the standard library. Binary matrix rows are stored as integers.
"""
from fractions import Fraction
from functools import cache
from itertools import product


@cache
def names(D):
    return [(i, a) for i in range(D) for a in product(range(3), repeat=D)]


@cache
def matrix(D, j, e):
    # t = basis index two. The two tables store images of columns.
    A = ([0], [2], []) if e == 0 else ([0, 1], [2], [])
    B = ([], [0, 1], [2]) if e == 0 else ([0], [0, 2], [2])
    index = {v: i for i, v in enumerate(names(D))}
    out = [0]*len(index)
    for c, (i, a) in enumerate(names(D)):
        paths = [(i, A)]
        if (i+1) % D == j:
            paths.append((j, B))
        for target, F in paths:
            for k in F[a[j]]:
                b = a[:j] + (k,) + a[j+1:]
                out[index[target, b]] ^= 1 << c
    return out


def combine(x, rows):
    r = 0
    while x:
        k = x & -x
        r ^= rows[k.bit_length()-1]
        x -= k
    return r


def run(D, digits, initial=None):
    v = initial if initial is not None else [1 << i for i in range(len(names(D)))]
    for step, e in enumerate(digits):
        v = [combine(x, v) for x in matrix(D, step % D, int(e))]
    return v


def frame(D):
    return sum(1 << i for i, (_, a) in enumerate(names(D)) if not any(a))


def check_word(D, word):
    z = 1 << (len(names(D))-1)
    W = run(D, word)
    assert not any(W[:-1]) and W[-1] & z
    outputs = set()
    for digits in product((0, 1), repeat=D):
        row = combine(W[-1], run(D, digits))
        outputs.add((row & frame(D)).bit_count() % 2)
    assert outputs == {0, 1}
    print("D =", D, "rank-one word of", len(word)//D, "sweeps. Both frame outcomes.")


def check_pulses(D):
    # Simultaneously execute all D pure-constant inputs on the unquotiented space.
    C = [(1 << i) if not any(a) else 0 for i, a in names(D)]
    for j in range(D):
        for count in ((2, 3) if D >= 4 else (2,)):
            word = [0]*(6*D)
            word[D+j] = word[D+j+1] = 1
            if count == 3:
                word[j+2] = 1
            out = run(D, word, C)
            expected = C.copy()
            expected[3**D*((j+1) % D)] ^= 1 << ((j-1) % D)
            if count == 3:
                expected[3**D*((j+2) % D)] ^= (1 << j) ^ (1 << ((j-1) % D))
            assert out == expected
    # Test the K_1 prefix. After the zeros take the difference from the
    # constant component. The hidden residual must flow to z with coefficient one.
    state = [int(i == 0) for i in range(len(C))]
    state = run(D, '1'*D + '0'*(5*D), state)
    residual = [0 if not any(a) else value for value, (_, a) in zip(state, names(D))]
    assert run(D, '0'*(2*D)+'1'*(2*D), residual) == [0]*(len(C)-1) + [1]
    print("D =", D, "pulse gates and hidden-tensor witness checked.")


def orbit(D):
    full = [run(D, w) for w in product((0, 1), repeat=D)]
    z = 1 << (len(names(D))-1)
    states, seen, T = [z], {z: 0}, []
    for s in states:
        row = []
        for H in full:
            v = combine(s, H)
            if v not in seen:
                seen[v] = len(states)
                states.append(v)
            row.append(seen[v])
        T.append(row)
    start = frame(D)
    return T, [(s & start).bit_count() % 2 == 0 for s in states]


def reach(i, T):
    seen, todo = {i}, [i]
    for v in todo:
        for j in T[v]:
            if j not in seen:
                seen.add(j)
                todo.append(j)
    return seen


def share(D, denominator, active, expected):
    T, even = orbit(D)
    n, b = len(T), 1 << D
    incoming = [[] for _ in T]
    for i, row in enumerate(T):
        for j in row:
            incoming[j].append(i)

    def push(v):
        return [sum(v[i] for i in col) for col in incoming]

    # Integer power counts only propose a candidate. No mixing estimate is used.
    a = [1] + [0]*(n-1)
    for _ in range(400):
        a = push(a)
    total = b**400
    w = [(x*denominator + total//2)//total for x in a]
    assert sum(w) == denominator and push(w) == [b*x for x in w]
    support = {i for i in range(n) if w[i]}
    assert len(support) == active
    s = min(support)
    assert reach(s, T) == support and len(reach(s, incoming)) == n
    fraction = Fraction(sum(x for x, good in zip(w, even) if good), denominator)
    assert fraction == expected
    print("D =", D, "reverse rows", n, "recurrent", active, "share", fraction)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O to enable certificate checks.")
    check_word(2, '1011100100100000')
    check_word(3, '000011000110010' + '000'*5 + '011110010010000100011001000')
    for dim in range(3, 7):
        check_pulses(dim)
    share(2, 480, 48, Fraction(17, 40))
    share(3, 63734251872256, 440, Fraction(294619023251, 569055820288))
