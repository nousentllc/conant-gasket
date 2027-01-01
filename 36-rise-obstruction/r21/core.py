from jumps import *
assert bits==16
def loss(r):return max(r,(3*r*r-26*r+14)//8)
def weight(i,j):
 r=max(i,j)
 if r>=6:return loss(r)-1
 if r==5:return 3 if i==5 and j<=1 else 4
 if r==4:return 2 if i==4 and j<=1 else 3
 if r<=2 or i==3 and j<2:return 0
 return 1 if (i,j) in [(2,3),(3,2)] else 2
p=np.array([weight(*k) for k in D])
def solve(w,dr,strong=False):
 # dr lists the exact increments before a terminal jump of at least two
 b=sum(dr)+2;m=1<<b
 L=np.flatnonzero(p<b)
 q=p[L].copy()
 if strong:q[q>0]=b
 H=np.eye(len(L),dtype=np.int64)*(1<<q)
 hist=[H]
 level=0; levels=[0]
 for j,d in enumerate(w):
  H=H@A[d][np.ix_(L,L)].T%m
  hist.append(H)
  level+=dr[j] if j<len(dr) else 2
  levels.append(level)
 G=np.concatenate([Y*(m>>s) for Y,s in zip(hist[1:],levels[1:])]+[hist[0]],axis=1)%m
 for j in range(G.shape[1]-len(L)):
  t=min(range(len(G)),key=lambda i:val(G[i,j]))
  if not G[t,j]:continue
  s=1<<val(G[t,j]);u=G[t]*pow(int(G[t,j]//s),-1,m)%m
  G=(G-G[:,j:j+1]//s*u)%m
  G[t]=u*(m//s)%m
 X=G[:,-len(L):]
 Y=X.copy();par=[X%2]
 for j,d in enumerate(w):
  Y=Y@A[d][np.ix_(L,L)].T%m
  assert not (Y%(1<<levels[j+1])).any()
  if j<len(dr):par.append((Y>>levels[j+1])%2)
 if any(not a.any() for a in par):return None
 # Exact union test: select a witness for each nonzero parity by binary recursion.
 # use simultaneous row reduction to enumerate the joint parity space if needed
 Z=np.concatenate(par,axis=1)
 piv={}
 for i,z in enumerate(Z):
  k=sum(1<<int(j) for j in np.flatnonzero(z));a=1<<i
  while k and k.bit_length() in piv:
   u,t=piv[k.bit_length()];k^=u;a^=t
  if k:piv[k.bit_length()]=(k,a)
 for mask in range(1,1<<len(piv)):
  raw=0
  for i,(_,t) in enumerate(piv.values()):
   if mask>>i&1:raw^=t
  a=np.array([(raw>>j)&1 for j in range(len(L))])
  if all((a@P%2).any() for P in par):
   z=np.zeros(len(D),dtype=np.int64);z[L]=a@X%m
   ans={str(D[i]):int(z[i]) for i in np.flatnonzero(z)}
   for d,s in zip(w,levels):
    assert min(map(val,z))==s
    assert all(val(z[i])>=min(b,p[i]+s) for i in range(len(D)))
    z=A[d]@z%m
   assert not z.any()
   return ans
 return None
if __name__=='__main__':
 import json
 results={}
 for tag,dr in [('F',[0]),('FF',[0,0]),('C',[1]),('D',[1,0]),('FC',[0,1]),('RC',[1,1]),('FD',[0,1,0]),('RD',[1,1,0])]:
  out={}
  for w in product(range(4),repeat=len(dr)+1):
   if dr[-1]==0 and len(dr)>1 and w[-2]!=w[-1]^1:continue
   z=solve(w,dr,True)
   if z is not None:out[''.join(map(str,w))]=z
  print(tag,len(out),list(out)[:12],next(iter(out.values()),{}),flush=True)
  results[tag]=out
 json.dump(results,open('core.json','w'),indent=2)
