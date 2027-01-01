"""Writes RiseWindowData.lean: the 49 coordinate window modulo 256. Needs numpy."""
import numpy as np
from tables_tau import tri,X,L,LL,exact
from math import comb
def poly(e,i,k): return sum(comb(e,a)*comb(i,k-i-a)*2**max(0,i-(k-i-a)) for a in range(e+1) if i+a<=k)
def j(e,k,i): return 0 if 2*i<k else 1 if i==k+1 else e if i==0 else poly(1+e,i-1,k)*2**max(0,tri(k)-tri(i))
def pull(e,k,i): return 0 if 2*i+1<k else poly(e,i,k)*2**max(0,tri(k)-tri(i))
tau=lambda a,c:exact(X[a,c]*2**(tri(a)+tri(c)))
small=[[0,0,0,2,4,6,7],[0,0,0,2,3,6,7],[0,0,0,1,3,4,7],[0,0,1,2,4,5,7],[2,2,3,4,5,6,7],[3,3,4,6,6,6,7],[7]*7]
G=[(a,c) for a in range(7) for c in range(7)]; q=[small[a][c] for a,c in G]
def coef(e,f,k,i):
    return j(e,k[0],i[0])*j(f,k[1],i[1])+pull(e,k[0],i[0])*pull(f,k[1],i[1])+sum(tau(k[0]-a,k[1]-b)*2**(a*(k[0]-a)+b*(k[1]-b))*j(e,a,i[0])*pull(f,b,i[1]) for a in range(k[0]+1) for b in range(k[1]+1))
M=[np.array([[coef(d//2,d%2,k,i)%256 for i in G] for k in G]) for d in range(4)]
Z=[c for c in range(49) if q[c]==0]
def solve(d):
    out=[]
    for k in range(49):
        if q[k]==0: out.append([k]); continue
        m=q[k]; t=[(M[d][k,c]>>m)&1 for c in Z]; assert all(M[d][k,c]%(1<<m)==0 for c in Z)
        for mask in range(2048):
            S=[Z[i] for i in range(11) if mask>>i&1]
            if all(sum(M[d][o,c] for o in S)%2==t[i] for i,c in enumerate(Z)): break
        else: raise Exception((d,k))
        for c in range(49): assert (M[d][k,c]-(sum(M[d][o,c] for o in S)<<m))*2**q[c]%2**(m+1)==0,(d,k,c)
        out.append(S)
    return out
if __name__=='__main__':
    lam=[solve(d) for d in range(4)]
    print(max(len(x) for l in lam for x in l))
    s='import RiseTable\nnamespace UnitStep\n'
    for nm,fn in (('jL',j),('pL',pull)): s+=f'def {nm} : List (List (List ℤ)) := ['+',\n  '.join(LL([[fn(e,k,i) for i in range(8)] for k in range(7)]) for e in range(2))+']\n'
    for d in range(4): s+=f'def m{d} : List (List ℤ) := '+LL(M[d].tolist())+'\n'
    for d in range(4): s+=f'def lam{d} : List (List ℕ) := '+LL(lam[d])+'\n'
    open('RiseWindowData.lean','w').write(s+'end UnitStep\n')
