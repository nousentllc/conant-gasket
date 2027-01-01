"""Standalone R22 certificate checker. Usage: python3 audit.py 16. No search code imported."""
import sys
if "--half" in sys.argv: from rebuild import *
else: from jumps import *
import json
if not __debug__ or bits!=16 or N!=13: raise ValueError('use 16 and leave assertions on')
C=json.load(open('rules.json'))
def wt(i,j):
 r=max(i,j)
 if r<6:return [[0,0,0,2,4,6],[0,0,0,2,3,6],[0,0,0,1,3,4],[0,0,1,2,4,5],[2,2,3,4,5,6],[3,3,4,6,6,6]][i][j]
 if r<12:return r+1
 return (3*r*r-26*r+14)//8-1
q=np.array([wt(*k) for k in D])
assert all(val(z)>=s for z,s in zip(x,q))
L=np.flatnonzero(q==0);J=np.flatnonzero(q<=5);n=len(J)
assert len(L)==11 and n==30
B=np.arange(2048)[:,None]>>np.arange(11)&1
for d,t in enumerate(A):
 K=B[(B@t[np.ix_(L,L)].T%2==0).all(1)]
 for i in range(len(D)):
  if not q[i] or max(D[i])>=12:continue
  a=t[i]*(1<<q)
  assert not (a%(1<<q[i])).any()
  assert not ((a[q>0]>>q[i])%2).any()
  assert not (K@(a[L]>>q[i])%2).any()
 # low JP estimate for R21 high-radius proof
 bare=np.kron(band(d//2,True),band(d%2,False))
 for i,k in enumerate(D):
  if max(k)>=12:continue
  for a in k:
   if a:
    bound=(3*a*a-26*a+14)//8
    assert all(val(t0)+q[j]>=bound for j,t0 in enumerate(bare[i]))
 for r in A:
  assert (t@x%2).any() and ((r@(t@x%2))%2).any()
print('profile, low tensors, seed and first two flats passed')
T=A[:,J][:,:,J]%64
P=np.zeros((2048,n),dtype=int);P[:,q[J]==0]=B
labels=[2,18,576,578,594,1728,1730,1746]
targets=[0]+labels
# Separators. Check every possible input parity, even outside the kernels.
for k,(u,t) in enumerate(product(T,repeat=2)):
 Z=np.hstack([2*u.T,(t@u).T])*(1<<q[J,None])
 H=np.array(C['parity'][k],dtype=int)
 assert not (Z@H.T%8).any()
 V=P@H[:,:n].T%2
 for y in targets:
  ids=np.flatnonzero((V==(P[y]@H[:,n:].T%2)).all(1))
  assert set(ids)<=set(targets),(k,y,ids)
print('backward parity closure passed')
rules={tuple(map(int,k.split(','))):np.array(v,dtype=int) for k,v in C['rules'].items()}
assert all(x in labels and y in labels and d in range(4) for x,d,y in rules)
Id=np.eye(n,dtype=int)
def eq(R,y,m):
 R=np.atleast_2d(R)
 return np.column_stack([R,-np.broadcast_to(y,len(R))])*(64//m)%64
profile=[eq(Id[i],0,1<<int(q[j])) for i,j in enumerate(J) if q[j]]
false=eq(np.zeros(n,dtype=int),1,2)
def entails(A,B):
 # Explicitly multiply the found coefficients by ORIGINAL hypotheses.
 H=np.hstack([A,np.eye(len(A),dtype=int)])
 V=np.hstack([B,np.zeros((len(B),len(A)),dtype=int)])
 for j in range(n+1):
  if not H[:,j].any():continue
  i=min(np.flatnonzero(H[:,j]),key=lambda i:val(H[i,j]))
  g=1<<val(H[i,j]);u=H[i]*pow(int(H[i,j]//g),-1,64)%64
  V=(V-V[:,j:j+1]//g*u)%64
  H=(H-H[:,j:j+1]//g*u)%64;H[i]=u*(64//g)%64
 return not ((V[:,n+1:]@A+B)%64).any()
def obligations(G,H,x):
 # next input H z / 2 has label x
 total=0
 for d,t in enumerate(T):
  for y in targets:
   if (t@P[x]%2).any():continue
   Z=np.vstack(profile+G+[eq(H,2*P[x],4),eq(t@H,4*P[y],8)])
   key=(x,d,y)
   if key not in rules:goal=false
   else:
    r=rules[key]
    goal=np.column_stack([r[:,:n]@H,2*r[:,n]])%64
   assert entails(Z,goal) or entails(Z,false),key
   total+=1
 return total
count=0
for u,t in product(T,repeat=2):
 for h in labels:count+=obligations([eq(u,0,2)],t@u,h)
print('flat entry implications',count,flush=True)
count=0
for (h,d,y),r in rules.items():
 count+=obligations([2*r,eq(Id,P[h],2),eq(T[d],2*P[y],4)],T[d],y)
print('rise step implications',count,flush=True)
print('PASS')
