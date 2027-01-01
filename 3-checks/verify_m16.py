"""The group M16 = <r,s | r^8 = s^2 = 1, srs = r^5>: does a point end white exactly when it does so for eight colours in Z/8 and for the dihedral group?
One linear machine for all three is read off from drawings (see verify_groups_independent.py); then 100000 random points are followed for 500 levels.
Python 3.10+, numpy.  About five minutes and 6 GB for the frame (r,s); python3 verify_m16.py all tries all three frames."""
import sys, numpy as np
import verify_groups_independent as V
from verify_twins import Grp, ext, cyc, meta, draw
def pics(G, code, n):
    c=np.array([code(g) for g in G.L],np.uint8); out=[]; full=draw(G,n+1)
    for l in range(n+1):
        VV,H=full[l+1]; out.append((c[VV[1::2,::2]],c[H[::2,1::2]],c[H[1::2,1::2]]))
    return out
def machine(plist,LP=6,LS=5):
    """plist: list of functions level-> three arrays of small codes; joined"""
    n=LP+1+LS
    joined=[]
    for l in range(n+2): joined.append(tuple(sum(p[l][i].astype(np.uint8)<<sh for p,sh in plist) for i in range(3)))
    old=(V.draw,V.group); V.draw=lambda _,k: iter([t for t in joined[:k+1]]); V.group=lambda _:None
    # codes up to 5 bits: widen by reading 5-bit fields
    src=open(V.__file__).read(); a=src.index('class Machine'); b=src.index('if __name__'); s=src[a:b].replace('astype(np.uint16) << (3 * k)','astype(np.uint16) << (5 * k)').replace('s.d <= 64','s.d <= 640')
    s=s.replace('for t in draw(group(name), n + 1)','for t in JOINED[:n+2]'); s=s[:s.index('        s.tab = ')].replace('assert s.d <= 640 and s.ranks[-1] == s.ranks[-2]','print(s.ranks, flush=True); assert s.ranks[-1] == s.ranks[-2]')
    ns={'np':np,'DIG':V.DIG,'JOINED':joined}; exec(s,ns); m=ns["Machine"]("x",LP,LS); V.draw,V.group=old; return m
E0=(0,0)
for frame,zf in [(((1,0),(0,1)),(1,0)),(((1,0),(1,1)),(1,1)),(((0,1),(1,0)),(0,1))][:3 if 'all' in sys.argv else 1]:
    h,v=frame; n=13
    m16=pics(Grp(E0,meta(0,0,5),h,v),lambda g:g[0]+8*g[1],n)
    z8=pics(Grp(0,cyc(8),*zf),lambda g:g,n)
    # D8(0,0)-bit of the reduced frame
    B=Grp((0,0,0),ext(0,0)[1],(h[0]%2,h[1],0),(v[0]%2,v[1],0)); d8=pics(B,lambda g:g[2],n); y=pics(B,lambda g:g[1],n)
    # pointwise: top bit of M16 = top bit of Z8 xor the D8 bit
    for l in range(n):
        for i in range(3): assert (((m16[l][i]>>2)&1)==((z8[l][i]>>2)&1)^d8[l][i]).all() and ((m16[l][i]&3)==(z8[l][i]&3)).all()
    J=machine([(z8,0),(y,3),(d8,4)]); d=J.d; print('frame',frame,'identity holds; joint machine',d,'bits',J.ranks,flush=True)
    A=[]
    for q in V.DIG:
        X=np.zeros((d,d),np.uint8)
        for i,a in enumerate(J.A[q]):
            for j in range(d): X[i,j]=a>>j&1
        A.append(X)
    O=np.array([[o>>k&1 for k in range(15)] for o in J.out],np.uint8)            # outputs: 3 segments x 5 bits (x0,x1,w,y,z)
    N=100000; rng=np.random.default_rng(1); S=np.zeros((N,d),np.uint8); S[:,0]=1
    for t in range(500):
        q=rng.integers(0,4,N); T=np.empty_like(S)
        for k in range(4): w=q==k; T[w]=(S[w].astype(np.float32)@A[k].astype(np.float32)%2).astype(np.uint8)
        S=T
    # observable subspace of M16: smallest invariant space of functionals with x0,x1,w+z,y
    F=[]
    for s in range(3): F+= [O[:,5*s]]+[O[:,5*s+1]]+[O[:,5*s+2]^O[:,5*s+4]]+[O[:,5*s+3]]
    def span(F):
        piv={}; st=[f.copy() for f in F]; B=[]
        while st:
            f=st.pop().copy(); r=f.copy()
            while r.any():
                p=int(np.flatnonzero(r)[0])
                if p in piv: r^=piv[p]
                else: piv[p]=r.copy(); B.append(f); st+=[(a.astype(int)@f%2).astype(np.uint8) for a in A]; break
        return np.array(B)
    b16=span(F); w16=((S.astype(np.float32)@b16.T.astype(np.float32)%2)==0).all(1)
    fz=[O[:,5*s+k] for s in range(3) for k in range(3)]; fd=[O[:,5*s+k] for s in range(3) for k in (0,3,4)]
    wz=((S.astype(np.float32)@span(fz).T.astype(np.float32)%2)==0).all(1); wd=((S.astype(np.float32)@span(fd).T.astype(np.float32)%2)==0).all(1)
    print('  white: M16',w16.mean(),' Z8',wz.mean(),' D8',wd.mean(),' both',(wz&wd).mean(),' M16 but not both:',int((w16&~(wz&wd)).sum()),' both but not M16:',int((~w16&wz&wd).sum()),' se',(w16.mean()/N)**.5,flush=True)
