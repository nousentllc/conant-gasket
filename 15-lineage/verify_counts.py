"""Python finite witness, directed three-cycle, h=1. Only the display columns use floats."""
from lab import model,step
from fractions import Fraction as F
from math import log2
from collections import Counter
import csv,json
from pathlib import Path
if not __debug__: raise RuntimeError("Run with assertions")
def entropy(v):
    N=sum(v)
    return sum(-float(F(n,N))*log2(float(F(n,N))) for n in v if n)
def group(v,s):
    out=[0]*(max(s)+1)
    for x,i in zip(v,s): out[i]+=x
    return out

def stationary(E):
    # exact elimination of pi A=8 pi after replacing a dependent equation by normalization
    n=len(E)
    A=[[F(E[j].count(i)-8*(i==j)) for j in range(n)]+[F(0)] for i in range(n-1)]
    A.append([F(1)]*(n+1))
    for k in range(n):
        r=next(i for i in range(k,n) if A[i][k])
        A[k],A[r]=A[r],A[k]
        A[k]=[t/A[k][k] for t in A[k]]
        for i in range(n):
            if i!=k:
                A[i]=[a-A[i][k]*b for a,b in zip(A[i],A[k])]
    pi=[r[-1] for r in A]
    assert min(pi)>0 and sum(pi)==1 and step(E,pi)==[8*x for x in pi]
    return pi

def prim(E,Z):
    L=set(range(len(E)))-set(Z)
    assert 0 in E[0]
    times=[]
    for backwards in [False,True]:
        seen={0}
        for t in range(len(L)+1):
            if seen==L:break
            if backwards:seen |= {i for i in L if seen.intersection(E[i])}
            else:seen |= {j for i in seen for j in E[i] if j in L}
        assert seen==L
        times.append(t)
    print("Live subgraph positive power via frame",times,sum(times))

def proof(sign,w):
    E,S,Z=model(sign)
    assert [E,S]==json.loads(Path(f"evidence/graph{1 if sign==1 else 2}.json").read_text())
    print("Exact agreement with Lean on every ordered transition and swap label.")
    for i in set(S):
        assert len({tuple(sorted(S[y] for y in E[x])) for x in range(len(E)) if S[x]==i})==1
    print("Fibre sizes and multiplicities",sorted(Counter(Counter(S).values()).items()))
    prim(E,Z)
    live=[i for i in range(len(E)) if i not in Z]
    assert Z==([138] if sign==1 else [])
    if Z:
        z=Z[0]
        assert S.count(S[z])==1 and all(j==z for j in E[z])
        assert min(sum(j!=z for j in E[i]) for i in live)==2
        q=[int(i!=z) for i in range(len(E))]
        for _ in range(4):q=[sum(q[j] for j in r) for r in E]
        assert min(q[i] for i in live)==992 and max(q)==4032
        print("Four-sweep live range",min(q[i] for i in live),max(q))
    else:
        pi=stationary(E)
        print("Reverse stationary distribution",*[str(x) for x in pi])
        print("Reverse unordered",*[str(x) for x in group(pi,S)])
        print("Stationary bits",entropy(pi),entropy(group(pi,S)))
    v=[1]+[0]*(len(E)-1)
    prev=[None,None]
    for t in range(301):
        assert sum(v)==8**t
        u=step(E,v)
        if sign==1 and t in [17,100]:
            ratios=[F(u[i],v[i]) for i in live]
            print("Ratio extremals at",t,min(ratios),max(ratios))
            assert 7<min(ratios)<=max(ratios)<8
            if t==100:
                assert F(788607386207,10**11)<=min(ratios)<=max(ratios)<=F(788607386209,10**11)
        if sign==1 and t==300:
            r=[F(u[i],v[i]) for i in live]
            spread=max(r)-min(r)
            tail=11*8**11*spread/min(r)
            assert tail<F(1,10**20)
            print("L1 distance to limiting conditional law at t=300 below 1e-20")
        if sign==1 and t<=17:
            for j,(y,sink,peak) in enumerate([(v,z,6),(group(v,S),S[z],3)]):
                # K=1024 using unscaled counts, separate from the Lean certificates
                N=8**t
                b=sum(a*((a**1024).bit_length()-1) for a in y if a)
                lo=3*t-F(b+N,N*1024);hi=3*t-F(b,N*1024)
                if t>0:
                    if t<=peak: assert prev[j][1]<lo
                    else: assert hi<prev[j][0]
                if t==17: assert y[sink]==max(y)
                if t==peak: print("Peak",j,t,lo,hi)
                prev[j]=(lo,hi)
        if t<=18 or t in (30,50,100,200,300):
            m=sum(v[i] for i in live)
            a=[v[i] if i in live else 0 for i in range(len(E))]
            w.writerow([sign,t,sum(v),m,format(m/sum(v),'.12g'),sum(x>0 for x in v),
                   sum(x>0 for x in group(v,S)),*[f'{entropy(y):.10f}' for y in (v,group(v,S),a,group(a,S))]])
        v=u

if __name__=='__main__':
    with Path("evidence/series.csv").open("w",newline="") as f:
        writer=csv.writer(f,lineterminator="\n")
        writer.writerow("direction sweeps total live live_fraction types swap_types H H_swap H_live H_swap_live".split())
        for sign in (1,-1):proof(sign,writer)
