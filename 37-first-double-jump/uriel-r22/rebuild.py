"""Independent half-step recurrence and direct, unscaled monomial expansion."""
from fractions import Fraction as F
from itertools import product
from math import comb
import numpy as np
import sys
bits=int(sys.argv[1]);assert bits==16
N=13;M=65536;R=range(N);D=list(product(R,repeat=2))
def val(x):
 x=int(x)
 return (x&-x).bit_length()-1 if x else bits
def mul(p,q):
 a=[0]*N
 for i,x in enumerate(p):
  for j,y in enumerate(q[:N-i]):
   if x and y:a[i+j]+=x*y
 return a
def power(p,n):
 a=[1]+[0]*(N-1)
 for _ in range(n):a=mul(a,p)
 return a
eps=[0]+[F((-1)**i*comb(2*i,i),4**i) for i in range(N-1)]
root=[0,F(1,2)]
for i in range(2,N):root.append(-sum(root[k]*root[i-k] for k in range(1,i))/2)
powers=[power(root,i) for i in R]
tau={};half={}
for s in range(2*N-1):
 for a,b in D:
  if a+b!=s:continue
  v=eps[a] if b==0 else 0
  for i in range(1,a+1):
   for j in range(a-i+1):
    for k in range(b+1):v-=eps[i]*tau[j,k]*half[a-i-j,b-k]
  tau[a,b]=v
 for a,b in D:
  if a+b==s:half[a,b]=sum(tau[b,j]*powers[j][a] for j in range(a+1))
def sc(i,j):return 1<<(comb(i,2)+comb(j,2))
def mod(t):
 t=F(t);assert t.denominator==1
 return t.numerator%M
def pol(e,i,J):
 if J and i==0:return [e]+[0]*(N-1)
 return mul(power([1,1],e+int(J)),power([0,2,1],i-int(J)))
x=np.array([mod(tau[k]*sc(*k)) for k in D]);x[0]=1
A=np.zeros((4,N*N,N*N),dtype=np.int64)
for d in range(4):
 e,f=divmod(d,2)
 for col,(i,j) in enumerate(D):
  a=pol(e,i,True);b=pol(f,j,True);c=pol(e,i,False);g=pol(f,j,False)
  h=[(k,l,a[k]*g[l]) for k,l in D if a[k]*g[l]]
  for row,(k,l) in enumerate(D):
   v=a[k]*b[l]+c[k]*g[l]+sum(tau[k-u,l-v]*r for u,v,r in h if u<=k and v<=l)
   A[d,row,col]=mod(v*F(sc(k,l),sc(i,j)))
if __name__=='__main__':
 import jumps
 assert np.array_equal(x,jumps.x) and np.array_equal(A,jumps.A)
 print('Match: 169 initial values and',A.size,'matrix entries mod',M)
def band(e,J):
 return np.array([[mod(pol(e,i,J)[k]*F(sc(k,0),sc(i,0))) for i in R] for k in R],dtype=np.int64)
