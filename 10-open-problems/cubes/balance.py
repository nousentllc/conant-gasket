"""Construct exact invariant weights for cyclic binary sheets by sparse elimination."""
from math import gcd,lcm
from fractions import Fraction
from collections import Counter
from verify_cubes import matrix,names,combine,frame,reach

def binary(D):
    # Pull the last step back. Relabel axes and fields cyclically so the
    # next step to pull back is again the last. D steps undo this relabelling.
    g=names(D)
    k={x:i for i,x in enumerate(g)}
    rot=[1<<k[(f+1)%D,a[-1:]+a[:-1]] for f,a in g]
    H=[[combine(x,rot) for x in matrix(D,D-1,e)] for e in (0,1)]
    rows=[1<<(len(g)-1)]; ids={rows[0]:0}; T=[]
    for x in rows:
        a=[]
        for m in H:
            y=combine(x,m)
            if y not in ids:
                ids[y]=len(rows);rows.append(y)
            a.append(ids[y])
        T.append(a)
    return T,[(x&frame(D)).bit_count()%2==0 for x in rows]

def stationary(T):
    # Homogeneous balance equations, eliminating the variable of smallest
    # fill cost, using positive pivots of the directed Laplacian.
    A={i:Counter({i:2}) for i in range(len(T))}
    B={i:{i} for i in A}
    for i,r in enumerate(T):
        for j in r:A[j][i]-=1;B[i].add(j)
    stack=[]
    while len(A)>1:
        p=min(A,key=lambda i:(len(A[i])-1)*(len(B[i])-1))
        U=A.pop(p); J=B.pop(p)
        a=U.pop(p); assert a>0
        stack.append((p,a,U))
        for q in U:B[q].remove(p)
        for i in J-{p}:
            v=A[i]; b=-v.pop(p)
            if a!=1:
                for j in v:v[j]*=a
            for j,c in U.items():
                v[j]+=b*c
                B[j].add(i)
            g=gcd(*v.values())
            if g>1:
                for j in v:v[j]//=g
    k=next(iter(A))
    assert A[k]=={k:0}
    sol={k:Fraction(1)}
    for p,a,U in reversed(stack):
        sol[p]=-sum((c*sol[t] for t,c in U.items()),Fraction())/a
    den=lcm(*(u.denominator for u in sol.values()))
    w=[int(sol[i]*den) for i in range(len(T))]
    return w


def crosscheck(D,T,y,w,mu):
    # Rebuild a second graph directly from integer summation. A full
    # backwards sweep reads digits D through 1. Check the conjugacy on
    # every edge and restrict the stationary weights to the aligned graph.
    from interval import backward
    A,blank=backward(D)
    mapping={0:0}
    for i,path in enumerate(A):
        targets=[mapping[i]]
        for _ in range(D):
            targets=[v for u in targets for v in T[u]]
        for j,v in zip(path,targets,strict=True):
            assert mapping.setdefault(j,v)==v
        assert blank[i]==y[mapping[i]]
    assert len(set(mapping.values()))==len(mapping)==len(A)
    z=[w[mapping[j]] for j in range(len(A))]
    assert sum(z)==sum(w)
    incoming=[[] for j in A]
    for i,row in enumerate(A):
        for j in row:incoming[j].append(i)
    assert [sum(z[j] for j in col) for col in incoming]==[x<<D for x in z]
    support={j for j,x in enumerate(z) if x}
    s=min(support)
    assert reach(s,A)==support and len(reach(s,incoming))==len(A)
    assert Fraction(sum(x*b for x,b in zip(z,blank)),sum(z))==mu
    print("aligned rows",len(A),"recurrent",len(support),"all edges and stationary equations verified")

def exact(D):
    T,y=binary(D)
    print("D",D,"rows",len(T),flush=True)
    w=stationary(T)
    S={i for i,t in enumerate(w) if t}
    j=min(S)
    M=[0]*len(w)
    R=[[]for i in T]
    for i,edges in enumerate(T):
        for k in edges:M[k]+=w[i];R[k].append(i)
    assert min(w)>=0 and M==[2*x for x in w]
    assert reach(j,T)==S and len(reach(j,R))==len(T)
    mu=Fraction(sum(a*b for a,b in zip(w,y)),sum(w))
    crosscheck(D,T,y,w,mu)
    print('recurrent',len(S),'total',sum(w),'mu',mu,'approx',float(mu),flush=True)

if __name__=='__main__':
    if not __debug__:raise ValueError('Enable assertions')
    for d in (2,3,4):exact(d)
