"""U1. Python 3.10+, standard library. Do not disable assertions.
Rebuild the framed 3-axis mod-two model using strict-prefix moments.
Field j denotes the signal entering cut j. Mask a indexes the product
of strict prefix sums along the subset of axes a. Base field mask=0.
For a copy, the new prefix is e*f (pairs cancel). For the injected
field it is (1-e)*Xf, since a completed pair sums to f modulo 2.
"""
from collections import Counter
from math import log2
from itertools import product
if not __debug__: raise ValueError("Enable assertions")
def step(x,d,sign):
    o=0
    for j in range(3):
        b=1<<j
        o=2*o+x[8*j]
        e=int(bool(d&b))
        z=[0]*24
        for k in range(24):
            if k&b: continue
            z[k]=x[k]
            z[k+b]=e*x[k]
        for a in range(8):
            if a&b: continue
            h=8*((j+sign)%3)+a
            i=8*j+a
            z[h]^=x[i+b]^(e*x[i])
            z[h+b]^=(1-e)*x[i+b]
        x=tuple(z)
    return x,o
def group(keys):
    m={}
    return [m.setdefault(k,len(m)) for k in keys]
def size(q): return len(set(q))
def fork(v):
    for _ in range(3):
        n=len(v)//2
        v=[tuple(sorted((v[i],v[i+n]))) for i in range(n)]
    return v[0]
def model(sign):
    seed=tuple(int(i%8==0) for i in range(24))
    xs=[seed]; index={seed:0}; raw=[]
    for x in xs:
        row=[]
        for d in range(8):
            y,o=step(x,d,sign)
            if y not in index:
                index[y]=len(xs);xs.append(y)
            row.append((o,index[y]))
        raw.append(row)
    q=[0]*len(xs)
    while True:
        rows=[tuple((o,q[y]) for o,y in row) for row in raw]
        p=group(rows)
        if p==q: break
        q=p
    E=list(dict.fromkeys(rows))
    assert all(E[i]==row for i,row in zip(q,rows))
    n=len(E)
    print("sign, raw, ordered",sign,len(raw),n)
    u=[0]*n
    while True:
        v=group(fork([(o,u[y]) for o,y in row]) for row in E)
        if v==u:break
        u=v
    # One fixed XOR mask repeated at every sweep. Refine all 8n
    # translated trees jointly to compare even unreachable reflections.
    a=[0]*(8*n)
    while True:
        w=group(tuple((o,a[8*y+m]) for o,y in (row[d^m] for d in range(8))) for row in E for m in range(8))
        if a==w:break
        a=w
    r=group(min(a[i:i+8]) for i in range(0,len(a),8))
    assert len(set(zip(r,u)))==size(r)
    dead={i for i,row in enumerate(E) if all(o==0 and y==i for o,y in row)}
    print("reflection, unordered, silent",size(r),size(u),len(dead))
    return E,r,u,dead

def lump(c,q):
    w=Counter()
    for i,v in c.items():w[q[i]]+=v
    return w
def H(c):
    t=sum(c.values())
    return sum(-v/t*log2(v/t) for v in c.values() if v)
def mi(c,q):
    joint=Counter()
    for (x,y),v in c.items():joint[q[x],q[y]]+=v
    return H(lump(joint,{k:k[0] for k in joint}))+H(lump(joint,{k:k[1] for k in joint}))-H(joint)
def run(sign):
    E,r,u,dead=model(sign)
    S=list(range(len(E)))
    assert (len(E),size(r),size(u),len(dead))==((367,54,45,1) if sign==1 else (20,5,5,0))
    c=Counter({0:1})
    print("t, active share, H, Hactive, HU, HR-U, HS-R, MI_S, MI_U, log2(active count)")
    peaks=[]
    for t in range(301):
        assert sum(c.values())==8**t
        active=Counter({i:v for i,v in c.items() if i not in dead})
        peaks.append((H(c),H(active),H(lump(c,u)),H(lump(active,u))))
        if t in (1,3,6,15,50,100,200,300):
            a=Counter({i:v for i,v in c.items() if i not in dead})
            z=sum(a.values());p=z/8**t
            h=H(a);hr=H(lump(a,r));hu=H(lump(a,u))
            assert abs(H(c)-H({0:z,1:8**t-z})-p*h)<1e-10
            pair=Counter()
            for x,v in a.items():
                for o,y in E[x]:
                    if y not in dead:pair[x,y]+=v
            print(t,*[round(v,9) for v in (p,H(c),h,hu,hr-hu,h-hr,mi(pair,S),mi(pair,u),log2(z))])
        nxt=Counter()
        for x,v in c.items():
            for o,y in E[x]:nxt[y]+=v
        c=nxt
    if sign==1:
        for label,series in zip(("ordered","ordered active","unordered","unordered active"),zip(*peaks)):
            print("peak 0..300",label,series.index(max(series)),max(series))
    return E,r,u
if __name__=='__main__':
    for sign in [1,-1]:run(sign)

def trace(E,u,bias):
    # Exact finite word counts, each divided by a common denominator.
    # For fair sampling, U bounds the number of laws at every horizon
    # because swapping subtrees bijects the equally likely paths.
    cols=[[1]*len(E)]
    target=size(u) if bias==1 else len(E)
    for depth in range(1,4):
        cols=[[sum(bias**d.bit_count()*col[y] for d,(a,y) in enumerate(row) if a==o) for row in E] for col in cols for o in range(8)]
        q=group(zip(*cols))
        print("one weight",bias,"depth",depth,"classes",size(q))
        if bias==1:assert len(set(zip(q,u)))==size(u)
        if size(q)==target:return
    raise AssertionError("failed trace separation")
if __name__=='__main__':
    for sign in (1,-1):
        E,r,u,_=model(sign)
        for b in (1,2):trace(E,u,b)

from functools import lru_cache
from itertools import combinations
@lru_cache(None)
def factor(v):
    # Strip 0 and 1 roots in odds x=p/(1-p).
    a=list(v)
    while a and a[-1]==0:a.pop()
    if not a:return ()
    while a[0]==0:a.pop(0)
    order=0
    while sum(a)==0:
        order+=1
        for j in range(1,len(a)):a[j]+=a[j-1]
        a.pop()
    if max(a)<=0 or min(a)>=0:return order
    return None
def bias_check(E):
    sig=[]
    for row in E:
        w=[[0]*7 for _ in range(64)]
        for d,(o,y) in enumerate(row):
            for e,(b,z) in enumerate(E[y]):
                w[8*o+b][d.bit_count()+e.bit_count()]+=1
        sig.append(w)
    count=0; hist=Counter()
    for left,right in combinations(range(len(sig)),2):
        a,b=sig[left],sig[right]

        for x,y in zip(a,b):
            if x==y:continue
            c=factor(tuple(i-j for i,j in zip(x,y)))
            if c is not None:break

        else:
            raise AssertionError("no sign certificate")
        count+=1
        from math import comb
        for k in range(7):
            if any(sum((x[i]-y[i])*comb(i,k) for i in range(k,7)) for x,y in zip(a,b)):
                if k>=3: print("high order",left,right,k)
                hist[k]+=1
                break
    print("certified biased pairs",count,"orders at fair odds",sorted(hist.items()))
if __name__=='__main__':
    for sign in (1,-1):bias_check(model(sign)[0])

def grid(sign,E):
    # independent literal update along each coordinate line
    grid={(0,0,0):([1]*3,0)}
    for t in range(1,6):
        for j in range(3):
            new={}
            for a in product(range(2**t),repeat=j):
                for b in product(range(2**(t-1)),repeat=2-j):
                    prefix=0
                    for i in range(2**(t-1)):
                        f,s=grid[a+(i,)+b]
                        if j==0:state=s;digit=out=0
                        else:state,digit,out=s
                        for e in range(2):
                            g=f.copy()
                            g[(j+sign)%3]^=prefix^(e*f[j])
                            d=digit+(e<<j);o=2*out+f[j]
                            v=(state,d,o)
                            if j==2:
                                pred,v=E[state][d]
                                assert pred==o
                            new[a+(2*i+e,)+b]=(g,v)
                        prefix^=f[j]
            grid=new
        print('grid',sign,t,len(grid),'matched')
if __name__=='__main__':
    for sign in (1,-1):grid(sign,model(sign)[0])

