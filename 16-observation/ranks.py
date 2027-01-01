"""Exact finite-tree observability, standard Python 3.10+."""
from u1 import model,size
from itertools import combinations_with_replacement as pairs
from math import gcd
from fractions import Fraction as F
from collections import Counter
if not __debug__:raise ValueError("Enable assertions")

def reducevec(v,B):
    for i,b in sorted(B.items()):
        if v[i]:
            v=[b[i]*x-v[i]*y for x,y in zip(v,b)]
            g=gcd(*v)
            if g>1:v=[x//g for x in v]
    return v
def basis(rows,n):
    B={}
    for row in rows:
        v=reducevec(row,B)
        if any(v):B[next(i for i,x in enumerate(v) if x)]=v
        if len(B)==n:break
    return list(B.values())
def rank(rows,n):return len(basis(rows,n))
def prod(a,b):return [x*y for x,y in zip(a,b)]
def dot(a,b):return sum(prod(a,b))
def same(B):return len(set(zip(*B)))
def one(E):
    return [[1]*len(E)]
def extend(E,B,back=False):
    n=len(E)
    for v in B:
        w=[[0]*n for _ in range(8)]
        for i,row in enumerate(E):
            for o,y in row:
                if back:w[o][y]+=v[i]
                else:w[o][i]+=v[y]
        yield from w
def sweep(E,B,back=False):
    return basis(extend(E,B,back),len(E))
def partial(E,t,cache):
    if t%3==0:return cache[t//3]
    n=len(E);r=t%3
    cols=[[sum((o>>(3-r))==s for o,y in row) for row in E] for s in range(1<<r)]
    for _ in range(t//3):cols=sweep(E,cols)
    return basis(cols,n)
def compare(E,u,dead):
    n=size(u)
    A=[[(o,u[y]) for o,y in E[u.index(i)]] for i in range(n)]
    for i,row in enumerate(E):assert Counter((o,u[y]) for o,y in row)==Counter(A[u[i]])
    silent=[int(u.index(i) in dead) for i in range(n)]
    C=[one(A)]
    while True:
        B=sweep(A,C[-1])
        if len(B)==len(C[-1]):break
        C.append(B)
    # At fixed horizon all shorter columns are sums up to common factors.
    print("column ranks",list(map(len,C)), "stable after",len(C)-1)
    for _ in range(5):C.append(C[-1])
    print("cuts, distinct rows, 1-path rank, 2-path rank, silent recovery 1/2, forced-opposite rank, silent recovery opposite")
    for t in range(1,3*(len(C)-4)+1):
        B=partial(A,t,C)
        P=basis((prod(a,b) for a,b in pairs(B,2)),n)
        # Opposite first daughters: sum over distinct first branches
        # and divide by a state-independent factor. For t<3 count
        # all completions of the first sweep.
        D=partial(A,max(t-3,0),C)
        L=[]
        for v in D:
            for s in range(1<<min(3,t)):
                L.append([sum(v[y] for d,(o,y) in enumerate(row) if d%2==j and o>>max(0,3-t)==s) for row in A for j in range(2)])
        L=basis(L,2*n)
        O=basis(([a[i]*b[i+1]+a[i+1]*b[i] for i in range(0,2*n,2)] for a,b in pairs(L,2)),n)
        can=lambda V:rank(V+[silent],n)==len(V)
        print(t,same(B),len(B),len(P),can(B),can(P),len(O),can(O))
    # A scalar series from fixed root. Rows for exact prefix length;
    # their cumulative span is invariant when an extension adds no rank.
    R=[[[int(i==u[0]) for i in range(n)]]]
    for j in range(10):R.append(sweep(A,R[-1],True))
    print("exact prefix ranks",list(map(len,R)))
    H=[]
    for j,X in enumerate(R):
        K=basis(H+X,n)
        if len(K)==len(H):break
        H=K
    else:raise AssertionError("no row closure")
    def block(X,Y):return rank(([dot(a,b) for b in Y] for a in X),len(Y))
    print("root cumulative span",len(H),"stabilizes",j-1,"Hankel rank",block(H,C[-1]))
    print("tensor unfoldings, prefix by suffix lengths 0..",len(C)-5)
    for i,X in enumerate(R):print(i,[block(X,Y) for Y in C[:-4]])
    return A,C
if __name__=='__main__':
    for sign in [1,-1]:
        E,r,u,d=model(sign)
        compare(E,u,d)

