"""Tick-boundary census. Count extant leaves and fair-path mass on the same tree."""
from u1 import model
from collections import Counter
from math import log2
from fractions import Fraction
def cuts(E):
    A={}
    for i,row in enumerate(E):
        for phase in range(3):
            for prefix in range(1<<phase):
                s=(i,phase,prefix)
                obs={(o>>(2-phase))&1 for o,_ in row[prefix::1<<phase]}
                assert len(obs)==1
                child=[prefix+(e<<phase) for e in (0,1)]
                A[s]=(obs.pop(),[(i,phase+1,d) if phase<2 else (row[d][1],0,0) for d in child])
    dead={s for s,(o,kids) in A.items() if not o}
    while True:
        d={s for s in dead if all(y in dead for y in A[s][1])}
        if d==dead:return A,d
        dead=d
def minimize(A,dead):
    from u1 import group
    q=dict.fromkeys(A,0)
    while True:
        p=dict(zip(A,group((o,*(q[y] for y in kids)) for o,kids in A.values())))
        if p==q:break
        q=p
    return {q[i]:(o,[q[y] for y in kids]) for i,(o,kids) in A.items()},{q[i] for i in dead}
def H(c):
    t=sum(c.values())
    return sum(-v/t*log2(v/t) for v in c.values() if v)
def census(A,dead,cost,times):
    # At t=0 all leaves have age zero. Path masses scaled by 2^t.
    cur={(0,0):(1,1)}
    for t in range(max(times)+1):
        total=sum(x for x,y in cur.values())
        assert sum(y for x,y in cur.values())==2**t
        if t in times:
            n=Counter();m=Counter()
            for (s,a),(x,y) in cur.items():n[s]+=x;m[s]+=y
            print(t,*(format(v,".12g") for v in (sum(v for i,v in n.items() if i not in dead)/total,sum(v for i,v in m.items() if i not in dead)/2**t,H(n),H(m))),total)
        nxt={}
        for (s,a),(x,y) in cur.items():
            o,kids=A[s]
            events=[(z,0) for z in kids] if a+1==cost[o] else [(s,a+1)]
            for z in events:
                n,m=nxt.get(z,(0,0))
                nxt[z]=n+x,m+y*(2//len(events))
        cur=nxt
def growth(A,dead):
    states=[(s,a) for s,(o,_) in A.items() if s not in dead for a in range((2,1)[o])]
    # Construct a rational lower/upper certificate for spectral radius
    # using positive integer vector v=mat^k * ones.
    mat={}
    for s,a in states:
        o,kids=A[s]
        mat[s,a]=[(i,0) for i in kids if i not in dead] if a+1==(2,1)[o] else [(s,a+1)]
    # Verify positive active power by propagating bit sets.
    J={s:1<<i for i,s in enumerate(states)}
    from functools import reduce
    from operator import or_
    for h in range(1,101):
        J={s:reduce(or_,(J[q] for q in row),0) for s,row in mat.items()}
        if all(z.bit_count()==len(states) for z in J.values()):break
    else:raise AssertionError("not proved primitive")
    print("positive active power",h)
    x=dict.fromkeys(states,1)
    for k in range(240):
        y={s:sum(x[j] for j in row) for s,row in mat.items()}
        if k==239:
            ratios=[Fraction(y[s],x[s]) for s in mat if x[s]]
            assert all(x[s] or y[s]==0 for s in mat)
            assert min(ratios)>Fraction(16526773833,10**10) and max(ratios)<Fraction(16526773834,10**10)
            print('active ratios' ,float(min(ratios)),float(max(ratios)), 'zeros',sum(not v for v in x.values()))
        x=y
if __name__=='__main__':
    E,r,u,d=model(1)
    A,dead=minimize(*cuts(E))
    print('cut states',len(A),'silent',dead)
    for c in [(1,2),(2,1),(1,1)]:
        print('cost for bit 0,1',c,'tick popActive pathActive Hpop Hpath population')
        census(A,dead,c,[6,12,36,60,100,300,900])
    growth(A,dead)

