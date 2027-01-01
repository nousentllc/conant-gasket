
"""Claim: no history  (any step), flat, rise^k, jump>=2  exists, for every k >= 0.
Backward closure.  A target is a lattice Q of normalized states Y in M0 = {2^p | Y}, known modulo 2^J only (so an over-approximation).
  before(g,e,Q) = {Y in M0 : T_g Y in 2^e Q},  computed modulo 2^(J+e), then weakened to precision J.
States are primitive, so a target is split by its parity z != 0, and both parities (before and after) are required to be odd together."""
import sys,time
KM=int(__import__('os').environ.get('KM','12'))
LIM=float(__import__('os').environ.get('LIM','600'))
_J=int(sys.argv[1]); sys.argv=['x','16']
from cases import *          # Uriel's operator A and profile p
J=_J
A=A.astype(np.int64)
def el(G,m,cols):
    """eliminate the first `cols` columns over Z/2^m (Howell style); returns the remaining generators, zero there"""
    M_=1<<m; G=G%M_; G=G[(G!=0).any(1)]
    for j in range(cols):
        while True:
            c=G[:,j]; nz=np.flatnonzero(c)
            if not len(nz): break
            low=c[nz]&-c[nz]; t=nz[int(low.argmin())]; s=int(low.min())
            u=G[t]*pow(int(G[t,j]//s),-1,M_)%M_
            G=(G-(G[:,j:j+1]//s)*u)%M_; G[t]=u*(M_//s)%M_
            G=G[(G!=0).any(1)]
            break
    return G
def canon(G,m):
    """Howell normal form: canonical for the row module over Z/2^m"""
    M_=1<<m; G=G%M_; G=G[(G!=0).any(1)]; out=[]
    for j in range(G.shape[1]):
        nz=np.flatnonzero(G[:,j])
        if not len(nz): continue
        c=G[nz,j]; low=c&-c; t=nz[int(low.argmin())]; s=int(low.min())
        u=G[t]*pow(int(G[t,j]//s),-1,M_)%M_
        G=(G-(G[:,j:j+1]//s)*u)%M_; G[t]=u*(M_//s)%M_
        G=G[(G!=0).any(1)]; out.append((j,s,u))
    # reduce upwards
    rows_=[u.copy() for _,_,u in out]
    for a in range(len(out)):
        j,s,_=out[a]
        for b in range(a):
            rows_[b]=(rows_[b]-(rows_[b][j]//s)*rows_[a])%M_
    return np.array(rows_,dtype=np.int64).reshape(len(rows_),G.shape[1] if len(rows_)==0 else -1)
L0=np.flatnonzero(p<J)
def gens(K):  # generators of M0 modulo 2^K on the columns with p<K
    c=np.flatnonzero(p<K); return c,np.diag(1<<p[c]).astype(np.int64)
def sub_kernel(G,phi):
    """generators of {y in <G> : phi=0}, phi: F2-vector per generator"""
    G=G.copy(); phi=phi%2; t=np.flatnonzero(phi)
    if not len(t): return G
    k=t[0]
    for i in t[1:]: G[i]=G[i]-G[k]
    G[k]=2*G[k]; return G
def split(G,K,c,extra=None):
    """G generates a lattice mod 2^K on columns c. extra: for each generator, parity functional of the next state (0/1), which must be 1 as well.
    yields for every nonzero parity z the sublattice {y : parity in {0,z} and parity flag == extra}"""
    P=G%2
    # basis of the parity space
    B=G.copy(); ex=None if extra is None else extra.copy()%2
    piv=[]; used=[]
    for j in range(P.shape[1]):
        r=[i for i in np.flatnonzero(B[:,j]%2) if i not in used]
        if not r: continue
        t=r[0]; used.append(t)
        for i in np.flatnonzero(B[:,j]%2):
            if i!=t:
                B[i]=(B[i]-B[t])%(1<<K)
                if ex is not None: ex[i]^=ex[t]
    rest=[i for i in range(len(B)) if i not in used]
    d=len(used)
    for mask in range(1,1<<d):
        S=[used[i] for i in range(d) if mask>>i&1]
        y=B[S].sum(0)%(1<<K)
        # lattice: y, 2*B[used], B[rest]  (rest are even)
        H=np.vstack([y[None],2*B[used],B[rest]]) if rest else np.vstack([y[None],2*B[used]])
        if ex is None: yield H; continue
        e=np.concatenate([[int(ex[S].sum()%2)],np.zeros(d,dtype=np.int64),ex[rest]]).astype(np.int64)
        # need y' = odd multiple of y plus evens, with extra = 1
        flag=np.zeros(len(H),dtype=np.int64); flag[0]=1
        if e[0]==0 and not e[1:].any(): continue          # next state never primitive
        yield sub_kernel(H,(e+flag)%2)
def before(g,e,Q,J=None,exact=False):
    J=J or globals()['J']; L0=np.flatnonzero(p<J)
    """Q: generators mod 2^J on L0, parity space one-dimensional. returns list of canonical lattices"""
    K=J+e; c,M0=gens(K)
    TY=(M0@A[g][np.ix_(L0,c)].T)%(1<<K)
    # the image must be 0 in the columns outside L0 modulo 2^J after division: automatic by the profile
    z=Q%2; jz=np.flatnonzero(z.any(0))[0]
    top=np.hstack([TY,M0]); bot=np.hstack([(Q<<e)%(1<<K),np.zeros((len(Q),len(c)),dtype=np.int64)])
    # remember the parity of the next state: eliminate with a tag = coefficient of the odd generator
    tag=np.concatenate([np.zeros(len(M0),dtype=np.int64),(Q[:,jz]%2)])
    # the parity of T_gY/2^e is read off directly afterwards
    G=el(np.vstack([top,bot]),K,len(L0))[:,len(L0):]
    if not len(G): return []
    N_=(G@A[g][np.ix_(L0,c)].T)%(1<<K); assert not (N_%(1<<e)).any()
    nxt=((N_>>e)%2)
    res=[]
    pos=[int(np.flatnonzero(c==k)[0]) for k in L0]
    for H in split(G,K,c,nxt[:,jz]):
        res.append(canon(H,K) if exact else canon(H[:,pos],J))
    return res
def terminal(d):
    c,M0=gens(J) if J>2 else gens(2)
    TY=(M0@A[d][:,c].T)%4
    # conditions modulo 4 only; generators modulo 2^J: lift by adding 4*M0
    m=max(J,2); G=np.hstack([TY*(1<<(m-2)),M0]); G=el(G,m,TY.shape[1])[:,TY.shape[1]:]
    G=np.vstack([G,4*M0])%(1<<m)
    return [canon(H,J) for H in split(G,J,c)]
key=lambda Q:(Q.shape,Q.tobytes())
if __name__=='__main__':
    # for one fixed first digit e: exact targets along e-constant words; flat predecessors are then weakened to precision 2 (mod 4) only.
    import hashlib
    e=int(__import__('os').environ['E']); t0=time.time(); k=0; L2=np.flatnonzero(p<2)
    layer={(2*e+f,):terminal(2*e+f) for f in (0,1)}; first=None
    while k<KM and time.time()-t0<LIM:
        Jk=k+2; c=np.flatnonzero(p<Jk); pos=[int(np.flatnonzero(c==x_)[0]) for x_ in L2]
        words=set(); tot=0; types={}; nt=0
        for w,Qs in layer.items():
            for Q in Qs:
                nt+=1
                for b in range(4):
                    for F in before(b,0,Q,Jk,True):
                        tot+=1; words.add((b,)+w); F2_=canon(F[:,pos],2); types[key(F2_)]=F2_
        dead=sum(0==sum(len(before(a,ep,F2_,2,True)) for a in range(4) for ep in (0,1)) for F2_ in types.values())
        if first is None: first=set(types); hist=[]
        hist.append(set(types)); union=set().union(*hist)
        eqs=[j for j in range(k) if hist[j]==hist[k]]; par={tuple(D[i] for i in L2[(F2_%2).max(0)>0]) for F2_ in types.values()}
        print('e',e,'rises',k,'targets',nt,'flat predecessors',tot,'words',len(words),'same e',all(w[0]//2==e for w in words),'last two differ',all(w[-1]!=w[-2] for w in words),
              '| types mod 4',len(types),'union so far',len(union),'equal to the set at k =',eqs,'parities',len(par),'| excluded with any earlier step',dead,round(time.time()-t0,1),flush=True)
        new={}
        if k+1<KM:
            for w,Qs in layer.items():
                for f in (0,1):
                    U={}
                    for Q in Qs:
                        for V_ in before(2*e+f,1,Q,Jk,True): U[key(V_)]=V_
                    if U: new[(2*e+f,)+w]=list(U.values())
        layer=new; k+=1
