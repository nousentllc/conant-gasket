from lift import *
from collections import defaultdict
T=build(4);n=len(T)
A=[[(o,x),(o,y)] for o,x,y in T]
def supports(B):
    _,_,P=interpolate(B,n)
    return [[(i,b[j]) for i,b in P.items() if b[j]] for j in range(n)]
def multiply(P,Q):
    M=defaultdict(lambda:[0]*n)
    for i in range(n):
        for a,x in P[i]:
            for b,y in Q[i]:
                M[a,b][i]=x*y
    return basis(M.values(),n)
V=one(A)
for h in range(1,10):
    V=sweep(A,V)
    P=supports(V)
    W=V
    for k in range(1,7):
        z=[int(i==103) for i in range(n)]
        print(h,k,same(V),len(W),rank(W+[z],n)==len(W),flush=True)
        if len(W)==same(V):break
        W=multiply(P,supports(W))
