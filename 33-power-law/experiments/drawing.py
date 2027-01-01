import numpy as np
import sys
bits=int(sys.argv[1]);M=2**bits
with open(f'operator{bits}.txt') as f:
 b,N=map(int,next(f).split());assert bits==b
 x=np.array([list(map(int,next(f).split()))],dtype=np.int64)
 A=np.zeros((4,N,N),dtype=np.int64)
 for d in range(4):
  for _ in range(int(next(f))):
   i,j,k=map(int,next(f).split());A[d,i,j]=k
# Independent line drawing from ConantGasket.Rule.
h=v=np.ones((1,1),dtype=np.int64)
hist=0
for level in range(10):
 P=h.cumsum(axis=1)%M
 assert np.array_equal(P.reshape(-1),x[:,0]),level
 hist+=len(x)
 print('depth',level,'origins matched',len(x),'mod',M,flush=True)
 if level==9:break
 n=len(h)
 y=np.empty((2*n,n),dtype=np.int64)
 y[0::2]=v;y[1::2]=P
 v=np.repeat(y,2,axis=1)
 old=h
 h=np.empty((2*n,2*n),dtype=np.int64)
 h[:,0::2]=np.repeat(old,2,axis=0)
 h[:,1::2]=y.cumsum(axis=0)%M
 z=np.empty((2*n,2*n,N),dtype=np.int64)
 for d in range(4):
  c=z[d//2::2,d%2::2,:]
  c.fill(0)
  for i,j in zip(*np.nonzero(A[d])):
   c[:,:,i]+=x[:,j].reshape(n,n)*A[d,i,j]
 x=z.reshape(-1,N)%M
print('total',hist)
