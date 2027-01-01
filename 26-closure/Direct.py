"""The two unscaled integer pen arrays, reduced by the weight of each index."""
from itertools import product
from pathlib import Path
import ast,re
if not __debug__: raise RuntimeError("Enable assertions")
from math import comb
from collections import defaultdict
import numpy as np
def tri(i):return i*(i-1)//2
def weight(p,i,j):return tri(i+p)+tri(j)
def kap(e,i,k):
    return sum(comb(e,u)*comb(i,k-i-u)*2**(2*i+u-k) for u in range(e+1) if 0<=k-i-u<=i)
def jap(e,i,k):
    return kap(e,i,k+1)-(kap(e,i-1,k) if i else 0)
def entry(out,src,e,f):
    p,k,l=out
    r,i,j=src
    x=kap(e,i,k) if r else jap(e,i,k)
    y=kap(f,j,l) if p else jap(f,j,l)
    return x*y+(kap(e,i,k)*kap(f,j,l) if not (p or r) else 0)
def make():
    idx=[w for w in product(range(2),range(3),range(3)) if weight(*w)<2]
    mods=np.array([4>>weight(*w) for w in idx],dtype=np.uint8)
    start=np.array([int(i==j==0) for p,i,j in idx],dtype=np.uint8)
    ops=[]
    for e,f in product(range(2),repeat=2):
        for z,m in zip(idx,mods):
            p,k,l=z
            for w in product(range(2),range(k+2),range(l+2)):
                assert (entry(z,w,e,f)*max(1,4>>weight(*w)))%int(m)==0
        ops.append(np.array([[entry(z,w,e,f)%4 for w in idx] for z in idx],dtype=np.uint8))
    return idx,mods,start,ops
def close():
    idx,m,s,ops=make()
    print(idx,m)
    X=s[None,:]
    for t in range(21):
        Y=np.unique(np.concatenate([X]+[(X@A.T)%m for A in ops]),axis=0)
        print(t,len(X),flush=True)
        if len(Y)==len(X):break
        X=Y
    else:raise ValueError('no closure')
    assert len(X)==3503
    rows=np.eye(len(m),dtype=np.uint8)[:1]
    for n in range(1,5):
        rows=np.concatenate([rows@A%4 for A in ops])
        Z=X@rows.T%4
        print(n,len(np.unique(Z,axis=0)))
        assert len(np.unique(Z,axis=0))==[None,256,3194,3444,3444][n]
        if n==3:
            I=[46,2,40,38,61,59,39,29,10,37]
            assert len(np.unique(Z[:,I],axis=0))==3444
            print('ten',I,'recover 3444 classes')
    return X

def matrix():
    idx,m,s,ops=make()
    rows=np.eye(len(m),dtype=np.uint8)[:1]
    for _ in range(3):
        rows=np.concatenate([rows@A%4 for A in ops])
    N=np.array(list(product(*(range(z) for z in m))),dtype=np.uint8)
    assert len(N)==2**19
    for j in range(64):
        N=N[(N@rows[j])%4==0]
    print('kernel',len(N),N[:4])
    print('origin',not N[:,0].any(),'invariant',all(not (((N@A.T)%m)@rows.T%4).any() for A in ops))
    assert len(N)==4 and not N[:,0].any()
    assert all(not (((N@A.T)%m)@rows.T%4).any() for A in ops)
    X=close()
    Z=np.unique(X@rows.T%4,axis=0)
    groups=defaultdict(list)
    for i,z in enumerate(Z):
        groups[(z%2).tobytes()].append(i)
    D=np.unique(np.vstack([((Z[i,None,:]-Z[i])//2%2).reshape(-1,64) for i in groups.values()]),axis=0)
    print('differences',len(D))
    base=[0,1,2,3,4,8,10,17,21,32,40]
    L=D[:,base]@(1<<np.arange(11))
    assert len(D)==len(set(L))==1970
    E=np.zeros((2048,64),dtype=np.uint8)
    # Solve for the images of the standard basis, even if absent in D.
    pairs={int(v):i for i,v in enumerate(L)}
    B=[]
    for j in range(11):
        x=next(w for w in pairs if w^(1<<j) in pairs)
        B.append(D[pairs[x]]^D[pairs[x^(1<<j)]])
    E=((np.arange(2048)[:,None]>>np.arange(11))%2)@np.array(B)%2
    assert np.array_equal(E[L],D)
    assert np.array_equal(E[:,base]@(1<<np.arange(11)),np.arange(2048))
    missing=sorted(set(range(2048))-set(pairs))
    print('missing',missing)
    assert all((u^v) not in missing for u in missing for v in missing)
    lean=Path(__file__).with_name('Ten.lean').read_text()
    assert missing==ast.literal_eval(re.search(r'def missing .* := (.*)',lean).group(1))
    assert sum(1<<i for i in missing)==int(re.search(r'def mask .* := (.*)',lean).group(1))
    print('Missing list and mask agree with Ten.lean')
    return Z
if __name__=='__main__':matrix()
