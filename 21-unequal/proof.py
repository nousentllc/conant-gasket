from model import solve
import numpy as np
from math import gcd
def canon(x,m):
 x=x.tolist();out=[]
 for j in range(len(x[0])):
  cand=[(gcd(r[j],m),i) for i,r in enumerate(x) if r[j]]
  if not cand:continue
  g,i=min(cand);r=x.pop(i);a=pow(r[j]//g,-1,m)
  r=[t*a%m for t in r]
  for l in (x,out):
   for i,s in enumerate(l):
    k=s[j]//g
    if k:l[i]=[(u-k*v)%m for u,v in zip(s,r)]
  if g>1:x.append([v*(m//g)%m for v in r])
  out.append(r)
 return tuple(map(tuple,out))
def test(b,m,limit=50000):
 mods,A,B,s,run=solve((b,4),m);n=len(s)
 def arr(A,n):return np.array([[[dict(row).get(j,0) for j in range(n)] for v,row in f] for f in A])
 M=np.array([y@x%m for x in arr(A,n) for y in arr(B,len(A[0]))])
 L=[canon(np.diag([m//v for v in mods[0].values()]),m)]
 rng=np.random.default_rng(42)
 for _ in range(300):
  L[0]=canon(np.array(L[0])@M[rng.integers(len(M))]%m,m)
 assert all(v%3==0 for row in L[0] for v in row)
 with open(str(b)+'.in','w') as f:
  print(n,len(M),len(L[0]),*s,*(np.array(L[0])//3).flat,*M.flat,file=f)
def check(b,m):
 mods,A,B,s,run=solve((b,4),m);n=len(s)
 def arr(A,n):return np.array([[[dict(row).get(j,0) for j in range(n)] for v,row in f] for f in A])
 X=arr(A,n);M=np.array([y@x%m for x in X for y in arr(B,len(A[0]))])
 E=np.vstack((np.eye(n,dtype=int)[0],X[0,0]))
 obs=canon(E,m)
 while True:
  nxt=canon(np.vstack((obs,(np.array(obs)@M%m).reshape(-1,n))),m)
  if nxt==obs:break
  obs=nxt
 q=canon(np.diag([m//v for v in mods[0].values()]),m)
 rng=np.random.default_rng(42)
 for i in range(300):
  q=canon(np.array(q)@M[rng.integers(len(M))]%m,m)
 print(b,m,'observable inclusion',canon(np.vstack((obs,q)),m)==obs)
 assert canon(np.vstack((obs,q)),m)==obs
 if m==27:
  f=np.fromfile(str(b)+'.in',sep=' ',dtype=int)
  assert np.array_equal(f,np.r_[n,len(M),len(q),s,(np.array(q)//3).flatten(),M.flatten()])
  return
 L=[q];ids={q:0};T=[];ok=[]
 for y in L:
  ok.append(int(not any(np.array(y)@s%m)))
  r=[]
  for z in np.array(y)@M%m:
   w=canon(z,m)
   if w not in ids:ids[w]=len(L);L.append(w)
   r.append(ids[w])
  T.append(r)
 assert len(L)==81
 return np.array(T),ok
if __name__=='__main__':
 for b in (3,9):
  test(b,27);check(b,27)
 a,u=check(3,9);b,v=check(9,9)
 T=np.vstack((np.repeat(a,3,axis=1),81+b));c=u+v
 for _ in range(6):
  D={};c=[D.setdefault((c[i],tuple(sorted(c[j] for j in r))),len(D)) for i,r in enumerate(T)]
 assert len(D)==81 and set(c[:81])==set(c[81:])
 for i in range(81):
  j=c.index(c[i],81)
  assert u[i]==v[j-81] and sorted(c[l] for l in T[i])==sorted(c[l] for l in T[j])
 for i in range(81):
  seen={i}
  for _ in range(81):seen.update(j for l in list(seen) for j in a[l])
  assert len(seen)==81
 from sympy import Matrix,eye,ones
 P=Matrix([[list(r).count(j) for j in range(81)] for r in a])/12
 pi=(P.T-eye(81)+ones(81)).inv()*ones(81,1)
 assert sum(pi)==1 and P.T*pi==pi
 print('isomorphism verified, common mass',pi.dot(Matrix(u)))
