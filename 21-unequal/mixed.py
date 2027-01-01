from itertools import product
def move(x,e,f,C,g,p):
 P,H,X,U,V,W=x
 T=H+e*P
 Z=e*H+e*(e-1)//2*P+C*X
 S=V+e*U
 D=e*V+e*(e-1)//2*U+C*W
 a=f*(f-1)//2
 return tuple(i%p for i in (P+f*T,H-f*Z,e*P+f*Z,U+g*S+f*P+a*T,V-g*D+f*H-a*Z,e*U+g*D+f*e*P+a*Z))
for C,g in product(range(2),repeat=2):
 L=[(1,1,0,0,0,0)];d={L[0]:[]}
 for x in L:
  if not any(x[:3]) and any(x[3:5]):print(C,g,x,d[x]);break
  for e,f in product(range(2),range(3)):
   y=move(x,e,f,C,g,2)
   if y not in d:d[y]=d[x]+[(e,f)];L.append(y)
 for e in range(4):
  print(e,len({move((0,0,0,*x),e,0,C,g,2) for x in product(range(2),repeat=3)}))
from model import pull
from collections import Counter
def raw(b,d,e,f,key,p):
 row=Counter()
 for j,t in pull(d,f,key).items():
  for i,v in pull(b,e,j).items():row[i]+=t*v
 return {i:v%p for i,v in row.items() if v%p}
for p,b,d in [(2,2,3),(2,6,5),(2,4,3),(2,4,5),(3,3,4),(5,5,6),(3,9,4)]:
 C=b*(b-1)//2%p;g=d*(d-1)//2%p
 K=[(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,0,1),(0,1,1)]
 def change(v):
  P,R,X,U,Y,W=v
  return (P,(R-X)%p,X,U,(Y-W)%p,W)
 for e,f in product(range(b),range(d)):
  rows=[raw(b,d,e,f,i,p) for i in K]
  assert all(set(r)<=set(K) for r in rows)
  for i in K:
   assert change([r.get(i,0) for r in rows])==move(change([int(j==i) for j in K]),e,f,C,g,p)
 word=[(1,0),(0,1),(0,0)] if C else [(1,1),(1,p-1),(0,0)]
 x=(1,1,0,0,0,0)
 for e,f in word:x=move(x,e,f,C,g,p)
 print(b,d,'after witness',x)
 if not (g and not C):assert not any(x[:3]) and any(x[3:5])
 if C and g:
  for e in range(4):assert len({move((0,0,0,*z),e,0,C,g,p) for z in product(range(2),repeat=3)})==8
