from rot import build
from ranks import *
from math import lcm
def clear(v):
    d=lcm(*(F(z).denominator for z in v))
    return [int(z*d) for z in v]
def interpolate(V,n):
    P={}
    for b in V:
        v=reducevec(b,P)
        if any(v):
            i=next(k for k,c in enumerate(v) if c)
            P[i]=v
    for i in sorted(P,reverse=True):
        b=P[i]
        for j in list(P):
            if j<i and P[j][i]:
                w=[x*b[i]-y*P[j][i] for x,y in zip(P[j],b)]
                g=gcd(*w);P[j]=[v//g for v in w]
    J=sorted(set(range(n))-P.keys())
    B=list(P.values())
    W=basis(([a[j]*b[j] for j in J] for i,a in enumerate(B) for b in B[:i]),len(J)) if J else []
    return J,W,P
if __name__=='__main__':
    for D in (2,3,4):
        T=build(D);n=len(T)
        A=[[(o,x),(o,y)] for o,x,y in T]
        V=one(A)
        for h in range(1,14):
            B=sweep(A,V)
            if len(B)==len(V):break
            V=B
            if same(B)<n and h<2*D:continue
            J,W,P=interpolate(B,n)
            print('cuts,types,rank,extra,paired',h,same(B),len(B),len(W),len(B)+len(W),flush=True)
            if D==3 and h==7:
                print('complement',J)
                print('reduced residual rows',W)
                print('nontrivial coordinates',[(i,[v[j] for j in J],v[i]) for i,v in P.items() if any(v[j] for j in J)])
