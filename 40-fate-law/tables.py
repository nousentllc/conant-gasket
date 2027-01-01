"""Writes FateTables.lean and FateMoves.lean: the vectors of sums that occur on the blank page, and the rules by which they move."""
from sums import *
import math
# functional vectors over St; G = list of dicts; find matrix expressing pullback in terms of G modulo m
def reduce_mod(d,m): return {k:v%m for k,v in d.items() if v%m}
def express(d,G,m):
    """d = sum x_i G_i (mod m), brute: triangular by unique pivot atoms"""
    d=reduce_mod(d,m); x=[0]*len(G)
    # greedy using pivot (atom, coefficient) lists
    rows=[reduce_mod(g,m) for g in G]
    sol=solve(d,rows+[{k:m} for k in set(k for r in rows+[d] for k in r)])
    assert sol is not None,(d)
    return [int(c)%m for c in sol[:len(G)]]
TAL=[P(0,0),P(0,1),P(1,0),P(1,1),Rr(0,0),Rr(0,1)]
G4=[{k:1} for k in TAL]+[{Rr(0,2):1},{Rr(1,1):1,Rr(1,2):1},{P(0,2):2},{P(1,2):2},{Rr(1,0):2,P(2,0):2},{Rr(1,1):2,P(2,1):2}]
G2=[{k:1} for k in TAL]+[{Rr(0,2):1},{Rr(1,1):1,Rr(1,2):1}]
def mats(G,m): return {(e,f):[express(pull(g,[(e,f)]),G,m) for g in G] for e in range(2) for f in range(2)}
def root(G,m): return tuple((g.get(P(0,0),0)+g.get(Rr(0,0),0))%m for g in G)
def reach(G,m,M=None):
    M=M or mats(G,m); r=root(G,m); seen={r}; todo=[r]
    while todo:
        s=todo.pop()
        for d in M:
            t=tuple(sum(a*b for a,b in zip(row,s))%m for row in M[d])
            if t not in seen: seen.add(t); todo.append(t)
    return seen,M
nm=lambda k,e,f:f"k{e}{f}{k[0].lower()}{k[1]}{k[2]}"
def atom(k): return f"v.{k[0].lower()} {k[1]} {k[2]}"
def lin(d):
    s=''
    for k in sorted(d):
        c=d[k]
        if c: s+=(' + ' if s else '')+(atom(k) if c==1 else f"{c} * {atom(k)}")
    return s or '0'
G18=[{(K,a,c):1} for K in 'PR' for a in range(3) for c in range(3)]
GL=[{k:1} for k in TAL]+[{P(0,2):1},{P(1,2):1},{Rr(0,2):1}]
GU=[{k:1} for k in TAL]+[{P(2,0):1},{P(2,1):1},{Rr(1,0):1},{Rr(1,1):1}]
GT=[{k:1} for k in TAL]
def enc(s,m): return sum(x*m**i for i,x in enumerate(s))
def tree(l):
    if not l: return '.e'
    i=len(l)//2
    a,b=tree(l[:i]),tree(l[i+1:])
    return f"(.n {a} {l[i]} {b})"
def treedefs(name,l,w):
    l=sorted(l)
    if len(l)<=128: w(f"def {name} : T := {tree(l)}"); return
    # split into chunks
    import math
    k=math.ceil(len(l)/96); ids=[]; seps=[]
    size=math.ceil(len(l)/k); i=0; j=0
    while i<len(l):
        ch=l[i:i+size]; w(f"def {name}_{j} : T := {tree(ch)}"); ids.append(f"{name}_{j}"); i+=size
        if i<len(l): seps.append(l[i]); i+=1
        j+=1
    def top(a,b):
        if b-a==1: return ids[a]
        m=(a+b)//2; return f"(.n {top(a,m)} {seps[m-1]} {top(m,b)})"
    if len(seps)==len(ids): ids.append('.e')
    w(f"def {name} : T := {top(0,len(ids))}")
D=[]; w=D.append
w("""import FateTree
/-! # Finite tables for the blank page

Written by `tables.py`.  The trees list the vectors of sums that occur on the blank page; nothing is assumed about them, `FatePage.lean`
checks that the lists are closed. -/
namespace Fate
""")
F=[]; x=F.append
x("""import FateRules
import FateTables
/-! # How the vectors of sums move

Written by `tables.py`.  Each function is the exact rule modulo `2` or `4`; the proofs compare it with the rule for all sums. -/
set_option linter.all false
set_option linter.deprecated false
namespace Fate
open Conant
variable {R : Type} [CommSemiring R]
""")
def rowexpr(row,vs):
    s=' + '.join(v if c==1 else f"{c} * {v}" for c,v in zip(row,vs) if c)
    return s or '0'
def vec(name,G,m,doc,var='v'):
    x(f"/-- {doc} -/\ndef {name} (v : St (ZMod {m})) : List (ZMod {m}) := [{', '.join(lin(g) for g in G)}]")
def fun(name,k,mats_):
    vs=[f"a{i}" for i in range(k)]
    x(f"def {name} : ℕ → ℕ → List R → List R")
    for (e,f),M in mats_.items(): x(f"  | {e}, {f}, [{', '.join(vs)}] => [{', '.join(rowexpr(r,vs) for r in M)}]")
    x("  | _, _, _ => []")
def steplemma(name,g,fn,G,m,M):
    x(f"theorem {name} (v : St (ZMod {m})) : ∀ e < 2, ∀ f < 2, {g} (v.child 2 e f) = {fn} e f ({g} v) := by\n  have h : ({m} : ZMod {m}) = 0 := by decide\n  intro e he f hf\n  interval_cases e <;> interval_cases f")
    for (e,f),MM in M.items():
        x("  · refine "+"".join("congrArg₂ List.cons ?_ (" for _ in G)+"rfl"+")"*len(G))
        for g0,row in zip(G,MM):
            d=pull(g0,[(e,f)]); 
            for c,g1 in zip(row,G):
                for k,v in g1.items(): add(d,k,-c*v)
            d={k:v for k,v in d.items() if v}
            assert all(v%m==0 for v in d.values()),(g0,row,d)
            q=' + '.join(f"({v//m}) * {atom(k)}" for k,v in d.items()) or '0'
            x(f"    · rw [{', '.join(nm(k,e,f) for k in sorted(g0))}]; try linear_combination ({q}) * h")
def nat(name,fn,m,k,extra=''):
    x(f"theorem {name} (n : ℕ) : ∀ e < 2, ∀ f < 2, {fn} e f ((dec {m} {k} n).map (Nat.cast : ℕ → ZMod {m})) = ({fn} e f (dec {m} {k} n)).map Nat.cast := by\n  intro e he f hf\n  interval_cases e <;> interval_cases f <;> simp [dec, {fn}]")
def auto(tag,G,m,doc):
    S,M=reach(G,m); k=len(G)
    vec('g'+tag,G,m,doc); fun('s'+tag,k,M); steplemma('g'+tag+'_child','g'+tag,'s'+tag,G,m,M); nat('s'+tag+'_cast','s'+tag,m,k)
    treedefs('T'+tag,[enc(s,m) for s in S],w)
    return S,M
S4,M4=auto('4',G4,4,'Twelve combinations of the sums modulo `4` that determine themselves at the four parts.')
S2,M2=auto('2',G2,2,'Eight combinations modulo `2`.')
SL,ML=auto('L',GL,2,'The tally and three more sums modulo `2`, for the left one of two neighbours.')
SU,MU=auto('U',GU,2,'The tally and four more sums modulo `2`, for the upper one of two neighbours.')
ST,MT=auto('T',GT,2,'The tally modulo `2`.')
SA,MA=auto('A',G18,2,'All sums of order at most `2`, modulo `2`.')
ap=lambda M,s:tuple(sum(a*b for a,b in zip(row,s))%2 for row in M)
for nm1,S,M,horiz in (('H',SL,ML,1),('V',SU,MU,0)):
    H=set(); 
    for s in S:
        for o in range(2):
            a,b=((0,o),(1,o)) if horiz else ((o,0),(o,1))
            H.add(ap(M[a],s)+ap(MT[b],s[:6]))
    todo=list(H); k=len(next(iter(S)))
    while todo:
        l=todo.pop(); l,r=l[:k],l[k:]
        for o in range(2):
            a,b=((1,o),(0,o)) if horiz else ((o,1),(o,0))
            t=ap(M[a],l)+ap(MT[b],r)
            if t not in H: H.add(t); todo.append(t)
    treedefs('T'+nm1,[enc(s,2) for s in H],w); print(nm1,len(H))
w("end Fate"); x("end Fate")
open('FateTables.lean','w').write('\n'.join(D)+'\n'); open('FateMoves.lean','w').write('\n'.join(F)+'\n')
print(len(S4),len(S2),len(SL),len(SU),len(ST),len(SA))
