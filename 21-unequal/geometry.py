from proof import *
from sympy import Matrix,eye,ones
def grid(b):
 m=9
 mods,A,B,s,run=solve((b,4),m)
 def arr(A,n):return np.array([[[dict(row).get(j,0) for j in range(n)] for v,row in f] for f in A])
 M=np.array([y@x%m for x in arr(A,len(s)) for y in arr(B,len(A[0]))])
 q=canon(np.diag([m//v for v in mods[0].values()]),m)
 rng=np.random.default_rng(42)
 for i in range(300):q=canon(np.array(q)@M[rng.integers(len(M))]%m,m)
 L=[q];T=[]
 for y in L:
  r=[]
  for z in np.array(y)@M%m:
   w=canon(z,m)
   if w not in L:L.append(w)
   r.append(L.index(w))
  T.append(r)
 P=Matrix([[r.count(j) for j in range(81)] for r in T])/(4*b)
 pi=(P.T-eye(81)+ones(81)).inv()*ones(81,1)
 v=[sum(pi[i] for i,y in enumerate(L) if not any(np.array(y)@x%m)) for x in M@s]
 print(b,v)
 return v
u=grid(3);v=grid(9)
print('common coarse grid differences',[u[4*i+j]-sum(v[12*i+4*h+j] for h in range(3))/3 for i in range(3) for j in range(4)])
