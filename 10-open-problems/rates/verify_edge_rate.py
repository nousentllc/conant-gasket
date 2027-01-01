"""Exact certificate for the edge-strip rate. Python 3.10+ and NumPy.
No external inputs. Use normal mode, not python -O.
"""
from itertools import product
import numpy as np
assert __debug__
from math import comb
from functools import cache

def w(g):
    t,i,j=g
    return comb(i+t,2)+comb(j,2)

@cache
def donors(g,e):
    t,i,j=g
    out={}
    def put(k,x):
        if x:
            assert x%(1<<max(w(k)-w(g),0))==0
            out[k]=out.get(k,0)+x
    for u,s,offset in ([(0,0,0)] if t else [(1,0,0),(0,0,1),(0,1,0)]):
        if not j:
            put((u,offset,i),e**s)
            continue
        put((u,offset,i),sum(comb(e-d-1,j-1)*d**s for d in range(e)))
        v=[sum(comb(2*l+e-d-1,j-1)*d**s for d in (0,1)) for l in range(1,j+2)]
        for r in range(1,j+1):
            put((u,r+offset,i),v[0])
            v=[b-a for a,b in zip(v,v[1:])]
        assert v==[0]
    return out

def add(a,b,q,m):
    for g,x in b.items():
        y=(a.get(g,0)+q*x)%m
        if y:a[g]=y
        else:a.pop(g,None)

def pull(r,e,m):
    t={}
    for g,x in r.items():add(t,donors(g,e),x,m)
    return t

def dot(r,x,m):return sum(v*x.get(g,0) for g,v in r.items())%m

def reduce_row(r,piv,m,insert):
    a=r.copy()
    while a:
        g=min(a)
        v=a[g];d=v&-v
        if g not in piv or piv[g][g]>d:
            if not insert:return False
            b={};add(b,a,pow(v//d,-1,m),m)
            old=piv.get(g,{})
            piv[g]=b
            extra={};add(extra,b,m//d,m)
            if extra:reduce_row(extra,piv,m,True)
            a=old.copy()
        else:
            add(a,piv[g],-int(v//piv[g][g]),m)
    return True

def span(rows,m,close=False):
    piv={}
    for r in rows:reduce_row(r,piv,m,True)
    if close:
        while True:
            old=list(piv.values())
            new=[pull(r,e,m) for r in old for e in (0,1)]
            if all(reduce_row(r,piv,m,False) for r in new):break
            for r in new:reduce_row(r,piv,m,True)
    assert all(reduce_row(r,piv,m,False) for r in rows)
    return piv

# A finite invariant module. Recheck containment rather than assuming
# that the chosen generation or basis routine is minimal.
z={(0,2,2):1}
piv=span([z],32,True)
assert reduce_row(z,piv,32,False)
for row in piv.values():
    assert all(reduce_row(pull(row,e,32),piv,32,False) for e in (0,1))
    for k,m in ((3,16),(4,32)):
        assert (row.get((0,k,0),0)+row.get((1,k,0),0)+row.get((1,k-1,0),0))%m==0
print("Invariant module generators",len(piv),flush=True)
def system(h):
 b=[g for g in product(range(2),range(9),range(9))if w(g)<h+2]
 A=np.zeros((2,len(b),len(b)),dtype=np.int64)
 for i,g in enumerate(b):
  for e in range(2):
   for t,c in donors(g,e).items():
    if t in b:A[e,i,b.index(t)]=c%2**h
    else:assert c%2**max(h-max(w(g)-2,0),0)==0
 C=np.array([[int(g in {(0,k,0),(1,k,0),(1,k-1,0)})for g in b]for k in range(6)]).T
 return b,A,C

def build_graph():
    basis,A,_=system(3)
    A=A.astype(np.uint8)
    s=np.zeros((1,len(basis)),dtype=np.uint8)
    s[0,basis.index((0,2,2))]=1
    seen={s.tobytes():0}
    layers=[];out=[]
    while len(s):
        layers.append(s)
        r=((s@A)%8).transpose(1,0,2).reshape(2*len(s),-1)
        new=[];nxt=[]
        for a in r:
            key=a.tobytes()
            if key not in seen:
                seen[key]=len(seen)
                new.append(a)
            nxt.append(seen[key])
        out.append(np.array(nxt,dtype=np.int32).reshape(len(s),2))
        s=np.array(new)
    return basis,np.vstack(layers),np.vstack(out)

def certify(basis,U,E):
    assert len(U)==1739517
    print("Reverse rows",len(U),flush=True)
    # uint8 matrix multiplication is exact after reduction modulo 8 or
    # 16 because both divide 256. The averaging below uses signed int64.
    b,A,C=system(4)
    score=np.zeros(len(E),dtype=np.int64)
    for mask in product(range(2),repeat=4):
        s=C.copy()
        for x in mask:
            s=A[x]@s%16
        assert (s[:,2]%4==0).all()
        z=U@np.array([s[b.index(g),:3] for g in basis],dtype=np.uint8)
        a,d,y=z.T
        ok=(a%4==0)&(d%4==0)&((2*d+y)%16==8)
        score+=ok.astype(int)*((a%8==0).astype(int)+((a+d)%8==0).astype(int))
    print("Scores",np.bincount(score).tolist(),flush=True)
    assert score.max()<=32 and score.min()>=0
    v=score<<50
    for i in range(90):
        v=(v[E[:,0]]+v[E[:,1]])//2
        if i in (29,49,69,89):
            print(i+1,int(v.min()),int(v.max()),flush=True)
    assert int(v.min())==650897815574571
    assert 24*int(v.min())*100000>86717*(1<<54)

if __name__=="__main__":
    certify(*build_graph())
