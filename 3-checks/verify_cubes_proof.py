#!/usr/bin/env python3
"""Theorem 11.3 (cubes): every step of the proof in the paper, run on the rule.

Part 1: the parity system on the moments of order <= 2 along each axis.  The
        settling word of the proof is built exactly as the text describes it.
Part 2: the integer moment system: the weight lemma, the forcing words, and the
        two final sweeps, on random states.
Fields are numbered 0..D-1, with 0 standing for F_D.  The cut across axis k
(1..D) adds to field k mod D from field (k-1) mod D.
"""
import itertools, random
import numpy as np

# ---------------------------------------------------------------- part 1
A = [np.array([[1, 0, 0], [e, 0, 0], [0, 1, 0]], np.uint8) for e in (0, 1)]
B = [np.array([[e, 1, 0], [0, (1 + e) % 2, 0], [0, e, 1]], np.uint8) for e in (0, 1)]
a_, v_, t_ = np.array([1, 0, 0]), np.array([1, 1, 0]), np.array([0, 0, 1])

def run(D, S, word):
    """S has shape (D, 3,...,3, n): n states side by side.  word: list of digits, one per cut."""
    for time, e in enumerate(word):
        k = time % D + 1
        along = lambda M, X: np.moveaxis(np.tensordot(M, X, axes=(1, k - 1)), 0, k - 1) & 1
        new = np.stack([along(A[e], S[f]) for f in range(D)])
        new[k % D] ^= along(B[e], S[(k - 1) % D]).astype(new.dtype)
        S = new
    return S

def particle(D, field, letters):
    X = np.array(1)
    for l in letters:
        X = np.multiply.outer(X, {'a': a_, 'v': v_, 't': t_}[l])
    S = np.zeros((D,) + (3,) * D, np.uint8)
    S[field % D] = X % 2
    return S

stack = lambda L: np.stack(L, axis=-1)
rank2 = lambda M: _rank(M)
def _rank(M):
    rows = [int("".join(map(str, r)), 2) for r in M]
    r = 0
    while rows:
        p = rows.pop()
        if p:
            r += 1; h = p.bit_length() - 1
            rows = [x ^ p if x >> h & 1 else x for x in rows]
    return r

SETTLE = {}
def check_settling(D):
    Z, O = [0] * D, [1] * D
    sweep_one = lambda r: [int(j == r) for j in range(1, D + 1)]
    L = lambda r: sweep_one(r) + Z + Z
    U = O + Z + Z
    K = [particle(D, i, 'a' * D) for i in range(1, D + 1)]          # K_1 .. K_D
    H = sum(particle(D, i, 'v' * i + 'a' * (D - i)) for i in range(1, D + 1)) % 2
    J = sum(K) % 2
    basis = K + [H]                                                  # of P + <H>
    flat = stack(basis).reshape(-1, D + 1)
    def coords(S):                                                   # modulo the span T of particles with a t
        # quotient by T: keep orders <= 1 along every axis
        cut = (slice(None),) + (slice(0, 2),) * D
        Q = S[cut].reshape(-1, S.shape[-1])
        Bq = stack(basis)[cut].reshape(-1, D + 1)
        M = np.concatenate([Bq, Q], axis=1).astype(np.uint8)
        piv, r = [], 0
        for c in range(D + 1):
            i = next((i for i in range(r, len(M)) if M[i, c]), None)
            assert i is not None
            M[[r, i]] = M[[i, r]]
            for j in np.nonzero(M[:, c])[0]:
                if j != r: M[j] ^= M[r]
            r += 1; piv.append(c)
        assert not M[D + 1:, D + 1:].any(), "not in P + <H>"
        return M[:D + 1, D + 1:]                                     # (D+1) x n

    # step 1: two zero sweeps send everything into P + <H> (modulo T)
    parts = [particle(D, i, w) for i in range(1, D + 1) for w in itertools.product('av', repeat=D)]
    coords(run(D, stack(parts), Z + Z))
    # Z fixes K_i and sends H to H + J
    got = coords(run(D, stack(basis), Z))
    want = np.eye(D + 1, dtype=np.uint8); want[:D, D] = 1
    assert (got == want).all()
    # step 2: L_r is the identity on P and sends H to K_{r+1} + ... + K_D
    for r in range(1, D + 1):
        got = coords(run(D, stack(basis), L(r)))
        want = np.eye(D + 1, dtype=np.uint8); want[:, D] = 0; want[r:D, D] = 1
        assert (got == want).all(), ("L", r)
    if D < 3:
        return None
    # step 3: pulses
    def pulses(times):
        lead = 0
        while min(times) + lead * D < 0: lead += 1
        times = [t + lead * D for t in times]
        sweeps = max(times) // D + 4
        return [int(t in times) for t in range(sweeps * D)]
    E = lambda target, source: np.eye(D, dtype=np.uint8) ^ np.outer(np.arange(D) == target % D, np.arange(D) == source % D).astype(np.uint8)
    on_P = lambda word: exact_on_P(word)
    def exact_on_P(word):        # exact: nothing outside P may survive
        out = run(D, stack(K), word)
        M = np.zeros((D, D), np.uint8)
        for c in range(D):
            rest = out[..., c].copy()
            for i in range(D):
                if rest[((i + 1) % D,) + (0,) * D]:
                    M[i, c] = 1; rest ^= K[i]
            assert not rest.any(), "a pulse word left something outside P"
        return M
    idx = lambda i: (i - 1) % D                                      # K_i
    two, three = {}, {}
    for p in range(1, D + 1):
        w = pulses([p - 1, p])
        M = exact_on_P(w)
        assert (M == E(idx(p + 1), idx(p - 1))).all(), ("two pulses", p)
        two[p] = w
        if D % 2 == 0:
            w = pulses([D + p - 1, D + p, D + p + 1 - D])
            M = exact_on_P(w)
            want = np.eye(D, dtype=np.uint8)
            for tgt, src in ((p + 1, p - 1), (p + 2, p - 1), (p + 2, p)):
                want[idx(tgt), idx(src)] ^= 1
            assert (M == want).all(), ("three pulses", p)
            w3 = w + pulses([p - 1, p]) + two[p % D + 1] if p % D + 1 in two else None
    if D % 2 == 0:
        for p in range(1, D + 1):
            w = pulses([D + p - 1, D + p, p + 1]) + two[p] + two[p % D + 1]
            assert (exact_on_P(w) == E(idx(p + 2), idx(p - 1))).all(), ("distance three", p)
            three[p] = w
    # all elementary additions, as words
    words = {}
    for p in range(1, D + 1):
        words[(idx(p + 1), idx(p - 1))] = two[p]
        if D % 2 == 0:
            words[(idx(p + 2), idx(p - 1))] = three[p]
    grew = True
    while grew:
        grew = False
        for (c, b), w1 in list(words.items()):
            for (b2, a), w2 in list(words.items()):
                if b2 == b and a != c:
                    w = w1 + w2 + w1 + w2
                    if (c, a) not in words or len(w) < len(words[(c, a)]):
                        words[(c, a)] = w; grew = True
    assert len(words) == D * (D - 1)
    for (c, a), w in words.items():
        assert (exact_on_P(w) == E(c, a)).all()
    # step 4: a word that is not injective on P
    Mq = lambda word: coords(run(D, stack(K), word))                 # (D+1) x D
    u = Mq(U)
    assert u[D, D - 1] == 1, "U K_D has no H"
    if _rank(u[:D]) < D and _rank(u) < D:
        bad = U + L(D)
    else:
        found = None
        for r in range(1, D + 1):
            for pre in ([], Z):
                w = U + pre + L(r)
                M = Mq(w)
                assert not M[D].any()
                if _rank(M[:D]) < D:
                    found = w; break
            if found: break
        bad = found
    assert bad is not None
    # rank reduction on P
    mat = lambda word: Mq(word)[:D]
    vec = lambda n: np.array([n >> i & 1 for i in range(D)], np.uint8)
    T = mat(bad)
    ker = next(vec(n) for n in range(1, 2 ** D) if not (T @ vec(n) % 2).any())
    V, M = bad, T.copy()
    while M.any():
        y = next(M[:, c] for c in range(D) if M[:, c].any())
        # elementary additions that send y to ker
        def moves(x, z):
            x = x.copy(); seq = []
            i = next(i for i in range(D) if z[i])
            if not x[i]:
                j = next(j for j in range(D) if x[j]); x[i] ^= 1; seq.append((i, j))
            for j in range(D):
                if j != i and x[j] != z[j]:
                    x[j] ^= 1; seq.append((j, i))
            if x[i] != z[i]: raise AssertionError
            return seq
        g = []
        for m in moves(y, ker):
            g += words[m]
        V = V + g + bad
        M = (T @ (mat(g) @ M % 2)) % 2 if g else (T @ M) % 2
    assert not mat(V).any()
    # step 5: the whole word
    w = Z + Z + L(D) + V + Z + Z + O + O
    low = [particle(D, i, f) for i in range(1, D + 1) for f in itertools.product('avt', repeat=D)]
    out = run(D, stack(low), w).reshape(-1, len(low))
    z = particle(D, D, 't' * D).reshape(-1)
    zpos = int(np.nonzero(z)[0][0]); assert z.sum() == 1
    others = out.copy(); others[zpos] = 0
    assert not others.any(), "the settling word does not have image <z>"
    assert (run(D, stack([particle(D, D, 't' * D)]), Z + O)[..., 0].reshape(-1) == z).all()
    phi = lambda S: int(run(D, stack([S]), w)[..., 0].reshape(-1)[zpos])
    # both outcomes from the blank cube
    on = [phi(K[i]) for i in range(D)]
    if not any(on):
        S = run(D, stack([K[0]]), O + Z * 4)[..., 0]
        assert phi(S) == 1
    # reaching odd z when z vanishes on every pure constant: from K_1, a ones sweep and
    # three zero sweeps leave constants, the term l = (t v ... v in F_D), and a rest
    # that any single sweep kills
    ell = particle(D, D, 't' + 'v' * (D - 1))
    S = run(D, stack([K[0]]), O + Z * 3)[..., 0] ^ ell
    for i in range(D):
        if S[((i + 1) % D,) + (0,) * D]: S ^= K[i]
    for e in (Z, O):
        assert not run(D, stack([S]), e).any(), "the rest is not killed by one sweep"
    assert phi(ell) == 1
    # three zero sweeps send every particle with an a on some axis to constants
    blocked = [particle(D, i, f) for i in range(1, D + 1)
               for f in itertools.product('avt', repeat=D) if 'a' in f]
    out = run(D, stack(blocked), Z * 3)
    for n in range(out.shape[-1]):
        R_ = out[..., n].copy()
        for i in range(D):
            if R_[((i + 1) % D,) + (0,) * D]: R_ ^= K[i]
        assert not R_.any(), "blocked particle did not become constant"
    SETTLE[D] = w
    return len(w) // D, on

for D in (2, 3, 4, 5):
    res = check_settling(D)
    if D == 2:
        W = [(1, 0), (1, 1), (1, 0), (0, 1), (0, 0), (1, 0), (0, 0), (0, 0)]
        word = [d for pair in W for d in pair]
        low = [particle(2, i, f) for i in (1, 2) for f in itertools.product('avt', repeat=2)]
        out = run(2, stack(low), word).reshape(-1, len(low))
        zpos = int(np.nonzero(particle(2, 2, 'tt').reshape(-1))[0][0])
        out[zpos] = 0
        assert not out.any()
        print("D=2: steps 1 and 2 hold; the word W of Section 8 has image <z>")
    else:
        print(f"D={D}: every step holds; settling word of {res[0]} sweeps; image <z>; z on K_1..K_D: {res[1]}")

# ---------------------------------------------------------------- part 2
def rows(b, e, jmax, n):
    """R^b_{j,e} as integer coefficient vectors on x_0..x_{n-1}, j <= jmax."""
    memo = {}
    def R(j, e, shift):
        key = (j, e, shift)
        if key not in memo:
            r = {}
            if j == 0:
                if b:
                    r[shift + 1] = 1
                    if e: r[shift] = r.get(shift, 0) + 1
                else:
                    r[shift] = 1
            else:
                for part in (R(j - 1, 0, shift + 1), R(j - 1, 1, shift + 1)):
                    for i, c in part.items(): r[i] = r.get(i, 0) + c
                if e:
                    for i, c in R(j - 1, 0, shift).items(): r[i] = r.get(i, 0) + c
            memo[key] = r
        return memo[key]
    M = np.zeros((jmax + 1, n), dtype=object)
    for j in range(jmax + 1):
        for i, c in R(j, e, 0).items():
            if i < n: M[j, i] = c
    return M

def check_against_grid():
    """The rows against sheets on a line, drawn cell by cell."""
    for trial in range(200):
        n = random.randint(1, 5)
        f = [random.randint(-9, 9) for _ in range(n)]
        g = [random.randint(-9, 9) for _ in range(n)]
        def X(F): 
            out, s = [], 0
            for x in F: out.append(s); s += x
            return out
        def moments(F, jmax):
            L = [F]
            for _ in range(jmax): L.append(X(L[-1]))
            return L
        child = []
        for r in range(n):
            for e in (0, 1):
                child.append(f[r] + sum(g[:r]) + e * g[r])
        J = 5
        pf, pg, ch = moments(f, J + 1), moments(g, J + 1), moments(child, J)
        for e in (0, 1):
            R0, R1 = rows(0, e, J, J + 2), rows(1, e, J, J + 2)
            for j in range(J + 1):
                for r in range(n):
                    val = sum(R0[j, i] * pf[i][r] + R1[j, i] * pg[i][r] for i in range(J + 2))
                    assert val == ch[j][2 * r + e]
        for b in (0, 1):
            for e in (0, 1):
                R = rows(b, e, J, J + 2)
                for j in range(J + 1):
                    assert R[j, j + b] == 2 ** j and not any(R[j, j + b + 1:])
                    assert all(R[j, i] % 2 == 0 for i in range(J + 2) if i > j // 2 + b)

tri = lambda j: j * (j - 1) // 2

def sum01_identity(D, cut, random_state, mod, trials):
    """On L_D with every dormant field one power deeper, when the cuts of the
    sweep insert nothing mod 2^(D+1):
      zero sweep:  sum of F_D over orders 0,1 afterwards = 2^D F_D(2,...,2)
      ones sweep:  the colour inserted next = sum of F_D over orders 0,1 before."""
    top = 1 << (D + 1)
    lead = lambda k: (1,) * k + (0,) * (D - k)
    for _ in range(trials):
        x = random_state(D)
        for f in range(1, D):
            x[f] = x[f] * 2 % mod
        # zero sweep: cut k+1 inserts F_D(1^k 0^(D-k)); make those silent
        for k in range(D):
            x[0][lead(k)] = x[0][lead(k)] // top * top
        g = int(x[0][(2,) * D])
        y = x
        for k in range(1, D + 1):
            assert int(y[(k - 1) % D][(0,) * D]) % top == 0
            y = cut(y, k, 0)
        s01 = int(y[0][(slice(0, 2),) * D].sum()) % top
        assert s01 == (g << D) % top, "zero sweep identity"
        # ones sweep: cut k+1 inserts the sum of F_D over {0,1}^k; make those silent
        z = [a.copy() for a in x]
        for k in range(D):
            box = tuple(slice(0, 2) if i < k else 0 for i in range(D))
            total = int(np.sum(z[0][box])) % top
            z[0][lead(k)] = (z[0][lead(k)] - total) % mod
        want = int(z[0][(slice(0, 2),) * D].sum()) % top
        w = z
        for k in range(1, D + 1):
            assert int(w[(k - 1) % D][(0,) * D]) % top == 0
            w = cut(w, k, 1)
        assert int(w[0][(0,) * D]) % top == want, "ones sweep identity"

def check_integer(D, trials, seed=1):
    rng = random.Random(seed)
    # settle word of part 1 for this D, then D zero sweeps, repeated D times
    if D == 2:
        W = [(1, 0), (1, 1), (1, 0), (0, 1), (0, 0), (1, 0), (0, 0), (0, 0)]
        w0 = [d for pair in W for d in pair]
    else:
        w0 = SETTLE[D]
    Z, O = [0] * D, [1] * D
    force = (w0 + Z * D) * D
    extra = len(force) // D + 3 + D
    N = D + 4        # orders kept: rows j use x_0..x_{j+b}, and 2^j = 0 mod 2^(D+2) from j = D+2 on, so nothing is lost
    mod = 1 << (D + 2)
    mats = {(b, e): np.array(rows(b, e, N - 1, N) % mod, dtype=np.int64) for b in (0, 1) for e in (0, 1)}
    def cut(x, k, e):
        along = lambda M, X: np.moveaxis(np.tensordot(M, X, axes=(1, k - 1)) % mod, 0, k - 1)
        new = [along(mats[0, e], x[f]) for f in range(D)]
        new[k % D] = (new[k % D] + along(mats[1, e], x[(k - 1) % D])) % mod
        return new
    idx = np.indices((N,) * D)
    def weight(phase, f):                   # phase k: axis k is cut next
        w = 0
        for ax in range(1, D + 1):
            shifted = False
            if f != (phase - 1) % D:
                i = f if f else D
                m = phase
                while True:
                    if (m - 1) % D + 1 == ax: shifted = True
                    if (m - 1) % D + 1 == i: break
                    m += 1
            w = w + (idx[ax - 1] + shifted) * (idx[ax - 1] + shifted - 1) // 2
        return w
    W_ = {(p, f): weight(p, f) for p in range(1, D + 1) for f in range(D)}
    keep = tuple(slice(0, D + 3) for _ in range(D))
    def in_layer(x, phase, h):
        return all((x[f][keep] % (1 << np.maximum(h - W_[phase, f][keep], 0)) == 0).all() for f in range(D))
    def random_state(h):
        return [np.array([rng.randrange(mod) for _ in range(N ** D)], dtype=np.int64).reshape((N,) * D)
                * (1 << np.maximum(h - W_[1, f], 0)) % mod for f in range(D)]
    # weight lemma: one cut keeps L_h
    for t in range(trials):
        for h in range(1, D + 2):
            x = random_state(h)
            for k in range(1, D + 1):
                x = cut(x, k, rng.randrange(2))
                assert in_layer(x, k % D + 1, h), "weight lemma"
    sum01_identity(D, cut, random_state, mod, trials)
    # the field left behind by a silent cut is one power deeper
    for t in range(trials):
        x = random_state(D)
        x[0][(0,) * D] = x[0][(0,) * D] * 2 % mod       # the inserted colour is silent
        for f in range(1, D):
            x[f] = x[f] * 2 % mod
        y = cut(x, 1, rng.randrange(2))                 # old predecessor is field 0, now dormant
        for f in range(D):
            if f != 1 % D:
                assert ((y[f][keep] % (1 << np.maximum(D + 1 - W_[2, f][keep], 0))) == 0).all(), "shed"
    seen = {0: 0, 1: 0}
    zz = (2,) * D
    for t in range(trials):
        x = random_state(0)
        for time, e in enumerate(force):
            x = cut(x, time % D + 1, e)
        assert in_layer(x, 1, D), "forcing L_D"
        odd = int(x[0][zz]) % 2
        seen[odd] += 1
        if not odd:
            y = x
            for time, e in enumerate(force):           # one more promotion for an even state
                y = cut(y, time % D + 1, e)
            assert in_layer(y, 1, D + 1), "even state does not reach L_{D+1}"
        else:                                          # three sweeps must show a colour
            y, shown = x, False
            for time, e in enumerate(Z + Z + O + [0]):
                k = time % D + 1
                shown |= int(y[(k - 1) % D][(0,) * D]) % (1 << (D + 1)) != 0
                y = cut(y, k, e)
            assert shown, "odd state stayed silent"
    return seen

check_against_grid()
print("transfer rows agree with sheets drawn cell by cell; top coefficient 2^j; parity reach j//2+b")
for D in (2, 3):
    seen = check_integer(D, 40 if D == 2 else 4)
    print(f"D={D}, integers: weight lemma, shed bound, sum identities, forcing word and both endings hold; parities seen {seen}")
