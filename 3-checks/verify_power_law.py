"""Finite checks for the theorem "A power of k" (b = 2), in exact arithmetic.

1. tau from the half-step rule  tau(x,y) = eps(x) / (1 + eps(x) tau(y, sqrt x))
   solves the full-step equation that defines tau in the paper.
2. The bound on the denominators of tau.
3. The drift inequality for all entries of the four operators with output indices up to 16.
4. The square 0..3 modulo 2: closed, one conserved parity, and the word of 8 levels.
5. The constants.
Python standard library only. Runs in about a minute."""
from fractions import Fraction as Fr
from math import comb, log, sqrt, floor
from itertools import product
N = 17                      # indices 0..N-1

def v2(x):
    if x == 0: return 10**9
    n, d, k = abs(x.numerator), x.denominator, 0
    while n % 2 == 0: n //= 2; k += 1
    while d % 2 == 0: d //= 2; k -= 1
    return k

def mul1(a, b):
    c = [Fr(0)]*N
    for i, s in enumerate(a):
        if s:
            for j in range(N-i): c[i+j] += s*b[j]
    return c

half = [Fr(1)]
for m in range(1, N+1): half.append(half[-1]*(Fr(1, 2)-(m-1))/m)
inv = [Fr(1)]
for m in range(1, N+1): inv.append(inv[-1]*(Fr(-1, 2)-(m-1))/m)
eps = [half[m]-inv[m] for m in range(N)]          # sqrt x - 1/sqrt x in lambda = x - 1
root = [Fr(0)]+half[1:N]                          # sqrt x - 1
pw = [[Fr(1)]+[Fr(0)]*(N-1)]
for _ in range(N-1): pw.append(mul1(pw[-1], root))

def mul(A, B):
    C = [[Fr(0)]*N for _ in range(N)]
    for i in range(N):
        for j in range(N):
            a = A[i][j]
            if a:
                for k in range(N-i):
                    for l in range(N-j):
                        b = B[k][l]
                        if b: C[i+k][j+l] += a*b
    return C

def over_one_plus(num, D):
    """num / (1 + D), D without constant term"""
    Q = [[Fr(0)]*N for _ in range(N)]
    nz = [(k, l, D[k][l]) for k in range(N) for l in range(N) if D[k][l]]
    assert all(k or l for k, l, _ in nz)
    for s in range(2*N-1):
        for i in range(max(0, s-N+1), min(N, s+1)):
            j = s-i
            Q[i][j] = num[i][j]-sum(d*Q[i-k][j-l] for k, l, d in nz if k <= i and l <= j)
    return Q

X = [[eps[i] if j == 0 else Fr(0) for j in range(N)] for i in range(N)]
Y = [[eps[j] if i == 0 else Fr(0) for j in range(N)] for i in range(N)]
tau = [[Fr(0)]*N for _ in range(N)]
while True:                                       # fixed point of the half-step rule
    G = [[sum(tau[j][k]*pw[k][i] for k in range(i+1)) for j in range(N)] for i in range(N)]  # tau(y, sqrt x)
    new = over_one_plus(X, mul(X, G))
    if new == tau: break
    tau = new
R = [[sum(tau[k][l]*pw[k][i]*pw[l][j] for k in range(i+1) for l in range(j+1)) for j in range(N)] for i in range(N)]
E = over_one_plus(X, mul(Y, R))
assert over_one_plus(X, mul(Y, E)) == tau
print("1. half-step rule solves the full-step equation, to degree", N-1, "in each variable")

bad = [(p, q) for p in range(1, N) for q in range(N) if tau[p][q] and 2*v2(tau[p][q]) < -(4*p+2*q-4+p*q)]
assert not bad and not any(tau[0])
print("2. denominators of tau: bound holds to index", N-1)

T = lambda i: i*(i-1)//2
def poly(e, s):                                   # (1+l)^e (2+l)^s
    return [sum(comb(e, r)*comb(s, m-r)*2**(s-m+r) for r in range(e+1) if 0 <= m-r <= s) for m in range(s+e+1)]
def Jm(e):                                        # scaled matrices [output][input]
    M = [[Fr(0)]*(N+1) for _ in range(N)]
    if e: M[0][0] = Fr(1)
    for i in range(1, N+1):
        for m, c in enumerate(poly(1+e, i-1)):
            a = i-1+m
            if a < N: M[a][i] = Fr(c)*Fr(2)**(T(a)-T(i))
    return M
def Pm(e):
    M = [[Fr(0)]*(N+1) for _ in range(N)]
    for i in range(N+1):
        for m, c in enumerate(poly(e, i)):
            a = i+m
            if a < N: M[a][i] = Fr(c)*Fr(2)**(T(a)-T(i))
    return M
J, P = [Jm(0), Jm(1)], [Pm(0), Pm(1)]
ts = [[tau[p][q]*2**(T(p)+T(q)) for q in range(N)] for p in range(N)]
d = lambda a, c: max(0, max(a, c)-3)
count, slack, sq = 0, 99, {}
for e, f in product((0, 1), repeat=2):
    for i in range(N+1):
        for l in range(N+1):
            jc = [(a, J[e][a][i]) for a in range(N) if J[e][a][i]]
            pc = [(c, P[f][c][l]) for c in range(N) if P[f][c][l]]
            out = {}
            for a in range(N):
                for c in range(N):
                    s = J[e][a][i]*J[f][c][l]+P[e][a][i]*P[f][c][l]
                    for a1, u in jc:
                        if a1 < a:
                            for c1, w in pc:
                                if c1 <= c and ts[a-a1][c-c1]:
                                    s += ts[a-a1][c-c1]*u*w*2**((a-a1)*a1+(c-c1)*c1)
                    if s:
                        t = v2(s); assert t >= 0
                        count += 1; slack = min(slack, max(0, d(i, l)-1)+t-d(a, c))
                        if max(a, c, i, l) <= 3: out[a, c] = t == 0
            if max(i, l) <= 3: sq[e, f, i, l] = sum(1 << (4*a+c) for (a, c), o in out.items() if o)
assert slack >= 0
print("3. drift inequality:", count, "nonzero entries, least slack", slack)

def act(dig, x):
    y = 0
    for i in range(4):
        for l in range(4):
            if x >> (4*i+l) & 1: y ^= sq[dig+(i, l)]
    return y
digs = list(product((0, 1), repeat=2)); par = lambda m, x: bin(m & x).count('1') % 2
cons = [m for m in range(1, 1 << 16) if all(par(m, act(g, 1 << s)) == (m >> s & 1) for g in digs for s in range(16))]
K = sum(1 << (4*a+c) for a in (2, 3) for c in (2, 3)); assert cons == [K]
word = [(0,0),(0,0),(1,0),(0,1),(0,1),(1,1),(0,0),(1,0)]
def run(w, x):
    for g in w: x = act(g, x)
    return x
assert all((run(word, 1 << s) != 0) == bool(K >> s & 1) for s in range(16))
assert len({run(word, 1 << s) for s in range(16) if K >> s & 1}) == 1
print("4. square 0..3: one conserved parity; the word of 8 levels kills every even vector")

c = Fr(1, 5*4**64); B = 22+8*4**8*16; A = 1+2*B/c
for n in range(1, 2000):
    r = (13+sqrt(148+24*(n*n+n)))/3
    assert floor(r)+7 <= 16*n and r-3 <= 6*n
print("5. B =", B, " delta = %.3e" % (float(c)/4/log(A)))
