"""Independent row calculations with explicit trit tuples. Python 3."""
import ast
import sys
from itertools import product


def entries(d, axis, e, names):
    # Tuples give the nonzero input trits for each output trit.
    copied = ((0,), (0,) if e else (), (1,))
    added = ((0, 1) if e else (1,), () if e else (1,), (1, 2) if e else (2,))
    ix = {key: i for i, key in enumerate(names)}
    for field, coord in names:
        trit = coord[axis]
        def col(f, a):
            v = coord[:axis] + (a,) + coord[axis+1:]
            return ix[f, v]
        row = [col(field, a) for a in copied[trit]]
        if field == axis:
            row.extend(col((field-1) % d, a) for a in added[trit])
        yield row


def xor_sum(row, v):
    value = 0
    for i in row:
        value ^= v[i]
    return value


def check(d, source):
    w = ast.literal_eval(next(source))
    assert set(w) <= {0, 1} and len(w) % d == 0
    names = [(i, a) for i in range(d) for a in product(range(3), repeat=d)]
    n = len(names)
    tables = {}
    for j in range(d):
        for e in (0, 1):
            table = list(entries(d, j, e, names))
            tables[j, e] = table
            if d == 6:
                continue
            columns = [0]*n
            for ix, row in enumerate(table):
                assert int(next(source)) == sum(1 << i for i in row)
                for i in row:
                    columns[i] ^= 1 << ix
            for col in columns:
                assert int(next(source)) == col
    M = [1 << i for i in range(n)]
    for k, e in enumerate(w):
        M = [xor_sum(row, M) for row in tables[k % d, e]]
    if d < 6:
        for row in M:
            assert int(next(source)) == row
    else:
        assert [int(next(source)) for _ in range(6)] == [
            (M[-1] >> (729*i)) & ((1 << 729)-1) for i in range(6)]
    assert not any(M[:-1]) and M[-1] >> (n-1) == 1
    frame = [int(not any(a)) for _, a in names]
    prefixes = {}
    for digits in product((0, 1), repeat=d):
        s = frame
        for axis, e in enumerate(digits):
            s = [xor_sum(row, s) for row in tables[axis, e]]
        tag = (M[-1] & sum(t << i for i, t in enumerate(s))).bit_count() % 2
        prefixes.setdefault(tag, ''.join(map(str, digits)))
    assert set(prefixes) == {0, 1}
    if d == 6:
        print(f"D=6 n={n} levels={len(w)//6} verified rank one independently "
              f"and matched all 6 final row chunks. Prefixes 0={prefixes[0]} 1={prefixes[1]}.")
        return
    print(f"D={d} n={n} levels={len(w)//d} matched {2*d*n} scalar columns, "
          f"{2*d*n} packed rows and {n} word rows. Prefixes 0={prefixes[0]} 1={prefixes[1]}.")


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Run without -O so checks stay enabled.")
    with open(sys.argv[1]) as f:
        for d in (2, 3, 4, 5, 6):
            check(d, f)
        assert not f.read().strip()
