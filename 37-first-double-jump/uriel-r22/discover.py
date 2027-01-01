"""Optional certificate generator. Run with 16 in a scratch copy."""
from jumps import *
import json
if not __debug__ or bits!=16 or N!=13: raise ValueError('use 16 and leave assertions on')
def wt(i,j):
 r=max(i,j)
 if r<6:return [[0,0,0,2,4,6],[0,0,0,2,3,6],[0,0,0,1,3,4],[0,0,1,2,4,5],[2,2,3,4,5,6],[3,3,4,6,6,6]][i][j]
 if r<12:return r+1
 return (3*r*r-26*r+14)//8-1
q=np.array([wt(*k) for k in D])
J=np.flatnonzero(q<=5)
n=len(J)
T=A[:,J][:,:,J]%64
Id=np.eye(n,dtype=np.int64)
def reduce(Y,m,start=0):
 Y=Y%m;out=[]
 for j in range(start,Y.shape[1]):
  if not Y[:,j].any():continue
  t=min(range(len(Y)),key=lambda i:val(Y[i,j]))
  s=1<<val(Y[t,j]);u=Y[t]*pow(int(Y[t,j]//s),-1,m)%m
  out.append(u)
  Y=(Y-Y[:,j:j+1]//s*u)%m
  Y[t]=u*(m//s)%m
 return np.array(out)
def even(Y,m):
 Y=Y%m
 for j in range(Y.shape[1]):
  odd=np.flatnonzero(Y[:,j]%2)
  if not len(odd):continue
  u=Y[odd[0]].copy()
  Y[odd]=(Y[odd]-u)%m
  Y[odd[0]]=2*u%m
 return Y//2

def masks(n):return np.arange(1<<n)[:,None]>>np.arange(n)&1
L=np.flatnonzero(q[J]==0)
B=np.zeros((2048,n),dtype=np.int64);B[:,L]=masks(11)
K=np.unique(np.vstack([B[(B@t.T%2==0).all(1)] for t in T]),axis=0)
def name(x):return int(x[L]@(1<<np.arange(11)))
def image(G):
 H=G%8; seq=[]
 for j in range(H.shape[1]):
  if not H[:,j].any():continue
  i=min(range(len(H)),key=lambda i:val(H[i,j]));g=1<<val(H[i,j])
  u=H[i]*pow(int(H[i,j]//g),-1,8)%8
  seq.append((j,g,u));H=(H-H[:,j:j+1]//g*u)%8;H[i]=u*(8//g)%8
 def ck(V):
  V=V%8
  for j,g,u in seq:V=(V-V[:,j:j+1]//g*u)%8
  return (V==0).all(1)
 return ck
Y=np.vstack([np.hstack([4*x,4*y]) for x in K[1:] for y in K])
edges=set()
for u in T:
 for t in T:
  Z=np.hstack([2*u.T,(t@u).T])*(1<<q[J,None])
  for i in np.flatnonzero(image(Z)(Y)):
   edges.add((name(K[i//len(K)+1]),name(K[i%len(K)])))
z={0}
for _ in range(6):
 a={x for x,y in edges if y in z}
 print(len(a),sorted(a))
 z=a
for x in sorted(z):print(x,sorted(y for a,y in edges if a==x and y in z|{0}))

def image32(G):
 H=G%32; seq=[]
 for j in range(H.shape[1]):
  if not H[:,j].any():continue
  i=min(range(len(H)),key=lambda i:val(H[i,j]));g=1<<val(H[i,j])
  u=H[i]*pow(int(H[i,j]//g),-1,32)%32
  seq.append((j,g,u));H=(H-H[:,j:j+1]//g*u)%32;H[i]=u*(32//g)%32
 def ck(V):
  V=V%32
  for j,g,u in seq:V=(V-V[:,j:j+1]//g*u)%32
  return (V==0).all(1)
 return ck

m=32;forget=m*Id;E=np.diag(1<<q[J])
def merge(X,Y):
 if X is None:return Y
 return reduce(np.vstack([X,Y]),m)
def cut(X,cond,mod=4):
 # X includes constant column; condition X @ cond=0 mod mod; require last column odd
 G=np.hstack([X@cond*(m//mod),X])%m
 for j in range(cond.shape[1]):
  if not G[:,j].any():continue
  t=min(range(len(G)),key=lambda i:val(G[i,j]))
  s=1<<val(G[t,j]);u=G[t]*pow(int(G[t,j]//s),-1,m)%m
  G=(G-G[:,j:j+1]//s*u)%m;G[t]=u*(m//s)%m
 if not (G[:,-1]%2).any():return None
 return reduce(G[:,cond.shape[1]:],m)
def fixed(Y,y):
 return cut(Y,np.vstack([np.eye(n,dtype=int),-y]))
def add(X):
 return np.pad(X,((0,1),(0,1)))+np.pad(np.ones((1,1),dtype=int),((len(X),0),(X.shape[1],0)))
def advance(X,t):
 G=np.vstack([X,np.pad(forget,((0,0),(0,1)))])
 V=G[:,:-1]@t.T
 assert not (V%2).any()
 return reduce(np.column_stack([V//2,G[:,-1]]),m)
ks={name(y):y for y in K if name(y) in z|{0}}
def jump(G,x,d,y):
 return cut(G,np.vstack([T[d].T,-2*ks[y]]),4)
def join(S,key,g):
 if g is None:return
 S[key]=merge(S.get(key),g)
S={}
for u in T:
 V=even(E@u.T,64)
 for t in T:
  G=add(V@t.T%m)
  for x in z:
   Y=cut(G,np.vstack([Id,-ks[x]]),2)
   if Y is None:continue
   for a,y in edges:
    if a!=x or y not in ks:continue
    for d in range(4):join(S,(x,d,y),jump(Y,x,d,y))
for i in range(24):
 print('pass',i,len(S),sorted(set((x,y) for x,d,y in S)),flush=True)
 if any(y==0 for x,d,y in S):break
 nxt=S.copy()
 for (x,d,y),G in S.items():
  V=advance(G,T[d])
  for a,b in edges:
   if a!=y or b not in ks:continue
   for j in range(4):join(nxt,(y,j,b),jump(V,y,j,b))
 if all(key in S and image32(S[key])(val0).all() for key,val0 in nxt.items()):print("FIXED",i);break
 S=nxt
assert not any(y==0 for x,d,y in S)
print(list(S))
print('n',n,[D[i] for i in J])
import json
def orth(G,m):
 H=np.eye(G.shape[1],dtype=int)
 for u in G:
  a=H@u%m
  if not a.any():continue
  i=min(range(len(a)),key=lambda i:val(a[i]));g=1<<val(a[i])
  v=H[i]*pow(int(a[i]//g),-1,m)%m
  H=(H-(a[:,None]//g)*v)%m
  H[i]=v*(m//g)%m
 H=H[H.any(1)]
 assert not (H@G.T%m).any()
 return H
R={','.join(map(str,k)):orth(G,32).tolist() for k,G in S.items()}
C=[]
for u in T:
 for t in T:
  Z=np.hstack([2*u.T,(t@u).T])*(1<<q[J,None])
  C.append(orth(Z,8).tolist())
json.dump(dict(rules=R,parity=C),open('rules.json','w'))
