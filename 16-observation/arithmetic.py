"""Exact calculation on the archived QFTN Paper II row matrices, multiplied by 16."""
from fractions import Fraction as Q
from itertools import product,combinations_with_replacement
from math import gcd
from sympy import Matrix
from ranks import basis,dot
U=[[[0,0,-2,0],[16,16,17,16],[0,0,1,0],[0,0,0,0]],
   [[0,0,0,0],[0,0,0,0],[16,16,16,16],[0,0,0,0]],
   [[0,8,-8,8],[0,0,0,0],[0,-4,4,-4],[16,12,20,12]],
   [[64]*4,[-16]*4,[-16]*4,[-16]*4]]
seed=(1,2,2,0)
def mul(v,x):return tuple(dot(v,c) for c in zip(*U[x]))
def evalword(w):
    v=seed
    for x in w:v=mul(v,x)
    return Q(v[0],16**len(w))
H=Matrix([[evalword(i+j) for j in [(),(0,),(1,),(2,)]] for i in [(),(0,),(1,),(0,2)]])
print('archived Hankel',H,'det',H.det())
assert H.det()==Q(-1,64)
assert all(row[1]==row[3] for a in U for row in a)
assert all(sum(a[i][0] for a in U)==64*int(i==0) for i in range(4))
def normalize(v):
    if not any(v):return v
    assert v[0]>0
    return tuple(x//gcd(*v) for x in v)
def ranks(V):
    B=[[v[i] for v in V] for i in (0,1,2)]
    A=[[v[0] for v in V]]
    n=len(V);ans=[]
    for h in range(1,n+1):
        A=basis(([x*y for x,y in zip(a,b)] for a in A for b in B),n)
        ans.append(len(A))
        if len(A)==n:break
    return ans
V={seed}
for h in range(1,13):
    V={normalize(mul(v,x)) for v in V for x in range(4)}
    S=sorted(v for v in V if v[0])
    assert all(min(mul(v,x)[0] for x in range(4))>=0 for v in S)
    print('prefix',h,'positive projective classes',len(S),'ranks',ranks(S),flush=True)
    if h<=4:print(S)
# Pooled positive prefixes, suppressing the depth tag.
pool={(1,1,1,1)}
for h in range(1,13):
    a=16**h
    pool.add((a,a,a+1,a))
    if h>=2:
        b=a//4
        pool.add((b,b-1,b+1,b-1))
    actual=ranks(sorted(pool))
    assert actual==[1+min(k,h)+min(k,h-1) for k in range(1,h+1)]
    print('pooled',h,len(pool),actual)
