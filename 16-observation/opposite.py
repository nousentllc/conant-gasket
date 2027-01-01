from lift import *
from collections import defaultdict
def check(D,dead):
    T=build(D);n=len(T)
    A=[[(o,x),(o,y)] for o,x,y in T]
    assert T[dead]==(0,dead,dead)
    z=[int(i==dead) for i in range(n)]
    V=one(A)
    for h in range(1,15):
        J,_,P=interpolate(V,n)
        At=[[(i,b[j]) for i,b in P.items() if b[j]] for j in range(n)]
        terms=defaultdict(lambda:[0]*n)
        for s,(o,x,y) in enumerate(T):
            for i,a in At[x]:
                for j,b in At[y]:
                    terms[o,min(i,j),max(i,j)][s]+=a*b
        W=basis(terms.values(),n)
        print("h, opposite rank, silent identifiable",h,len(W),rank(W+[z],n)==len(W))
        U=sweep(A,V)
        if len(U)==len(V):break
        V=U
    assert len(W)==({3:43,4:192}[D])
check(3,36)
check(4,103)
