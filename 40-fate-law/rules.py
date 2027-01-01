"""Writes FateRules.lean.  For each relation that the proof needs, the program finds an integer combination of known ones; Lean checks it."""
from sums import *
out=[]
w=out.append
w("""import ConantGasket
/-! # Halving: the sums of the four parts of a cell, and what follows in a bubble

Written by `rules.py`.  Every line is checked by Lean; the program only finds the integer combinations.  `A` is any commutative ring:
all relations hold for every number of colours at once. -/
set_option linter.all false
set_option linter.deprecated false
namespace Fate
open Conant
variable {A : Type*} [CommRing A]
""")
def atom(k,v='v'): return f"{v}.{k[0].lower()} {k[1]} {k[2]}"
def lin(d,v='v'):
    s=''
    for k in sorted(d,key=lambda k:(k[0],k[1],k[2])):
        c=d[k]
        if not c: continue
        t=atom(k,v) if abs(c)==1 else f"{abs(c)} * {atom(k,v)}"
        s+=(' + ' if c>0 else ' - ')+t if s else ('' if c>0 else '-')+t
    return s or '0'
nm=lambda k,e,f:f"k{e}{f}{k[0].lower()}{k[1]}{k[2]}"
names={('P',0):'cp0',('P',1):'cp1',('P',2):'cp2',('R',0):'cr0',('R',1):'cr1',('R',2):'cr2'}
for e in range(2):
    for f in range(2):
        for K in 'PR':
            for a in range(3):
                for c in range(3):
                    d=pull({(K,a,c):1},[(e,f)])
                    w(f"theorem {nm((K,a,c),e,f)} (v : St A) : (v.child 2 {e} {f}).{K.lower()} {a} {c} = {lin(d)} := by\n  simp [St.{names[K,c]}, St.u{a}, St.t{a}, Nat.choose]; try ring")
# --- structures
def struct(name,doc,rels):
    w(f"\n/-- {doc} -/\nstructure {name} (v : St A) : Prop where")
    for n,d in rels.items(): w(f"  {n} : {lin(d)} = 0")
def rename(k): return k if isinstance(k,str) else k[0].lower()+str(k[1])+str(k[2])
def combo(x,names):
    s=''
    for n,c in zip(names,x):
        c=int(c)
        if not c: continue
        t=n if abs(c)==1 else f"{abs(c)} * {n}"
        s+=(' + ' if c>0 else ' - ')+t if s else ('' if c>0 else '-')+t
    return s or '0'
def derive(target,here,kid):
    """here: name->rel (Lean term name); kid: list of (structname var, rels)"""
    names=list(here); rel=list(here.values())
    for e in range(2):
        for f in range(2):
            for n,d in kid.items(): names.append((n,e,f)); rel.append(pull(d,[(e,f)]))
    x=solve(target,rel); assert x is not None,target
    used=[n for n,c in zip(names,x) if c and isinstance(n,tuple)]
    return x,[n if isinstance(n,str) else f"{n[0]}_{n[1]}{n[2]}" for n in names],used
def expand(used,rels,var='hc'):
    L=[]
    for n,e,f in used:
        L.append(f"  have {n}_{e}{f} := ({var} {e} (by omega) {f} (by omega)).{n}")
        ks=sorted(set(rels[n])); L.append(f"  rw [{', '.join(nm(k,e,f) for k in ks)}] at {n}_{e}{f}")
    return L
Q0r={'h1':{P(0,0):1},'h2':{P(1,0):1,Rr(0,0):1}}
K0A={**Q0r,'p01':{P(0,1):1},'r01':{Rr(0,1):1,P(1,1):1},'p20':{Rr(0,0):-1,Rr(1,0):2,P(2,0):2},'p21':{Rr(0,0):-2,Rr(0,1):-1,Rr(1,1):2,P(2,1):2}}
K0B={**K0A,'p02':{P(0,2):2},'r02':{Rr(0,2):2,P(1,2):2},'p22':{Rr(0,0):2,Rr(0,1):-4,Rr(0,2):-2,Rr(1,2):4,P(2,2):4}}
struct('Q0','No line is drawn in the cell at the next level: `P = T₀ = 0`.',Q0r)
struct('K0a','First consequences at the cell itself.',K0A)
struct('K0','All that is needed at a cell whose inside is white.',K0B)
def same(name,src,dst,Sr,Dr):
    """dst at v from src at v and src at the four parts"""
    w(f"\ntheorem {name} {{v : St A}} (h : {src} v) (hc : ∀ e < 2, ∀ f < 2, {src} (v.child 2 e f)) : {dst} v := by")
    here={n:d for n,d in Sr.items()}; body=[]; seen=set()
    w(f"  obtain ⟨{', '.join(Sr)}⟩ := h")
    fin=[]
    for n,d in Dr.items():
        if n in here: fin.append(n); continue
        x,nms,used=derive(d,here,Sr)
        for l in expand([u for u in used if u not in seen],Sr): w(l)
        seen|=set(used)
        w(f"  have {n} : {lin(d)} = 0 := by linear_combination {combo(x,nms)}"); here[n]=d; fin.append(n)
    w(f"  exact ⟨{', '.join(fin)}⟩")
same('k0a','Q0','K0a',Q0r,K0A); same('k0','K0a','K0',K0A,K0B)
def down(name,src,Sr,rels,useKids=False):
    """statement: for all e f<2 the relations hold at v.child 2 e f, from src at v (and optionally its parts)"""
    w(f"\ntheorem {name} {{v : St A}} (h : {src} v)"+(f" (hc : ∀ e < 2, ∀ f < 2, {src} (v.child 2 e f))" if useKids else '')+" : ∀ e < 2, ∀ f < 2, "+' ∧ '.join(f"{lin(d,'(v.child 2 e f)')} = 0" for d in rels.values())+" := by")
    w(f"  obtain ⟨{', '.join(Sr)}⟩ := h"); seen=set(); lines=[]
    for e in range(2):
        for f in range(2):
            ls=[]
            for n,d in rels.items():
                x,nms,used=derive(pull(d,[(e,f)]),Sr,Sr if useKids else {})
                for l in expand([u for u in used if u not in seen],Sr): w(l)
                seen|=set(used)
                ks=sorted(set(d)); ls.append(f"(by rw [{', '.join(nm(k,e,f) for k in ks)}]; linear_combination {combo(x,nms)})")
            lines.append("  · exact "+(f"⟨{', '.join(ls)}⟩" if len(ls)>1 else ls[0]))
    w("  intro e he f hf\n  interval_cases e <;> interval_cases f")
    out.extend(lines)
one={rename(k):{k:1} for k in [Rr(0,0),Rr(1,0),Rr(0,1),Rr(0,2)]}
down('down1','K0',K0B,one)
K1r={'p00':{P(0,0):1},'r00':{Rr(0,0):1},'p10':{P(1,0):1},'r10':{Rr(1,0):1},'p01':{P(0,1):1},'r01':{Rr(0,1):1},'p11':{P(1,1):1},'r02':{Rr(0,2):1},
  'p02':{P(0,2):2},'p12':{P(1,2):2},'p20':{P(2,0):2},'p21':{Rr(1,1):2,P(2,1):2},'p22':{Rr(1,2):4,P(2,2):4}}
struct('K1','What holds one level inside.',K1r)
w("\ntheorem k1 {v : St A} (h : K0 v) (h00 : v.r 0 0 = 0) (h10 : v.r 1 0 = 0) (h01 : v.r 0 1 = 0) (h02 : v.r 0 2 = 0) : K1 v := by")
w(f"  obtain ⟨{', '.join('k'+n for n in K0B)}⟩ := h")
here={**{'k'+n:d for n,d in K0B.items()},'h00':one['r00'],'h10':one['r10'],'h01':one['r01'],'h02':one['r02']}; ls=[]
for n,d in K1r.items():
    x=solve(d,list(here.values())); ls.append(f"(by linear_combination {combo(x,list(here))})")
w("  exact ⟨"+',\n    '.join(ls)+"⟩")
down('down2','K1',K1r,{'r11':{Rr(1,1):1},'r12':{Rr(1,2):1}})
K2r={**{n:d for n,d in K1r.items() if n not in('p21','p22')},'r11':{Rr(1,1):1},'r12':{Rr(1,2):1},'p21':{P(2,1):2},'p22':{P(2,2):4}}
struct('K2','What holds two levels inside.',K2r)
w("\ntheorem k2 {v : St A} (h : K1 v) (h11 : v.r 1 1 = 0) (h12 : v.r 1 2 = 0) : K2 v := by")
w(f"  obtain ⟨{', '.join('k'+n for n in K1r)}⟩ := h")
here={**{'k'+n:d for n,d in K1r.items()},'h11':{Rr(1,1):1},'h12':{Rr(1,2):1}}; ls=[]
for n,d in K2r.items():
    x=solve(d,list(here.values())); ls.append(f"(by linear_combination {combo(x,list(here))})")
w("  exact ⟨"+',\n    '.join(ls)+"⟩")
down('down3','K2',K2r,{'r20':{Rr(2,0):2},'r21':{Rr(2,1):2},'r22':{Rr(2,2):2}},True)
# the conserved quantity
C={P(1,1):2,P(1,2):1,P(2,1):1,P(2,2):1,Rr(1,1):3,Rr(1,2):3}
w(f"""
/-- The functional whose power of `2` decides the fate. -/
def c (v : St A) : A := {lin(C)}

/-- `c` goes to `± c`, and `z = X²Y²P` of the last part is `c`. -/
structure Law (v : St A) : Prop where
  h00 : c (v.child 2 0 0) = c v
  h01 : c (v.child 2 0 1) = -c v
  h10 : c (v.child 2 1 0) = -c v
  h11 : c (v.child 2 1 1) = c v
  z11 : (v.child 2 1 1).p 2 2 = c v

/-- Four times every sum `X^a Y^c` with `a, c ≤ N` vanishes. -/
def Four (N : ℕ) (v : St A) : Prop := ∀ a ≤ N, ∀ i ≤ N, 4 * v.p a i = 0 ∧ 4 * v.r a i = 0
""")
four={f'4{k}{a}{i}':{(k,a,i):4} for k in 'PR' for a in range(4) for i in range(4)}
def law(name,src,Sr,doc):
    w(f"/-- {doc} -/\ntheorem {name} {{v : St A}} (h : {src} v) (h4 : Four 3 v) : Law v := by")
    w(f"  obtain ⟨{', '.join('k'+n for n in Sr)}⟩ := h")
    here={**{'k'+n:d for n,d in Sr.items()},**four}
    nms=[n if n[0]=='k' else f"(h4 {n[2]} (by omega) {n[3]} (by omega)).{1 if n[1]=='P' else 2}" for n in here]
    ls=[]
    for e in range(2):
        for f in range(2):
            g=pull(C,[(e,f)])
            for k,v in C.items(): add(g,k,-v*(-1)**(e+f))
            x=solve(g,list(here.values())); assert x is not None
            ls.append(f"(by rw [c, c, {', '.join(nm(k,e,f) for k in sorted(C))}]; linear_combination {combo(x,nms)})")
    g=pull({P(2,2):1},[(1,1)])
    for k,v in C.items(): add(g,k,-v)
    x=solve(g,list(here.values())); ls.append(f"(by rw [c, k11p22]; linear_combination {combo(x,nms)})")
    w("  exact ⟨"+',\n    '.join(ls)+"⟩")
law('law1','K1',K1r,'The law one level inside, if four times the sums of order at most `3` vanish.')
B0={n:{k:1} for n,k in [('p00',P(0,0)),('p01',P(0,1)),('p10',P(1,0)),('p11',P(1,1)),('r00',Rr(0,0)),('r01',Rr(0,1)),('r02',Rr(0,2))]}
B0.update(r1={Rr(1,1):1,Rr(1,2):1},p02={P(0,2):2},p12={P(1,2):2},p20={Rr(1,0):2,P(2,0):2},p21={Rr(1,1):2,P(2,1):2})
struct('B0','What holds already at the outermost cells of a bubble on the blank page.',B0)
law('law0','B0',B0,'The law at those cells.')
w("end Fate")
open('FateRules.lean','w').write('\n'.join(out)+'\n')
