"""Conant square experiment. Requires Python 3 and NumPy. Run with assertions enabled."""
from fractions import Fraction as Q
from math import comb
from itertools import product
from pathlib import Path
import sys

def compute(N):
    I=range(N)
    cells=list(product(I,I))
    d=lambda i:i*(i-1)//2
    a=[Q(0)]*N
    t=a.copy()
    a[1]=1
    t[1]=Q(1,2)
    for n in range(2,N):
        t[n]=-sum(t[i]*t[n-i] for i in range(1,n))/2
        a[n]=-sum(a[i]*t[n-i] for i in range(1,n))
    H=[[int(k==0) for k in I]]
    for n in I[1:]:
        H.append([sum(t[i]*H[-1][k-i] for i in range(1,k+1)) for k in I])
    C=[[Q(0)]*N for _ in I]
    for y in I:
        for x in I:
            if y==0:
                C[x][0]=a[x]
                continue
            for j in range(1,y+1):
                z=y-j
                C[x][y]-=a[j]*sum(a[i]*C[x-i][z] for i in range(1,x+1))
                for p in range(2,x+1):
                    for s in range(1,z+1):
                        k,m=x-p,z-s
                        sub=sum(C[u][v]*H[u][k]*H[v][m] for u in range(k+1) for v in range(m+1))
                        C[x][y]-=a[j]*C[p][s]*sub
    def red(z):
        z=Q(z)
        assert z.denominator%2
        return z.numerator*pow(z.denominator,-1,8)%8
    tau={(i,j):red(C[i][j]*2**(d(i)+d(j))) for i,j in cells}
    def poly(e,i,k):
        return sum(comb(e,r)*comb(i,k-i-r)*2**(2*i+r-k)
                   for r in range(e+1) if 0<=k-i-r<=i)
    def J(e,k,i):
        return red((poly(1+e,i-1,k) if i else int(k==0)*e)*Q(2)**(d(k)-d(i)))
    def U(e,k,i):
        return red(poly(e,i,k)*Q(2)**(d(k)-d(i)))
    def row(e,f,k,l):
        out=[]
        for i,j in cells:
            v=J(e,k,i)*J(f,l,j)+U(e,k,i)*U(f,l,j)
            for (p,q),c in tau.items():
                if c and p<=k and q<=l:
                    v+=c*2**(p*(k-p)+q*(l-q))*J(e,k-p,i)*U(f,l-q,j)
            out.append(v%8)
        return out
    ops={2*e+f:[row(e,f,k,l) for k,l in cells] for e,f in product(range(2),repeat=2)}
    return ops,tau
def mv(M,v):return [sum(a*b for a,b in zip(row,v))%8 for row in M]

import numpy as np
from itertools import product
def rank2(a):
    a=a.copy()%2
    m,n=a.shape
    k=0
    for c in range(n):
        nz=a[k:,c].nonzero()[0]
        if len(nz)==0: continue
        i=k+nz[0]; a[[i,k]]=a[[k,i]]
        a[k+1:]^=a[k+1:,c:c+1]*a[k]
        k+=1
    return k

def branch(e,f,N):
    j=np.eye(N,k=1,dtype=np.uint8)
    j[0,0]=e
    j[1,1]=1-e
    if N>2:j[2,2]=1
    k=np.eye(N,k=1,dtype=np.uint8)
    k[0,0]=f;k[1,1]=1-f
    if N>2:k[2,2]=1
    p=np.zeros((N,N),dtype=np.uint8);q=p.copy()
    p[0,0]=q[0,0]=1;p[1,0]=e;q[1,0]=f
    u=np.zeros_like(p);u[1:4,0]=1
    return (np.kron(j,k)+np.kron(p+u@j,q))%2

from itertools import combinations
def matrix(n):
    N=n+1
    orig,_=compute(N)
    T={(e,f):np.array(orig[2*e+f],dtype=np.uint8)%2 for e,f in product(range(2),repeat=2)}
    for (e,f),b in T.items():
        assert (b==branch(e,f,N)).all(),(n,e,f,np.argwhere(b!=branch(e,f,N))[:8])
    W=list(product((0,1),repeat=n))
    z=np.zeros(N*N,dtype=np.uint8);z[0]=1
    mat=np.array([[z.copy() for _ in W] for _ in W])
    for i,u in enumerate(W):
        for j,v in enumerate(W):
            for k in reversed(range(n)):
                mat[i,j,:]=mat[i,j,:]@T[u[k],v[k]]%2
    return mat
if __name__=='__main__':
 for n in [1,2,3,4,5,6]:
    mat=matrix(n); N=n+1; L=2**n
    print(n,'rank=',rank2(mat.reshape((-1,N*N))),flush=True)
    if n<=3:
     for x,y in [(N,N),(N,N+1),(N+1,N)]:
        if max(x,y)>L:continue
        best=0;nc=0;first=None;tried=0
        for i,j in product(combinations(range(L),x),combinations(range(L),y)):
            q=rank2(mat[np.ix_(i,j)].reshape(x*y,N*N))
            tried+=1
            if q>best:best=q;first=i,j
            if q==N*N:nc+=1
        print((x,y),best,nc,tried,first,flush=True)
