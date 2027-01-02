"""Writes FragTables.lean: the states of the blank page modulo 2, merged into classes with the same future, and the solutions of four linear systems.
The solutions are found in floating point and rounded; the check here is exact, and Lean checks everything again.  Needs numpy and scipy."""
from sums import *
from fractions import Fraction as Q
B=[(k,a,c) for k in 'PR' for a in range(3) for c in range(3)]; E=[(e,f) for e in (0,1) for f in (0,1)]
MM={d:[[i for i,k in enumerate(B) if child(*b,*d).get(k,0)%2] for b in B] for d in E}
ap=lambda d,s:tuple(sum(s[i] for i in r)%2 for r in MM[d])
root=tuple(1 if b in (('P',0,0),('R',0,0)) else 0 for b in B); S=[root]; tr={}; seen={root}
for s in S:
    tr[s]=[ap(d,s) for d in E]
    for t in tr[s]:
        if t not in seen: seen.add(t); S.append(t)
white=lambda s:not any(s[i] for i in (0,1,3,4,9,10)); key=lambda s:(s[8]+s[5]+s[7])%2
c={s:(key(s) if white(s) else 2) for s in S}
while True:
    sig=lambda s:(c[s],) if c[s]<2 else (c[s],)+tuple(c[t] for t in tr[s])
    nm={}; new={}
    for s in S:
        new[s]=c[s] if c[s]<2 else nm.setdefault(sig(s),2+len(nm))
    if len(set(new.values()))==len(set(c.values())): break
    c=new
N=len(set(c.values())); C={(c[s],i):c[tr[s][i]] for s in S for i in range(4)}; r=c[root]
def system(pairs,nxt,src,bc):
    pos={p:i for i,p in enumerate(pairs)}; A=np.eye(len(pairs)); b=np.zeros(len(pairs))
    for p,i in pos.items():
        if bc(p) is not None: b[i]=bc(p); continue
        for t in nxt(p): A[i,pos[t]]-=.25
        b[i]=float(src(p))
    return dict(zip(pairs,[Q(float(x)).limit_denominator(5000) for x in np.linalg.solve(A,b)]))
one=list(range(N)); two=[(a,b) for a in one for b in one]; stop=lambda p:int((p[0]==0)!=(p[1]==0)) if p[0]<2 and p[1]<2 else None
u=system(one,lambda a:[C[a,i] for i in range(4)],lambda a:0,lambda a:{0:1,1:0}.get(a))
o=system(two,lambda p:[(C[p[0],i],C[p[1],3-i]) for i in range(4)],lambda p:0,stop)
g=system(two,lambda p:[(C[p[0],i],C[p[1],i]) for i in range(4)],lambda p:0,lambda p:0 if p[0]==p[1] else stop(p))
f=lambda a:sum(g[C[a,i],C[a,i^2]]+g[C[a,i],C[a,i^1]] for i in range(4))/4
I=system(one,lambda a:[C[a,i] for i in range(4)],f,lambda a:0 if a<2 else None)
assert all(4*u[a]==sum(u[C[a,i]] for i in range(4)) and (a<2 or I[a]==sum(I[C[a,i]] for i in range(4))/4+f(a)) for a in one)
assert all(4*o[a,b]==sum(o[C[a,i],C[b,3-i]] for i in range(4)) and 4*g[a,b]==sum(g[C[a,i],C[b,i]] for i in range(4)) for a,b in two)
rk={0:0,1:0}; dr={0:0,1:0}
while len(rk)<N:
    for a,v in [(a,min((rk[C[a,i]],i) for i in range(4) if C[a,i] in rk)) for a in one if a not in rk and any(C[a,i] in rk for i in range(4))]: rk[a]=v[0]+1; dr[a]=v[1]
def tree(l):
    if not l: return '.e'
    i=len(l)//2; return f"(.n {tree(l[:i])} {l[i]} {tree(l[i+1:])})"
def pack(l,w):
    assert all(x==int(x) for x in l); l=[int(x) for x in l]; assert all(0<=x<2**w for x in l); return hex(sum(x<<(w*i) for i,x in enumerate(l)))
if __name__=='__main__':
    print('states',len(S),'classes',N,'root',r,u[r],o[r,r],I[r],'longest wait',max(rk.values()))
    w=["import FateTree","/-! # Tables for Proposition 8.22","","Written by `tables.py`.  `FragStates.lean` checks them. -/","namespace Frag","open Fate",
       f"/-- The number of classes. -/\nabbrev N : ℕ := {N}",f"def rootN : ℕ := {r}"]
    for i,(e,ff) in enumerate(E): w.append(f"def tab{e}{ff} : ℕ := {pack([C[a,i] for a in one],8)}")
    w.append(f"/-- The chance of an even white block, times 40. -/\ndef tabU : ℕ := {pack([40*u[a] for a in one],8)}")
    w.append(f"/-- All digits opposite: the chance of different outcomes, times 120. -/\ndef tabO : ℕ := {pack([120*o[p] for p in two],8)}")
    w.append(f"/-- All digits equal: the same, times 120. -/\ndef tabG : ℕ := {pack([120*g[p] for p in two],8)}")
    w.append(f"/-- The expected number of digits that matter, times 240. -/\ndef tabI : ℕ := {pack([240*I[a] for a in one],16)}")
    w.append(f"/-- Levels to a settled class along the best digits, and these digits. -/\ndef tabR : ℕ := {pack([rk[a] for a in one],8)}\ndef tabD : ℕ := {pack([dr[a] for a in one],8)}")
    L=sorted(sum(x<<i for i,x in enumerate(s))*128+c[s] for s in S); ids=[]; sep=[]; i=0
    while i<len(L):
        w.append(f"def TC_{len(ids)} : T := {tree(L[i:i+90])}"); ids.append(f"TC_{len(ids)}"); i+=90
        if i<len(L): sep.append(L[i]); i+=1
    if len(sep)==len(ids): ids.append('.e')
    def top(a,b):
        if b-a==1: return ids[a]
        m=(a+b)//2; return f"(.n {top(a,m)} {sep[m-1]} {top(m,b)})"
    w.append(f"/-- The states with their classes: `128 s + c`. -/\ndef TC : T := {top(0,len(ids))}"); w.append("end Frag")
    open('FragTables.lean','w').write('\n'.join(w)+'\n')
