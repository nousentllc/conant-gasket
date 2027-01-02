"""Halving: the sums S = X^a Y^c P and X^a Y^c R at a part of a cell as integer combinations of the sums at the cell (Lemma 2.2),
and a search for small integer combinations.  Used by rules.py and tables.py.  Needs numpy and scipy."""
from math import comb
from functools import lru_cache
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
# one direction: for a column function F with child function G(2k+f)=binom(f,s)F(k): (Y^j G)(2q+f0)=sum_i c_i (Y^i F)(q); get c_i by polynomial identity in the row index
def coeffs(j,s,f0):
    # strict running sums: test on F = delta functions -> solve through basis F with Y^i F(q)=binom(q-k-1,i-1)
    # (Y^jG)(n)=sum_{m<n} binom(n-1-m,j-1) G(m), j>=1
    if j==0: return {0:comb(f0,s)} if comb(f0,s) else {}
    # contribution of F(k), k<q, t=q-1-k>=0: sum_{f} binom(f,s) binom(2(t+1)+f0-1-f, j-1); F(q): sum_{f<f0} binom(f,s) binom(f0-1-f,j-1)
    g=lambda t:sum(comb(f,s)*comb(2*(t+1)+f0-1-f,j-1) for f in range(2))
    c={}; c0=sum(comb(f,s)*comb(f0-1-f,j-1) for f in range(f0)); 
    if c0: c[0]=c0
    vals=[g(t) for t in range(j+2)]          # = sum_i c_i binom(t,i-1)
    for i in range(1,j+2):
        d=sum((-1)**(i-1-u)*comb(i-1,u)*vals[u] for u in range(i))
        if d: c[i]=d
    return c
def add(d,k,v):
    if v: d[k]=d.get(k,0)+v
@lru_cache(None)
def child(kind,a,c,e,f):
    """(X^aY^c kind')(2p+e,2q+f) as combination of (kind,a,c) at (p,q).  R'(2p+e,2q+f)=T_e=R+XP+eP ; P'=P+Y T_e + f T_e"""
    out={}
    # T_e(p,q) as functions of e: R + XP + e P   ->  sum over s: binom(e,0)(R+XP)+binom(e,1)P
    def X_part(terms,cols):   # terms: list of (kind,a0,c0,s,coef) meaning binom(e',s)*(X^a0Y^c0 kind)
        pass
    def app(kind0,a0,c0,sx,sy,w):
        for i,u in coeffs(a,sx,e).items():
            for l,v in coeffs(c,sy,f).items(): add(out,(kind0,a0+i,c0+l),w*u*v)
    if kind=='R':
        app('R',0,0,0,0,1); app('P',1,0,0,0,1); app('P',0,0,1,0,1)
    else:
        app('P',0,0,0,0,1)
        for (k0,a0,c0,sx) in (('R',0,0,0),('P',1,0,0),('P',0,0,1)):
            app(k0,a0,c0+1,sx,0,1); app(k0,a0,c0,sx,1,1)
    return {k:v for k,v in out.items() if v}
def pull(vec,w):       # vec: functional at the descendant reached by word w (root to leaf) -> functional at the root
    for e,f in reversed(w):
        o={}
        for (k,a,c),v in vec.items():
            for kk,u in child(k,a,c,e,f).items(): add(o,kk,u*v)
        vec={k:v for k,v in o.items() if v}
    return vec
def P(a,c): return ('P',a,c)
def Rr(a,c): return ('R',a,c)
def solve(target,hyps):  # integer combo with least sum|x|
    keys=sorted(set(k for h in hyps for k in h)|set(target)); ix={k:i for i,k in enumerate(keys)}
    A=np.zeros((len(keys),len(hyps)))
    for j,h in enumerate(hyps):
        for k,v in h.items(): A[ix[k],j]=v
    t=np.zeros(len(keys)); 
    for k,v in target.items(): t[ix[k]]=v
    m=len(hyps); c=np.ones(2*m)
    r=milp(c,constraints=LinearConstraint(np.hstack([A,-A]),t,t),integrality=np.ones(2*m),bounds=Bounds(0,64),options={'time_limit':10})
    if r.x is None: return None
    x=np.round(r.x).astype(int); return x[:m]-x[m:]
T=[('p01',{P(0,1):1}),('r01',{Rr(0,1):1,P(1,1):1}),('p02',{P(0,2):2}),('r02',{Rr(0,2):2,P(1,2):2}),
   ('p20',{Rr(0,0):-1,Rr(1,0):2,P(2,0):2}),('p21',{Rr(0,0):-2,Rr(0,1):-1,Rr(1,1):2,P(2,1):2}),
   ('p22',{Rr(0,0):2,Rr(0,1):-4,Rr(0,2):-2,Rr(1,2):4,P(2,2):4})]
