"""Exact checks for Towers.md. Uses the transfer in verify_folding.py."""
from fractions import Fraction
from verify_folding import halves, orbit, comb
import numpy as np
if not __debug__:
    raise RuntimeError("Enable assertions")
S,T,d=orbit(6,2,1)
W=np.any(S,axis=1).astype(np.int64)
for n in range(12):
    V=W[T]
    W=np.minimum(2*V[:,:2].sum(axis=1), V[:,:4].sum(axis=1))
assert len(S)==48 and np.array_equal(W>0,np.any(S,axis=1))
for k in (2,4):
    r=min(Fraction(int(sum(W[j] for j in row[:k])),k*int(w)) for w,row in zip(W,T) if w)
    print("Digit count",k,"minimum ratio",r)
    assert r>Fraction(19,20)
assert Fraction(19,20)**4>Fraction(3,4)
S2=orbit(2,2,1)[0]
span={0}
for r in S2:
    v=sum(int(x)<<i for i,x in enumerate(r))
    span|={u^v for u in span}
assert len(span)==64
def line(v,e):
    x,y=v
    return (e*x+y)%2,(comb(e,2)*x+(1+e)*y)%2
for v in [(1,0),(0,1),(1,1)]:
    for k in (2,4):
        for l in (2,4):
            cnt=sum(any(line(line(v,e),f)) for e in range(k) for f in range(l))
            assert 4*cnt<=3*k*l
H,d,v=halves(6,2,2)
g=[(t,i,j) for t in range(2) for i in range(3) for j in range(3)
   if comb(i+t,2)+comb(j,2)<2]
I=[g.index(key) for key in [(0,2,0),(0,2,1),(0,0,2),(0,1,2)]]
J=[j for j in range(len(g)) if d[j]==2 and j not in I]
for e,m in enumerate(H):
    assert not (m[J][:,d==2]%2).any()
    assert (m[I][:,I]%2==np.array([[0,0,e,1],[0,0,comb(e,2),1+e],[1,0,0,0],[0,1,0,0]])%2).all()
print("Full binary span, higher-layer transitions and line survival passed.")
