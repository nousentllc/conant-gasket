"""A separate interval check from integer prefix sums. Standard library only."""
from fractions import Fraction
from math import comb
from functools import cache

def coefficients(e,j,pred):
    if j==0:
        return [e,1] if pred else [1]
    def split(weight):
        out=[sum(comb(e-d-1,j-1)*weight(d) for d in range(e))]
        v=[sum(comb(2*r+e-d-1,j-1)*weight(d) for d in (0,1))
           for r in range(1,j+2)]
        while len(v)>1:
            out.append(v[0])
            v=[b-a for a,b in zip(v,v[1:])]
        assert v==[0]
        return out
    copy=split(lambda d:1)
    if not pred:
        return copy
    return [x+y for x,y in zip(split(lambda d:d)+[0],[0]+copy)]

def backward(D,cap=100000):
    block=3**D
    @cache
    def donor(i,e,key):
        field,a=divmod(key,block)
        stride=3**(D-1-i)
        j=(a//stride)%3
        out=0
        for pred in range(1+int(field==i)):
            old=(field-pred)%D
            for k,c in enumerate(coefficients(e,j,pred)):
                if c%2:
                    assert k<=2
                    out ^= 1 << (old*block+a+(k-j)*stride)
        return out
    @cache
    def step(i,e,x):
        t=0
        while x:
            low=x&-x
            t ^= donor(i,e,low.bit_length()-1)
            x-=low
        return t
    start=1<<(D*block-1)
    rows=[start]
    ids={start:0}
    out=[]
    for x in rows:
        paths=[x]
        for i in reversed(range(D)):
            paths=[step(i,e,y) for y in paths for e in (0,1)]
        for y in paths:
            if y not in ids:
                ids[y]=len(rows)
                rows.append(y)
                if len(rows)>cap:
                    raise RuntimeError("orbit exceeds exploration cap")
        out.append([ids[y] for y in paths])
    blank=sum(1<<(f*block) for f in range(D))
    return out,[1-(r&blank).bit_count()%2 for r in rows]

def interval(D,p,n):
    out,y=backward(D)
    print("dimension",D,"rows",len(out),flush=True)
    # Further averaging cannot increase the maximum or decrease the minimum.
    for _ in range(n):
        y=[sum(y[j] for j in row) for row in out]
    den=1<<(D*n)
    lo,hi=Fraction(min(y),den),Fraction(max(y),den)
    scale=10**32
    print("all subsequent values lie between",int(lo*scale),"and",
          int(hi*scale)+1,"in units of 10^-32")
    assert lo <= p <= hi and hi-lo < Fraction(1,10**30)
    print("candidate",p,"enclosed at step",n)

if __name__=="__main__":
    interval(2,Fraction(17,40),512)
    interval(3,Fraction(294619023251,569055820288),512)
    interval(4,Fraction(67752773685375595295940871667506318947073286119155811,
                        137568108704440350823998505156816760318009759272714240),1024)
