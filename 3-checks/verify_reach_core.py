"""Lemma 8.17, Steps 1 and 2, in the worst case of the split: a full core of size M/2 next to many huge lines, exact integers.
This is the scenario of the objection in folder 21-unequal ("m <= M/2 is insufficient by itself").  All odd core entries.
Scaled integer coordinates. Slow parts have size 2^-B (=M), fast parts size 2^l M on line l."""
import os
HERE=os.path.dirname(os.path.abspath(__file__))
import random, sys
from fractions import Fraction as F
from math import comb
src=open(os.path.join(HERE,'verify_reach.py')).read(); sys_src=src[:src.index('# 1. shell')]; exec(sys_src)
W=38; B=W; T0=[((a,c),int(v*2**(d(a)+d(c)))) for (a,c),v in tau.items()]          # tau beyond radius 13 is 0 mod 2^47
assert all(F(x)==tau[g]*2**(d(g[0])+d(g[1])) for g,x in T0)
def lin(kind,e):
    M=[[0]*(W+1) for _ in range(W+1)]
    for i in range(W+1):
        if kind=='U': P=[(k,sum(comb(i,k-i-r)*2**(2*i-k+r)*comb(e,r) for r in range(e+1) if 0<=k-i-r<=i)) for k in range(i,2*i+e+1)]
        elif i==0: P=[(0,e)]
        else: P=[(k,sum(comb(i-1,k-i+1-r)*2**(2*i-2-k+r)*comb(1+e,r) for r in range(e+2) if 0<=k-i+1-r<=i-1)) for k in range(i-1,2*i-1+e+1)]
        for k,c in P:
            if k<=W and c: q=F(c)*F(2)**(d(k)-d(i)); assert q.denominator==1; M[k][i]=int(q)
    return [[(i,c) for i,c in enumerate(r) if c] for r in M]
J=[lin('J',0),lin('J',1)]; U=[lin('U',0),lin('U',1)]; MOD=2**200
def ax(M,X): return [[sum(c*X[i][j] for i,c in r)%MOD for j in range(W+1)] for r in M]
def ay(M,X): return [[sum(c*row[i] for i,c in r)%MOD for r in M] for row in X]
def step(X,e,f):
    Z=ax(J[e],X); A=ay(J[f],Z); C=ay(U[f],ax(U[e],X)); Y=ay(U[f],Z); O=[[A[i][j]+C[i][j] for j in range(W+1)] for i in range(W+1)]
    for (a,c),t in T0:
        for i in range(W+1-a):
            for j in range(W+1-c):
                if Y[i][j]: O[i+a][j+c]+=t*Y[i][j]*2**(i*a+j*c)
    return [[x%MOD for x in r] for r in O]
v2=lambda x:200 if x%MOD==0 else ((x%MOD)&-(x%MOD)).bit_length()-1
xi=[(-1)**k*2**d(k) for k in range(W+1)]
eps=[int(c*2**d(k)) for k,c in [(k,bn(F(-1,2),k-1)*1) if k else (0,F(0)) for k in range(W+1)]]
def vec(M,u): return [sum(c*u[i] for i,c in r) for r in M]
def cmul(p,q): return [sum(p[a]*q[k-a]*2**(a*(k-a)) for a in range(k+1)) for k in range(W+1)]
def iota(row,e,eta):                       # twice the source
    z=vec(U[e],eta)
    return [3*x for x in z] if row else [2*x+2*y for x,y in zip(z,cmul(eps,vec(J[e],eta)))]
rng=random.Random(11)
for R in (12,16,20,24):
    worst=99; size=99; 
    for trial in range(4):
        X=[[(2*rng.randrange(4)+1)*2**B if max(i,j)<=R else 0 for j in range(W+1)] for i in range(W+1)]; m_core=1
        X=[[x*2**m_core for x in r] for r in X]      # core of size M/2, the largest allowed in the case M > m
        E={}; Slow={}
        for l in range(R+1,W+1):
            for row in (0,1):
                et=[0]*(W+1); a,b_=rng.randrange(1,8,2)*2**(B-l),rng.randrange(1,8,2)*2**(B-l)
                et=[(a if k==0 else 0)+b_*xi[k] for k in range(W+1)]; top=l-1 if row else l
                s=[rng.randrange(8)*2**B if 2<=k<=top else 0 for k in range(W+1)]; E[row,l]=et; Slow[row,l]=s
                for k in range(top+1):
                    if row: X[l][k]=s[k]+et[k]
                    else: X[k][l]=s[k]+et[k]
        ds=[(0,1),(1,1),(0,0),(1,0)]; rng.shuffle(ds); ds+= [(rng.randrange(2),rng.randrange(2)) for _ in range(4)]
        P=[row_[:] for row_ in X]; ideal={}
        for row in (0,1):
            for p in range(R+1,W-8):                 # line ending as slice p; forcing from fast line p-1
                u=[2*x for x in Slow[row,p]]; et=[x*2**(p-1) for x in E.get((row,p-1),[0]*(W+1))]; ideal[row,p]=(u,et)
        killed=[set(),set()]
        for a,(e,f) in enumerate(ds):
            P=step(P,e,f); killed[0].add(e); killed[1].add(f)
            for (row,p),(u,et) in list(ideal.items()):
                g=f if row else e; io=iota(row,g,et); assert all(x%2**a==0 for x in io[:0]); 
                u=[x+F(y,2**a) for x,y in zip(vec(J[g],u),io)]; et=vec(J[g],et); ideal[row,p]=(u,et)
                if len(killed[0])==2 and len(killed[1])==2:
                    q=p-a-1; 
                    if q<R-3: continue
                    for k in range(q if row else q+1):
                        act=2*(P[q][k] if row else P[k][q]); df=F(act)-u[k]; n=int(df); assert df.denominator<=2**8; n=int(df*2**8)
                        worst=min(worst,v2(n)-8-1-B)
            if len(killed[0])==2 and len(killed[1])==2: size=min(size,min(v2(x) for r in P[:W-9] for x in r[:W-9])-B)
    print(f'R={R}: slices differ from the ideal recurrence by at most 2^-({worst}) M; whole state at most 2^({-size}) M after the kill')
