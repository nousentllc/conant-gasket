"""Independent fixed-axis vs rotated machine and direct finite-event lower bounds."""
from dimensions import machine
from rot import build
from collections import Counter
from itertools import combinations_with_replacement
from functools import lru_cache
from u1 import group
import hashlib
def cross(D,N):
    ordered,A=machine(D,1)
    T=build(D)
    assert len(T)==len(A)==N
    def walk(i,k):
        if k==0:return [(0,i)]
        o,x,y=T[i]
        return [(o*(1<<(k-1))+v,j) for t in [x,y] for v,j in walk(t,k-1)]
    allrows=A+[[(v,j+N) for v,j in walk(i,D)] for i in range(N)]
    q=[0]*(2*N)
    while True:
        z=group(tuple(sorted((o,q[j]) for o,j in row)) for row in allrows)
        if z==q:break
        q=z
    assert q[0]==q[N] and len(set(q))==N and sorted(q[:N])==sorted(q[N:])
    print("complete fair transition match",N)
    S={0}
    for h in range(1,31):
        S={j for i in S for _,j in A[i]}
        if len(S)==N:break
    assert len(S)==N
    print("all unordered classes present at sweep",h)
    @lru_cache(None)
    def L(i,k):
        if not k:return Counter({'':1})
        o,x,y=T[i]
        return Counter({str(o)+w:m for w,m in (L(x,k-1)+L(y,k-1)).items()})
    depth=2*D+1
    if D==4:
        assert T[103]==(0,103,103)
        assert all(any('1' in w for w in L(i,depth)) for i in range(N) if i!=103)
        print("all witness states present at sweep",next(h for h in range(1,10) if all(any(j==i for _,j in walk(0,h*D)) for i in [77,81,91,103,112,122])))
    R=[L(i,depth) for i in range(N)]
    assert len({tuple(sorted(L(i,depth-1).items())) for i in range(N)})<N
    assert len({tuple(sorted(r.items())) for r in R})==N
    cols={w:[r[w] for r in R] for w in sorted(set().union(*R))}
    # Modular row independence certifies a lower bound over rationals.
    p=1000003
    B={};used=[]
    def add(words):
        v=[1]*N
        for w in words:v=[x*y for x,y in zip(v,cols[w])]
        for i,b in sorted(B.items()):
            if v[i]:v=[(x-y*v[i])%p for x,y in zip(v,b)]
        if any(v):
            i=next(j for j,x in enumerate(v) if x)
            inv=pow(v[i],-1,p);B[i]=[(x*inv)%p for x in v];used.append(words)
    for pair in combinations_with_replacement(cols,2):
        add(pair)
        if len(B)==N-int(D==4):break
    print('pair lower bound',len(B))
    if D==4:add(('0'*9,)*3)
    assert len(B)==N
    print('full lower bound',len(B))
    open('events%d.txt'%D,'w').writelines(' '.join(x)+'\n' for x in used)
for D,N in ((3,45),(4,196)):cross(D,N)
