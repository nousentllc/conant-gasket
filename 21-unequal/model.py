from math import comb,gcd
from functools import lru_cache
from collections import Counter,defaultdict
from sympy import eye,zeros
@lru_cache(None)
def pull(b,e,key):
 u,a,c=key
 row=Counter()
 for d in range(b):
  for i in range(c+1):
   w=(comb(e-d-1,c-1) if c and d<e else int(c==0 and d==e)) if i==0 else sum((-1)**(i-1-j)*comb(i-1,j)*comb(b+e-d-1+b*j,c-1) for j in range(i))
   if u: row[0,i,a]+=w
   else:
    row[1,i,a]+=w
    row[0,i+1,a]+=(b-1)*w
    row[0,i,a]+=d*w
 return row
def solve(bs,m):
 mods=[{(0,0,0):m,(1,0,0):m} for _ in bs]
 old=None
 while old!=mods:
  old=[d.copy() for d in mods]
  for k,b in enumerate(bs):
   for e in range(b):
    for key,v in mods[1-k].items():
     for j,t in pull(b,e,key).items():
      h=v//gcd(v,t)
      if h>mods[k].get(j,1):mods[k][j]=h
 def maps(k):
  src=list(mods[k])
  return [[(v,[(src.index(j),t%v) for j,t in pull(bs[k],e,key).items() if t%v]) for key,v in mods[1-k].items()] for e in range(bs[k])]
 A,B=maps(0),maps(1)
 def run(s,mat):return tuple(sum(s[i]*w for i,w in row)%v for v,row in mat)
 seed=tuple(int(a==c==0) for u,a,c in mods[0])
 return mods,A,B,seed,run
