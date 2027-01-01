"""Parity moment model. Python >=3.9, no third-party libraries."""
from itertools import product
D=3
digits=list(product((0,1),repeat=D))
def move(x,word,sign):
    out=[]
    for j,e in enumerate(word):
        out.append(x[j]&1)
        lo=sum(1<<i for i in range(8) if not i&(1<<j))
        a=x[j]&lo
        b=(x[j]>>(1<<j))&lo
        x=[(v&lo)|((v&lo)<<(1<<j) if e else 0) for v in x]
        x[(j+sign)%3]^=(a^b if e else b|(b<<(1<<j)))
    return tuple(x),tuple(out)

def graph(sign):
    xs=[(1,1,1)]; ix={xs[0]:0}; E=[]; O=[]
    for x in xs:
        edge=[]; out=[]
        for d in digits:
            y,o=move(x,d,sign)
            if y not in ix: ix[y]=len(xs);xs.append(y)
            edge.append(ix[y]);out.append(o)
        E.append(edge); O.append(out)
    return xs,E,O

def refine(E,O,swap):
    labels=[0]*len(E); sizes=[]
    while True:
        lookup={}; new=[]
        for edge,out in zip(E,O):
            cur=[labels[y] for y in edge]
            for j in [2,1,0]:
                k=2**(3-j)
                nodes=[]
                for i in range(0,8,k):
                    assert len({o[j] for o in out[i:i+k]})==1
                    a,b=cur[2*i//k:2*i//k+2]
                    nodes.append((out[i][j],min(a,b),max(a,b)) if swap else (out[i][j],a,b))
                cur=nodes
            new.append(lookup.setdefault(cur[0],len(lookup)))
        sizes.append(len(lookup))
        if new==labels:return labels,sizes
        labels=new

def step(E,v):
    u=[0]*len(v)
    for k,row in zip(v,E):
        for j in row:u[j]+=k
    return u
def model(sign):
    xs,E,O=graph(sign)
    lab,p=refine(E,O,False); sym,s=refine(E,O,True)
    reps=[lab.index(i) for i in range(p[-1])]
    edges=[[lab[y] for y in E[i]] for i in reps]
    assert all([lab[y] for y in r]==edges[lab[i]] and O[i]==O[reps[lab[i]]] and sym[i]==sym[reps[lab[i]]] for i,r in enumerate(E))
    zero=[i for i,x in enumerate(reps) if all(not any(o) for o in O[x]) and set(edges[i])=={i}]
    print(sign,len(E),p,s,zero)
    return edges,[sym[x] for x in reps],zero
