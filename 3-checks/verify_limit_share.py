"""Eight colours: the share of the bubbles as b = 4k+2 grows, and the final class of the never-white part for b = 2.
Needs numpy, scipy, sympy.  Run: python3 verify_limit_share.py   (a few seconds)

For b >= 6 the matrices modulo 2 depend only on the digits modulo 4 and on b modulo 8.  With digits uniform modulo 4 both classes of b give one limit.
"""
from fractions import Fraction as Fr
import itertools, numpy as np, exact_shares as E
from verify_classification import system
full=E.system
E.system=lambda b,q,K: full(b,q,K,list(itertools.product(range(4),repeat=2)))
want=Fr(12639196911909413324611,24216712099596835563872)
for b in (6,10):
    n0,C,N,f,A,z,rhs,bits=E.exact_share(b,8,2); print('b = %d with digits uniform modulo 4: share' % b, f, '=', round(float(f), 10)); assert f == want
E.system=full
for b in (18,22):
    n0,C,N,f,A,z,rhs,bits=E.exact_share(b,8,2); print('b = %d: share' % b, round(float(f), 10))
# 151 states: b=2,m=8, all sums observable, start blank page, terminal class with z odd
Ms,leak=system(2,8,4); assert leak==0
n=5; ix=lambda t,i,j:(t*n+i)*n+j; need={ix(0,0,0),ix(1,0,0),ix(0,1,0)}
D=[Ms[k] for k in sorted(Ms)]
while True:
    m2=need.union(*(np.nonzero(M[k])[0].tolist() for M in D for k in need))
    if m2==need: break
    need=m2
need=sorted(need); D=[M[np.ix_(need,need)] for M in D]
O=[np.eye(len(need),dtype=int)[need.index(ix(0,0,0))], np.eye(len(need),dtype=int)[need.index(ix(1,0,0))]+np.eye(len(need),dtype=int)[need.index(ix(0,1,0))]]
s=np.zeros(len(need),int); s[need.index(ix(0,0,0))]=s[need.index(ix(1,0,0))]=1
rng=np.random.default_rng(0)
zi=need.index(ix(0,2,2)); base=s.copy()
while True:
    s=base.copy()
    for _ in range(400): s=D[rng.integers(4)]@s%8
    if s[zi]%2: break
# observables: a finite signature
rows=[]; key=set(); todo=[o%8 for o in O]
while todo:
    o=todo.pop()
    if tuple(o) in key: continue
    key.add(tuple(o)); rows.append(o); todo+= [o@M%8 for M in D] if len(key)<4000 else []
Ob=np.unique(np.array(rows),axis=0)
sig=lambda s: tuple((Ob@s%8).tolist())
S={sig(s):0}; L=[s]; E_=[]
i=0
while i<len(L):
    for M in D:
        t=M@L[i]%8; q=sig(t)
        if q not in S: S[q]=len(L); L.append(t)
        E_.append((i,S[q]))
    i+=1
import scipy.sparse as ss
from scipy.sparse.csgraph import connected_components
k,l=connected_components(ss.csr_matrix((np.ones(len(E_)),tuple(zip(*E_))),shape=(len(L),)*2),directed=True,connection='strong')
leave={l[x] for x,y in E_ if l[x]!=l[y]}; sinks=[c for c in range(k) if c not in leave]
print('b = 2, m = 8, never-white part: final class of', [int((l == c).sum()) for c in sinks], 'states'); assert [int((l == c).sum()) for c in sinks] == [151]
idx=[i for i in range(len(L)) if l[i]==sinks[0]]; pos={i:a for a,i in enumerate(idx)}; N=len(idx)
T=np.zeros((N,N))
for x,y in E_:
    if x in pos: T[pos[x],pos[y]]+=.25
A=T.T-np.eye(N); A[-1]=1; r=np.zeros(N); r[-1]=1; pi=np.linalg.solve(A,r)
from collections import Counter
c=Counter()
for a,i in enumerate(idx): c[int(O[0]@L[i]%8),int(L[i][need.index(ix(1,0,0))]%8)]+=pi[a]
want = {(0,0): 1451/6211, (0,4): 4760/18633, (4,0): 4760/18633, (4,4): 4760/18633}
print('long-run probabilities of (P, R):', {k: round(float(v), 10) for k, v in sorted(c.items())}); assert set(c) == set(want) and all(abs(c[k] - want[k]) < 1e-10 for k in want)
print('ALL CHECKS PASSED')
