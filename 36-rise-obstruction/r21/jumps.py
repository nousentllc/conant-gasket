"""Exact finite quotient of the blank-page operator. No floating point."""
from fractions import Fraction as F
from math import comb
import numpy as np
from itertools import product
import sys
bits=int(sys.argv[1])
M=1<<bits
N=next(r for r in range(6,60) if 3*r*r-26*r+7>=8*bits)
R=range(N)
w=lambda a:a*(a-1)//2
def choose(q,n):
 t=F(1)
 for j in range(n):t=t*(q-j)/(j+1)
 return t
eps=[F(0)]+[choose(F(-1,2),a-1) for a in range(1,N)]
H=[[sum((-1)**(i-b)*comb(i,b)*choose(F(b,2),k) for b in range(i+1)) for k in R] for i in R]
# Evaluate Mult.step exactly by rising second degree, including the correction.
tau=[[F(0) for j in R] for i in R]
sub=[[F(0) for j in R] for i in R]
for y in R:
 for x in range(1,N):
  if y==0:tau[x][y]=eps[x];continue
  for d in range(1,y+1):
   z=y-d
   tau[x][y]-=eps[d]*(sum(eps[i]*tau[x-i][z] for i in range(1,x))+
    sum(tau[p][s]*sub[x-p][z-s] for p in range(2,x+1) for s in range(1,z+1)))
 for k in R:
  sub[k][y]=sum(tau[i][j]*H[i][k]*H[j][y] for i in range(k+1) for j in range(y+1))
def scaled(a,b):
 t=tau[a][b]*2**(w(a)+w(b))
 assert t.denominator%2
 return (t.numerator*pow(t.denominator,-1,M))%M
def poly(e,i,k):
 return sum(comb(e,a)*comb(i,k-i-a)*2**max(0,2*i+a-k) for a in range(e+1) if i+a<=k)
def band(e,J):
 def entry(k,i):
  if J:
   if i==k+1:return 1
   if i==0:return e*(k==0)
   return poly(e+1,i-1,k)*2**max(0,w(k)-w(i))
  return poly(e,i,k)*2**max(0,w(k)-w(i))
 return np.array([[entry(k,i)%M for i in R] for k in R],dtype=np.int64)
D=list(product(R,repeat=2))
x=np.array([scaled(i,j) for i,j in D],dtype=np.int64)
x[0]=1
C=np.array([[scaled(a-i,b-j)*2**(i*(a-i)+j*(b-j))%M if i<=a and j<=b else 0 for i,j in D] for a,b in D],dtype=np.int64)
A=[]
for e,f in product(range(2),repeat=2):
 J,P=band(e,True),band(e,False)
 K,Q=band(f,True),band(f,False)
 A.append((np.kron(J,K)+np.kron(P,Q)+C@np.kron(J,Q))%M)
A=np.array(A)
# Preserve exactly all coordinates potentially live at this precision.
live=x!=0
while True:
 more=live|np.any(A[:,:,live]!=0,axis=(0,2))
 if (more==live).all():break
 live=more
rows=np.flatnonzero(live)
# Compute invariant coordinate divisibilities by monotone iteration.
def val(n):return (int(n)&-int(n)).bit_length()-1 if n else bits
v=np.array([val(i) for i in x])
cost=np.vectorize(val)(A).min(axis=0)
while True:
 a=np.minimum(v,(cost+v[None,:]).min(axis=1))
 if (a==v).all():break
 v=a
rows=np.flatnonzero(v<bits)
print(bits,N,len(rows),flush=True)
with open(f'operator{bits}.txt','w') as out:
 print(bits,len(rows),file=out)
 print(*(int(x[i]) for i in rows),file=out)
 for d in range(4):
  items=[(a,b,int(A[d,i,j])) for a,i in enumerate(rows) for b,j in enumerate(rows) if val(A[d,i,j])+v[j]<bits]
  print(len(items),file=out)
  for item in items:print(*item,file=out)
