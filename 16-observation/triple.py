from lift import *
from itertools import combinations,combinations_with_replacement
T=build(4);n=len(T)
A=[[(o,x),(o,y)] for o,x,y in T]
V=one(A)
for h in range(1,13):
    old=V;V=sweep(A,V)
    if h==12:
        assert len(old)==len(V)==180
        break
    if h<9:continue
    J,W,P=interpolate(V,n)
    assert len(W)==len(J)-1
    piv={next(i for i,x in enumerate(v) if x):v for v in W}
    l=[F(0)]*n
    l[J[next(iter(set(range(len(J)))-set(piv)))]]=F(1)
    for i,v in sorted(piv.items(),reverse=True):
        l[J[i]]=-sum(x*l[j] for j,x in zip(J,v))/v[i]
    for i,v in P.items():
        l[i]=-sum(v[j]**2*l[j] for j in J)/(v[i]**2)
    a=clear(l);idx=[i for i,x in enumerate(a) if x]
    assert sum(a)==0
    print('cuts',h,'pair null',[(i,a[i]) for i in idx])
    B=[[v[i] for i in idx] for v in P.values() if any(v[i] for i in idx)]
    assert all(sum(a[i]*x*y for i,x,y in zip(idx,b,c))==0 for b,c in pairs(B,2))
    # Find a single length-h event with nonzero third moment on null direction
    from collections import Counter
    def words(i,k):
        if k==0:return Counter({'':1})
        o,x,y=T[i]
        return Counter({str(o)+w:v for w,v in (words(x,k-1)+words(y,k-1)).items()})
    distrib=[words(i,h) for i in idx]
    print("restricted affine dimension",len(basis(B,len(idx)))-1)
    for k in range(3,8):
        w=next((w for w in sorted(set().union(*distrib)) if sum(a[i]*c[w]**k for i,c in zip(idx,distrib))),None)
        if w:
            print('witness',k,w,[v[w] for v in distrib],sum(a[i]*c[w]**k for i,c in zip(idx,distrib)))
            break
    assert k==3 and w
    print('types',[(i,T[i]) for i in idx])
