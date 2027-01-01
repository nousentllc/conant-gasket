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
 L=[seed]; ids={seed:0};T=[];pred=defaultdict(set)
 for i,s in enumerate(L):
  t=[]
  for mat in A:
   h=run(s,mat)
   for mat2 in B:
    z=run(h,mat2)
    if z not in ids:ids[z]=len(L);L.append(z)
    t.append(ids[z]);pred[ids[z]].add(i)
  T.append(t)
 zero=ids[tuple(0 for _ in seed)]
 live={zero};q=[zero]
 for i in q:
  for j in pred[i]-live:live.add(j);q.append(j)
 C=[int(i in live)+int(i==zero) for i in range(len(L))]
 while True:
  mp={};D=[mp.setdefault((C[i],tuple(sorted(C[j] for j in t))),len(mp)) for i,t in enumerate(T)]
  if D==C:break
  C=D
 rows={C[i]:T[i] for i in live-{zero}}
 print(bs,m,len(L),len(L)-len(live),len(rows),flush=True)
 ix={j:i for i,j in enumerate(rows)}
 M=eye(len(rows))*(bs[0]*bs[1]);v=zeros(len(rows),1)
 for j,r in rows.items():
  for z in r:
   if z==zero:v[ix[j]]+=1
   elif z in live:M[ix[j],ix[C[z]]]-=1
 from fractions import Fraction
 eqs=[{} for _ in rows]
 for (i,j),w in M.row_join(v).todok().items():eqs[i][j]=int(w)
 rem=set(range(len(eqs)));order=[]
 while rem:
  k=min(rem,key=lambda i:len(eqs[i]))
  rem.remove(k);order.append(k)
  z=eqs[k][k]
  for i in rem:
   r=eqs[i]
   if k not in r:continue
   t=r[k]
   r={j:z*w for j,w in r.items()}
   for j,w in eqs[k].items():
    h=r.get(j,0)-t*w
    if h:r[j]=h
    else:r.pop(j,None)
   g=gcd(*r.values())
   eqs[i]={j:w//g for j,w in r.items()}
 sol={len(eqs):Fraction(-1)}
 for k in reversed(order):
  r=eqs[k]
  sol[k]=-sum((sol[j]*w for j,w in r.items() if j!=k),Fraction(0))/r[k]
 x=v.copy()
 for i in range(len(eqs)):x[i]=sol[i]
 assert M*x==v
 print('area',x[ix[C[0]]],flush=True)
 dist=Counter({0:1})
 for k in range(1,7):
  d=Counter()
  for i,n in dist.items():
   for j in T[i]:d[j]+=n
  dist=d
  quiet={i for i,s in enumerate(L) if s[0]==0 and run(s,A[0])[0]==0}
  if k>=4:print('level',k,'permanent',d[zero],'quiet 2',sum(d[i] for i in quiet if all(j in quiet for j in T[i])),flush=True)
if __name__=='__main__':
 for bs,m in [((2,3),4),((3,2),4),((3,4),9),((9,4),9)]:solve(bs,m)
