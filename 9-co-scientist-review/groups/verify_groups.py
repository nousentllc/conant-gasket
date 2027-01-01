"""Exact 150-bit central lift, direct group products and bubble checks. Python 3.10+."""
if not __debug__:raise RuntimeError("Enable assertions")
def rows(M,a):
    acc=0
    while a:
        v=a&-a
        acc ^= M[v.bit_length()-1]
        a ^= v
    return acc

def basis(A):
    b={}
    for x in A:
        while x:
            p=x.bit_length()-1
            if p not in b:
                b[p]=x
                break
            x ^= b[p]
    return list(b.values())

p,r,x,y,z,w=(1<<i for i in range(6))
def half(e):
    T=r^x^(p*e)
    return [T,p,z^w^(y*e),x^(e*(r^x)),e*p,w^(e*(z^w))]

def bil(a,b):
    return sum(b<<(6*i) for i in range(6) if (a>>i)&1)
def qrow(a,b,d=0):return bil(a,b)<<(6+d*36)
def pref(v,d):return v<<(d*36)
def matrix(e):
    F=qrow(x,p)^qrow(p,r)^qrow(r,p)
    L=qrow(x,r)
    K=qrow(r^x,p)
    T=r^x^pref(F,1)^L
    U=z^w^pref(F,3)^pref(L,2)
    M=[T^(e*(p^K)),p,U^(e*(y^pref(K,2))),x^pref(K,1)^(e*T),e*p,w^pref(K,3)^(e*U)]
    a,b=half(0),half(1)
    loc=[qrow(i,j) for i in half(e) for j in half(e)]
    X=[qrow(i,j,1)^qrow(k,l,1)^(e*qrow(i,j)) for i,k in zip(a,b) for j,l in zip(a,b)]
    return M+loc+[pref(r,2) for r in loc]+X+[pref(r,2) for r in X]
def apply(M,v):return sum(((r&v).bit_count()%2)<<i for i,r in enumerate(M))
def word(Ms,u,s):
    for e in s:u=apply(Ms[int(e)],u)
    return u

B=[half(e) for e in (0,1)]
M=[matrix(e) for e in (0,1)]
def observe(ms):
    out=[1]
    while True:
        n=basis(out+[rows(m,r) for m in ms for r in out])
        if len(n)==len(out):return n
        out=n
O=observe(M)
def reachable(vs):
    while True:
        b=basis(vs+[apply(m,v) for v in vs for m in M])
        if len(b)==len(vs):return vs
        vs=b

def group_table(alpha,beta):
    def product(i,j):
        a=i&1;b=(i>>1)&1;c=j&1;d=(j>>1)&1
        return i^j^(((alpha*a*c)^(b*c)^(beta*b*d))<<2)
    return [bytes(product(x,y)for y in range(8))for x in range(8)]
def half_grid(a,b,c,t):
    out=[];edges=[]
    for row,other in zip(a,b):
        v=0;new=bytearray()
        for i,j in zip(row,other):
            v=t[v][j];new.append(v);v=t[v][i];new.append(v)
        out.append(new)
        q=bytearray(2*len(row));q[::2]=other;q[1::2]=row;edges.append(q)
    return list(map(bytes,zip(*out))),[bytes(row) for row in zip(*c) for _ in range(2)],list(map(bytes,zip(*edges)))
def candidates(alpha,beta):
    A=[bytes([1])];B=[bytes([2])];C=A;t=group_table(alpha,beta)
    jobs={}
    for k in range(24):
        if k>=16:
            if not k%2 and k<=20:
                n=k//2
                jobs[n]=[(x,y)for y,row in enumerate(A)for x,v in enumerate(row)if v==0]
            else:n=None
            for d,S in jobs.items():
                if d==n:continue
                h=1<<((k+1)//2-d);w=1<<(k//2-d)
                if k%2:
                    jobs[d]=[(x,y)for x,y in S if not any(any(A[r][y*w:y*w+w])for r in range(x*h,x*h+h))]
                else:jobs[d]=[(x,y)for x,y in S if not any(any(A[r][x*h:x*h+h])for r in range(y*w,y*w+w))]
        if k<23:A,B,C=half_grid(A,B,C,t)
    return jobs
def addr(x,y,n):
    return ''.join(a+b for a,b in zip(f'{x:0{n}b}',f'{y:0{n}b}'))
def project(Obs,Ms):
    """Express each observable after each digit in the basis Obs."""
    piv={}
    for i,r0 in enumerate(Obs):
        r,c=r0,1<<i
        while r:
            k=r.bit_length()-1
            if k not in piv:
                piv[k]=(r,c)
                break
            a,b=piv[k];r^=a;c^=b
    assert len(piv)==len(Obs)
    def solve(r0):
        r,c=r0,0
        while r:
            a,b=piv[r.bit_length()-1];r^=a;c^=b
        assert rows(Obs,c)==r0
        return c
    return [[solve(rows(m,r)) for r in Obs] for m in Ms]

def orbit(ms,initial):
    order=[initial];seen=set(order)
    for v in order:
        for m in ms:
            u=apply(m,v)
            if u not in seen:
                seen.add(u);order.append(u)
    assert 0 not in seen
    return len(order)

def check():
    assert [len(O),len(observe(B))]==[67,6]
    reset='00010011010111000000010011010111'
    for initial in (qrow(p,p),qrow(r,r)):
        vs=reachable([initial])
        assert len(vs)==66
        assert all(apply(O,word(M,v,reset))==0 for v in vs)
    print('Both diagonal carrier spaces reset on',reset,flush=True)
    N=project(O,M)
    cases=[
        ('Q8 h=i v=j',1,1,[1,10,1564],[1,10,89],[(211,143)],'110000010010'),
        ('D4 h=s v=r',0,1,[2,18,1628],[2,18,157],[(211,143),(70,216)],'01111011'),
        ('D4 h=r v=s',1,0,[3,34,1583],[3,34,241],[(213,135),(216,140),(216,141)],'11110110')]
    for label,alpha,beta,counts,permanent,coords,prefix in cases:
        init=qrow(p,p)*alpha^qrow(r,p)^qrow(r,r)*beta
        assert len(orbit_basis:=reachable([init]))==107
        assert len(basis(apply(orbit_basis,u) for u in O))==52
        trapped=word(N,apply(O,init),prefix)
        assert trapped==apply(O,word(M,init,prefix))
        assert orbit(N,trapped)==256
        print(label,'closed nonzero orbit of size 256 at',prefix,flush=True)
        jobs=candidates(alpha,beta)
        assert jobs[8]==coords
        for d,S in jobs.items():
            words=[addr(i,j,d) for i,j in S]
            ok=[s for s in words if word(B,p,s)==word(B,r,s)==apply(O,word(M,init,s))==0]
            assert (len(S),len(ok))==(counts[d-8],permanent[d-8])
            print('Depth',d,'finite',len(S),'permanent',len(ok),S if d==8 else '',flush=True)

if __name__=='__main__':check()

