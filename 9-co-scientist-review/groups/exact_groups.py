"""Exact probability for the two-generator quaternion and dihedral frames.
Python 3.10+ and the sibling verify_groups.py. No external dependencies.
"""
from fractions import Fraction as F
from decimal import Decimal, localcontext
from verify_groups import (M, O, 
        apply, basis, p, r, project, qrow, reachable, rows)

if not __debug__:
    raise RuntimeError("Run without -O to enable all checks")

RESET = '00010011010111000000010011010111'


def decompose(W):
    """Return coordinate column in W, in bit-mask notation."""
    piv = {}
    for i, a in enumerate(W):
        c = 1 << i
        while a:
            j = a.bit_length() - 1
            if j not in piv:
                piv[j] = (a,c)
                break
            u,v = piv[j]
            a ^= u
            c ^= v
    assert len(piv) == len(W)
    def coords(a):
        c = 0
        while a:
            u,v = piv[a.bit_length()-1]
            a ^= u
            c ^= v
        return c
    return coords


def orbit(seed, maps):
    order = [seed]
    seen = set(order)
    for u in order:
        for m in maps:
            v = rows(m,u)
            if v not in seen:
                seen.add(v)
                order.append(v)
    return order


def transpose(columns):
    return [sum(((v>>i)&1)<<j for j,v in enumerate(columns))
            for i in range(len(columns))]


def reduction():
    N = project(O,M)
    diag = reachable([qrow(p,p),qrow(r,r)])
    mixed = qrow(r,p)
    full = reachable([mixed,qrow(p,p),qrow(r,r)])
    D = basis(apply(O,v) for v in diag)
    W = basis(D+[apply(O,v) for v in full])
    assert W[:len(D)] == D and (len(D),len(W)) == (30,52)
    coords = decompose(W)
    def quot(v):
        c = coords(v)
        assert rows(W,c)==v
        return c >> len(D)
    d = len(W)-len(D)
    T = [[quot(apply(m,v)) for v in W[len(D):]] for m in N]
    for m,t in zip(N,T):
        for v in W:
            assert quot(apply(m,v))==rows(t,quot(v))
    initial = quot(apply(O,mixed))
    for a,b in [(1,1),(0,1),(1,0),(0,0)]:
        assert quot(apply(O,mixed^(a*qrow(p,p))^(b*qrow(r,r))))==initial
    for v in D:
        for e in RESET:
            v=apply(N[int(e)],v)
        assert v==0
    cols=[1<<i for i in range(d)]
    for e in RESET:
        cols=[rows(T[int(e)],v) for v in cols]
    U = basis(cols)
    R = basis(transpose(cols))
    assert len(U)==len(R)==3
    for i in range(1,8):
        S=orbit(rows(U,i),T)
        assert 0 not in S
        print("Image vector",i,"nonzero orbit size",len(S))
    print("quotient dimension",d,"reset rank",len(U),"initial mask",initial)
    return T,R,initial


def stationary(edges):
    """Eliminate states in the balance equations, then check every original equation."""
    n=len(edges)
    P=[{} for _ in edges]
    ins=[set() for _ in edges]
    def inc(i,j,x):
        P[i][j]=P[i].get(j,0)+x
        ins[j].add(i)
    for i,js in enumerate(edges):
        for j in js:
            inc(i,j,F(1,2))
    todo=set(range(1,n))
    eq=[]
    while todo:
        j=min(todo,key=lambda i:(len(ins[i])*len(P[i]),i))
        todo.remove(j)
        mul=1/(1-P[j].get(j,F(0)))
        L={i:P[i].pop(j)*mul for i in ins[j] if i!=j}
        eq.append((j,L))
        for h,q in P[j].items():
            ins[h].discard(j)
            if h!=j:
                for i,k in L.items():
                    inc(i,h,k*q)
        P[j]={}
    w={0:F(1)}
    for j,L in eq[::-1]:
        w[j]=sum(w[i]*k for i,k in L.items())
    total=sum(w.values())
    w=[w[i]/total for i in range(n)]
    z=[F(0)]*n
    for i,js in enumerate(edges):
        for j in js:
            z[j]+=w[i]/2
    assert z==w and min(w)>0 and sum(w)==1
    return w


def probability():
    T,R,v=reduction()
    dual=[transpose(t) for t in T]
    ans=F(1)
    cache={}
    for i in range(1,8):
        S=tuple(sorted(orbit(rows(R,i),dual)))
        index={x:k for k,x in enumerate(S)}
        if S not in cache:
            edges=[[index[rows(m,x)] for m in dual] for x in S]
            pred=[[] for _ in S]
            for k,js in enumerate(edges):
                for j in js:
                    pred[j].append(k)
            # Check reachability from and back to the first state.
            for graph in (edges,pred):
                order=[0]
                seen={0}
                for a in order:
                    for b in graph[a]:
                        if b not in seen:
                            seen.add(b)
                            order.append(b)
                assert len(seen)==len(S)
            w=stationary(edges)
            cache[S]=sum(t*(-1)**((x&v).bit_count()%2) for t,x in zip(w,S))
        print("Character",i,"orbit",len(S),"mean",cache[S])
        ans+=cache[S]
    ans/=8
    assert len(cache)==5
    assert ans==F(69586331268731788381513466415969427427903,
                  880075062527324828342307837540551259130800)
    with localcontext() as ctx:
        ctx.prec=32
        print("Exact common share",ans,"=",Decimal(ans.numerator)/Decimal(ans.denominator))


if __name__=='__main__':
    probability()
