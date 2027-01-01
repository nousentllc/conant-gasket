"""Compute the one-signal test from the triangular coefficient recurrence.
Usage: python3 certificate.py > Residue.lean. Only the Python standard library.
The sparse matrix entries are inputs to Lean, not a Lean derivation from T.
"""
from fractions import Fraction as Q
from math import comb
from itertools import product
from pathlib import Path
import sys

def compute(N):
    I=range(N)
    cells=list(product(I,I))
    d=lambda i:i*(i-1)//2
    a=[Q(0)]*N
    t=a.copy()
    a[1]=1
    t[1]=Q(1,2)
    for n in range(2,N):
        t[n]=-sum(t[i]*t[n-i] for i in range(1,n))/2
        a[n]=-sum(a[i]*t[n-i] for i in range(1,n))
    H=[[int(k==0) for k in I]]
    for n in I[1:]:
        H.append([sum(t[i]*H[-1][k-i] for i in range(1,k+1)) for k in I])
    C=[[Q(0)]*N for _ in I]
    for y in I:
        for x in I:
            if y==0:
                C[x][0]=a[x]
                continue
            for j in range(1,y+1):
                z=y-j
                C[x][y]-=a[j]*sum(a[i]*C[x-i][z] for i in range(1,x+1))
                for p in range(2,x+1):
                    for s in range(1,z+1):
                        k,m=x-p,z-s
                        sub=sum(C[u][v]*H[u][k]*H[v][m] for u in range(k+1) for v in range(m+1))
                        C[x][y]-=a[j]*C[p][s]*sub
    def red(z):
        z=Q(z)
        assert z.denominator%2
        return z.numerator*pow(z.denominator,-1,8)%8
    tau={(i,j):red(C[i][j]*2**(d(i)+d(j))) for i,j in cells}
    def poly(e,i,k):
        return sum(comb(e,r)*comb(i,k-i-r)*2**(2*i+r-k)
                   for r in range(e+1) if 0<=k-i-r<=i)
    def J(e,k,i):
        return red((poly(1+e,i-1,k) if i else int(k==0)*e)*Q(2)**(d(k)-d(i)))
    def U(e,k,i):
        return red(poly(e,i,k)*Q(2)**(d(k)-d(i)))
    def row(e,f,k,l):
        out=[]
        for i,j in cells:
            v=J(e,k,i)*J(f,l,j)+U(e,k,i)*U(f,l,j)
            for (p,q),c in tau.items():
                if c and p<=k and q<=l:
                    v+=c*2**(p*(k-p)+q*(l-q))*J(e,k-p,i)*U(f,l-q,j)
            out.append(v%8)
        return out
    ops={2*e+f:[row(e,f,k,l) for k,l in cells] for e,f in product(range(2),repeat=2)}
    return ops,tau
def mv(M,v):return [sum(a*b for a,b in zip(row,v))%8 for row in M]
def trajectory(N,ops):
    steps=[-1]*3+[1,1,3,1,3]
    seq=[[int(i==N+1) for i in range(N*N)]]
    for d in steps:
        v=seq[-1]
        if d<0:
            a,b,c,f=[mv(ops[i],v) for i in range(4)]
            w=[(r-s-t+u)%8 for r,s,t,u in zip(a,b,c,f)]
        else:w=mv(ops[d],v)
        seq.append(w)
    assert all(y%4==0 for y in w) and w[2*N+2]==4
    assert all(y==0 for i,y in enumerate(w) if i//N>=2 and i%N>=2 and i!=2*N+2)
    return seq
def generate():
    op,tau=compute(6)
    seq=trajectory(6,op)
    op2,tau2=compute(9)
    larger=trajectory(9,op2)
    for x,y in zip(seq,larger):
        assert y==[x[i*6+j] if max(i,j)<6 else 0 for i,j in product(range(9),repeat=2)]
    print('''import Std
namespace Residue
set_option maxHeartbeats 8000000
abbrev V := Fin 36 → Nat
-- Coordinate i,j is stored at 6*i+j. Rows are sparse, reduced modulo eight.''')
    for k,M in op.items():
        print(f'def t{k} (x : V) (i : Fin 36) : Nat :=\n  match i.val with')
        for i,row in enumerate(M):
            term=' + '.join(f'{a}*x {j}' for j,a in enumerate(row) if a) or '0'
            print(f'  | {i if i<35 else "_"} => ({term}) % 8')
    print('def diff (x : V) (i : Fin 36) := (t3 x i + 7*t2 x i + 7*t1 x i + t0 x i) % 8')
    for i,x in enumerate(seq):
        print(f'def v{i} (j : Fin 36) : Nat :=\n  match j.val with')
        for j,c in enumerate(x):
            if c:print(f'  | {j} => {c}')
        print('  | _ => 0')
    for i,f in enumerate(['diff']*3+['t1','t1','t3','t1','t3']):
        print(f'theorem step{i} : ∀ j, {f} v{i} j = v{i+1} j := by decide +kernel')
    print('''theorem signal : (∀ j, v8 j % 4 = 0) ∧ v8 14 = 4 ∧
    (∀ j : Fin 36, 2 ≤ j.val/6 → 2 ≤ j.val%6 → j.val ≠ 14 → v8 j = 0) := by decide +kernel
end Residue''')
if __name__=='__main__':
    assert __debug__
    generate()
