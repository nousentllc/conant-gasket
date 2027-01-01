"""Find a collision for the same six probes at precision four by exact finite-horizon evaluation."""
import runpy
from itertools import product
import numpy as np
if not __debug__: raise RuntimeError("Enable assertions")
compute=runpy.run_path('R11-grid.py')['compute']
def words(k):
    for d in range(k+1):
        yield from product(range(4),repeat=d)
def label(w):
    return ' '.join(format(i,'02b') for i in w) or 'empty'
# Each paired letter is written as a two-bit integer with x first.
six=[(2*int(e[0])+int(f[0]),2*int(e[1])+int(f[1]))
     for e in ('00','01','10') for f in ('00','11')]
def test(k,N):
    assert N>k+2
    M,tau=compute(N)
    T=[np.array(M[i],dtype=np.int64)%4 for i in range(4)]
    seed=np.array([tau[i,j] for i,j in product(range(N),repeat=2)],dtype=np.int64)
    seed[0]+=1
    rows=np.vstack([(T[b][0]@T[a])%4 for a,b in six]+[np.eye(N*N,dtype=np.int64)[0]]+
                   [T[a][0] for a in range(4)]+[(T[b][0]@T[a])%4 for a,b in product(range(4),repeat=2)])
    seen={}
    for w in words(k):
        v=seed
        for d in w:v=(T[d]@v)%4
        out=tuple(map(int,(rows@v)%4))
        sig=out[:6]
        if sig in seen and seen[sig][1]!=out[6:]:
            u,y=seen[sig]
            z=out[6:]
            j=next(i for i in range(len(y)) if y[i]!=z[i])
            return label(u),label(w),sig,label(list(words(2))[j]),y[j],z[j]
        seen[sig]=(w,out[6:])
k=6
w=test(k,k+3)
print(w,flush=True)
if w:
    assert test(k,k+4)==w
    print('checked two cutoffs',k+3,k+4)

# Independent check using unscaled integer picture arrays. The only
# inputs are the two addresses and the horizontal and vertical rule.
def sheet(depth):
    v=h=[[1]]
    for _ in range(depth):
        m=len(h)
        a=[[v[x//2][q] if x%2==0 else sum(h[x//2][:q+1])
          for q in range(m)] for x in range(2*m)]
        v=[[a[x][y//2] for y in range(2*m)] for x in range(2*m)]
        h=[[h[x//2][y//2] if y%2==0 else sum(a[t][y//2] for t in range(x+1))
          for y in range(2*m)] for x in range(2*m)]
    return h
def counts(h,w):
    def observe(s):
        x=y=0
        for pair in w+s:x,y=2*x+pair//2,2*y+pair%2
        return sum(h[x][:y+1])
    return tuple(observe(s) for s in six+[(0,1)])
h=sheet(6)
for prefix,value in [((0,2,1,1),2),((2,3,3,2),0)]:
    readings=counts(h,prefix)
    print('integer P at six probes and extra probe',label(prefix),readings)
    assert tuple(t%4 for t in readings)==(3,1,1,0,1,3,value)
