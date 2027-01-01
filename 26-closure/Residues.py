"""Exact finite computations, independent of the Lean proof for binary states."""
from pathlib import Path
if not __debug__: raise RuntimeError("Enable assertions")
import Direct
real=Direct.matrix()
import runpy, numpy as np
from collections import defaultdict
folder=Path(__file__).resolve().parent
R=runpy.run_path(str((folder if (folder/'R11-grid.py').exists() else folder.parent/'25-grid')/'R11-grid.py'))
ops,tau=R['compute'](6)
ops=np.array(list(ops.values()),dtype=np.uint8)
start=np.array(list(tau.values()),dtype=np.uint8)
start[0]+=1
for q in [2,4]:
    X=(start%q).reshape(1,-1)
    counts=[1]
    for it in range(20):
        Y=np.unique(np.concatenate([X]+[X@A.T%q for A in ops]),axis=0)
        if len(Y)==len(X):break
        X=Y
        counts.append(len(X))
    else:raise AssertionError('not closed')
    print(q,'closure sizes',counts,flush=True)
    assert len(X)=={2:35,4:3444}[q]
    print('support',[(int(i//6),int(i%6)) for i in np.flatnonzero(np.any(X,axis=0))])
    assert not X.reshape(-1,6,6)[:,5,:].any() and not X.reshape(-1,6,6)[:,:,5].any()
    # If readings in one parity fibre have the same parity, each mod-4
    # linear probe can give only two distinct outcomes there.
    groups=defaultdict(list)
    for i,r in enumerate(X):
        groups[(r%2).tobytes()].append(i)
    print('max parity fibre',max(map(len,groups.values())))
    rows=np.eye(36,dtype=np.uint8)[:1]
    for n in range(1,6):
        rows=np.concatenate([rows@A%q for A in ops])
        Z=X@rows.T%q
        print('depth',n,'classes',len({row.tobytes() for row in Z}),flush=True)
        if q==4 and n==3:
            assert np.array_equal(real,np.unique(Z,axis=0))
            print("All 3444 length-three signatures match direct pen enumeration")
            # Collect all possible same-parity differences, divided by 2.
            D=np.unique(np.vstack([((X[i,None,:]-X[i])//2%2).reshape(-1,36) for i in groups.values()]),axis=0)
            d=R['rank2'](D)
            print('even differences incl zero',len(D),'rank',d)
            order=[]
            for i in range(len(rows)):
                if R['rank2'](D@rows[order+[i]].T%2)>len(order):order.append(i)
            print('basis readings',order,'classes',len(np.unique(Z[:,order],axis=0)))
            # Identify E=span(D) with F2^d by these independent coordinates.
            L=(D@rows[order].T%2)@(1<<np.arange(d))
            assert len(set(L))==len(D)
            missing=set(range(1<<d))-set(map(int,L))
            def extend(U,last):
                yield U
                for v in sorted(missing):
                    if v<=last or v in U:continue
                    W={v^w for w in U}
                    if W<=missing:yield from extend(U|W,v)
            U=max(extend({0},0),key=len)
            print('largest avoiding subspace',sorted(U),'hence lower bound',d-(len(U).bit_length()-1))
            assert len(U)==2 and d==11
            best=[46,2,40,38,61,59,39,29,10,37]
            assert len(np.unique(Z[:,best],axis=0))==len(X)
            print('verified probes',best)
