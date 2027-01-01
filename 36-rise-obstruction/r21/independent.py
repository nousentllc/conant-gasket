# Direct check of impossibility of D via a different calculation:
# candidate x after one flat is a lift from the 13-coordinate kernel.
from cases import *
I=np.flatnonzero(p<2)
L=np.flatnonzero(p==0)
def masks(n):return np.arange(1<<n)[:,None]>>np.arange(n)&1
Q=np.zeros((2048,13),dtype=np.int64)
Q[:,p[I]==0]=masks(11)
H=2*masks(13)
def check(X,Z):
 # generator elimination, project targets alongside generators
 Y=X.copy()%8;Z=Z.copy()%8
 for j in range(Y.shape[1]):
  if not Y[:,j].any():continue
  t=min(range(len(Y)),key=lambda i:val(Y[i,j]))
  s=1<<val(Y[t,j])
  u=Y[t]*pow(int(Y[t,j]//s),-1,8)%8
  Y=(Y-Y[:,j:j+1]//s*u)%8
  Y[t]=u*(8//s)%8
  Z=(Z-Z[:,j:j+1]//s*u)%8
 return (Z==0).all(1)
for d,t in enumerate(A):
 T=t[np.ix_(I,I)]
 K=Q[(Q@T.T%2==0).all(1)][1:]
 W=np.concatenate([(H+z)[((H+z)@T.T%4==0).all(1)] for z in K])
 assert len(W)==112
 for j,B in enumerate(A):
  for i,C in enumerate(A):
   X=(B@C)[I,:].T*(1<<p[:,None])
   X=np.hstack([X,4*C[L,:].T*(1<<p[:,None])])
   Z=np.hstack([2*W,np.zeros((len(W),len(L)),dtype=np.int64)])
   assert not check(X,Z).any(),(i,j,d)
print('D excluded for 64 words, including imprimitive initial input')
