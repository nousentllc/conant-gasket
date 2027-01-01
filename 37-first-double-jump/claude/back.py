"""Backward search over the last steps before a first double jump.
A normalized state is Y = diag(2^p) u.  history = [(digit, rise)].  Conditions after step i: T_{w_i}..T_{w_1} Y = 0 mod 2^(r_i);
at the end T_d(...)= 0 mod 2^(r+2).  Dead if these force the last normalized state to be even."""
import sys, time
sys.argv=['x',sys.argv[1]]+sys.argv[2:]
from jumps import *
def wt(i,j):
    r=max(i,j)
    if r>=5: return r-2 if i==5 and j<=1 else r-1
    if r==4: return 2 if i==4 and j<=1 else 3
    if i==3 and j<2 or r<=2: return 0
    return 1 if (i,j) in [(2,3),(3,2)] else 2
p=np.array([wt(*i) for i in D]); n=len(D)
A=A.astype(np.int64)
def v2(a,K):  # valuations, K for zero
    a=a%(1<<K); low=a&-a
    return np.where(a==0,K,np.round(np.log2(np.where(a==0,1,low))).astype(int))
def howell(G,K):
    """echelon form of the row module over Z/2^K, complete for membership"""
    m=1<<K; G=G%m; G=G[(G!=0).any(1)]; piv=[]
    for j in range(G.shape[1]):
        if not len(G): break
        while True:
            val_=v2(G[:,j],K); t=int(val_.argmin()); s=int(val_[t])
            if s==K: break
            u=G[t]*pow(int(G[t,j])>>s,-1,m)%m
            G=(G-(G[:,j:j+1]>>s)*u)%m
            piv.append((j,s,u)); G[t]=u*(1<<(K-s))%m
            break
        G=G[(G!=0).any(1)]
    return piv
def inside(Z,piv,K):
    m=1<<K; Z=Z%m
    for j,s,u in piv: Z=(Z-(Z[:,j:j+1]>>s)*u)%m
    return bool((Z==0).all())
def cols(K): return np.flatnonzero(p<K)
def alive(h,d):
    """h: list of (digit,rise) oldest first"""
    r=sum(e for _,e in h); K=r+2; c=cols(K); sc=(1<<p[c])
    P=np.eye(n,dtype=np.int64)[:,c]*sc; rows_=[]; k=0; first=P.copy(); stages=[(P.copy(),0)]
    for g,e in h:
        P=A[g]@P%(1<<K)
        if e: k+=1; rows_.append(P*(1<<(K-k)))
        stages.append((P.copy(),k))
    rows_.append(A[d]@P%(1<<K))
    piv=howell(np.vstack(rows_),K)
    # every stage must be able to be odd
    return all(not inside(Q*(1<<(K-k-1)),piv,K) for Q,k in stages[::-1])
if __name__=='__main__':
    depth=int(sys.argv[2]); t0=time.time()
    for d in range(4):
        level=[[]]; print('final digit',d,'depth 0 alive',alive([],d),flush=True)
        for m in range(1,depth+1):
            new=[]
            for h in level:
                for g in range(4):
                    for e in (0,1):
                        hh=[(g,e)]+h
                        if alive(hh,d): new.append(hh)
            level=new
            print(' d',d,'depth',m,'alive',len(level),[''.join(f"{g}{'+' if e else ''}" for g,e in h) for h in level[:6]],round(time.time()-t0),flush=True)
            if not level or len(level)>3000: break
