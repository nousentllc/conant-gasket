"""Test the constant-space reduction on *every* quotient input through D=10.
All basis coefficients are propagated simultaneously in separate bits.
"""
def sweep(d,u,digits):
    for j,e in enumerate(digits):
        w={}
        for (i,a),c in u.items():
            copy=i,(a&~(1<<j))|(e<<j)
            w[copy]=w.get(copy,0)^c
            if (i+1)%d==j and ((a>>j)&1)!=e:
                w[j,a]=w.get((j,a),0)^c
        u={k:v for k,v in w.items() if v}
    return u

def check(d):
    z=[0]*d
    j={(i,0):1<<i for i in range(d)}
    h={(i,(2<<i)-1):1<<d for i in range(d)}
    v={(i,s):1<<((i<<d)+s) for i in range(d) for s in range(1<<d)}
    w=sweep(d,sweep(d,v,z),z)
    incoming=v[d-1,(1<<d)-1]
    assert {k:c for k,c in w.items() if k[1]}=={k:incoming for k in h}
    assert sweep(d,j|h,z)=={**h,**{k:c^(1<<d) for k,c in j.items()}}
    for r in range(d):
        p=z.copy()
        p[r]=1
        x=sweep(d,sweep(d,sweep(d,j|h,p),z),z)
        assert x=={(i,0):(1<<i)^((1<<d) if i>r else 0) for i in range(d)}
    g=sweep(d,sweep(d,sweep(d,j,[1]*d),z),z)
    assert {k:c for k,c in g.items() if k[1]}=={k:1<<(d-1) for k in h}
    print("D",d,"rank reduction and all L_r identities on",len(v),"basis inputs")

if __name__=='__main__':
    if not __debug__:raise ValueError("Use assertions.")
    for d in range(2,11):check(d)
