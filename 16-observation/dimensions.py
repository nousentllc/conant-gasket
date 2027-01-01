from ranks import *
from u1 import group
def machine(D,sign):
    m=1<<D
    seed=tuple(int(i%m==0) for i in range(m*D))
    xs=[seed];index={seed:0};raw=[]
    for v in xs:
        row=[]
        for d in range(m):
            x=v;o=0
            for j in range(D):
                b=1<<j;e=int(bool(b&d))
                o=o*2+x[m*j];z=[0]*(m*D)
                for i,y in enumerate(x):
                    if i&b:continue
                    z[i]=y;z[i+b]=y*e
                for a in range(m):
                    if a&b:continue
                    k=m*j+a;t=m*((j+sign)%D)+a
                    z[t]^=x[k+b]^(e*x[k]);z[t+b]^=(1-e)*x[k+b]
                x=tuple(z)
            if x not in index:index[x]=len(xs);xs.append(x)
            row.append((o,index[x]))
        raw.append(row)
    def canon(v):
        while len(v)>1:
            n=len(v)//2
            v=[tuple(sorted(k)) for k in zip(v[:n],v[n:])]
        return v[0]
    q=[0]*len(xs)
    while True:
        rows=[tuple((o,q[y]) for o,y in row) for row in raw]
        p=group(rows)
        if p==q:break
        q=p
    E=list(dict.fromkeys(rows))
    u=[0]*len(E)
    while True:
        p=group(canon([(o,u[y]) for o,y in row]) for row in E)
        if p==u:break
        u=p
    A=[[(o,u[y]) for o,y in E[u.index(i)]] for i in range(size(u))]
    print("D,sign,raw,ordered,unordered",D,sign,len(xs),len(E),len(A))
    return E,A
def lift(A,B,m):
    for v in B:
        w=[[0]*len(A) for _ in range(m)]
        for i,row in enumerate(A):
            for o,y in row:w[o][i]+=v[y]
        yield from w
def assess(D,s):
    E,A=machine(D,s)
    if D==3:assert E==model(s)[0]
    n=len(A);B=one(A);h=0
    while True:
        P=basis((prod(a,b) for a,b in pairs(B,2)),n)
        print(h,"distinct, single, pair",same(B),len(B),len(P))
        V=basis(lift(A,B,2**D),n)
        if len(B)==len(V):break
        h+=1;B=V
    if D!=3:
        for a,b in [(1,1),(1,2)]:
            V=[(1,)]*len(E)
            for h in (1,2,3):
                W=[]
                for row in E:
                    z=Counter()
                    for d,(o,y) in enumerate(row):
                        for k,f in enumerate(V[y]):
                            z[k*2**D+o]+=f*b**d.bit_count()*a**(D-d.bit_count())
                    W.append(tuple(z[j] for j in range((2**D)**h)))
                V=W
                print('weights',a,b,'sweeps',h,'laws',size(group(V)))
                if size(group(V))==(n if b==1 else len(E)):break
if __name__=='__main__':
    for D,s in ((2,1),(3,1),(3,-1),(4,-1)):assess(D,s)
