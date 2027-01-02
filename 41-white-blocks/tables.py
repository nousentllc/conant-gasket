"""Writes BlockTables.lean: the 3x3 neighbourhoods of cells that occur on the blank page, and the states that never lead to a white cell
along one side.  A cell is the number v + 2h + 4P + 8YP + 16XP + 32XYP + 64R + 128YR (modulo 2 each); in a neighbourhood it is raised by 256,
0 stands for a cell outside the page, and the nine numbers are digits in base 512, column by column."""
def kid(e,f,s):
    v,h,a0,a1,a2,a3,a4,a5=[(s>>i)&1 for i in range(8)]; t=a4+a2+e*a0
    T={(0,0):[a0+a3+a5,a3+a5,a3,a3,a2+a4,0],(0,1):[a0+a2+a3+a4+a5,a0,a2+a3,0,a2+a4,a2+a4],
       (1,0):[a0+a1+a3+a5,a1+a3+a5,a0+a5,a5,a0+a2+a4,0],(1,1):[a1+a2+a3+a4+a5,a0,a0+a4+a5,a0,a0+a2+a4,a0+a2+a4]}[e,f]
    return sum((x%2)<<i for i,x in enumerate([a0 if e else v, t if f else h]+T))
def tree(l):
    if not l: return '.e'
    i=len(l)//2; return f"(.n {tree(l[:i])} {l[i]} {tree(l[i+1:])})"
def treedefs(name,l,w):
    l=sorted(l); size=90
    if len(l)<=size: w.append(f"def {name} : T := {tree(l)}"); return
    ids=[]; seps=[]; i=0
    while i<len(l):
        w.append(f"def {name}_{len(ids)} : T := {tree(l[i:i+size])}"); ids.append(f"{name}_{len(ids)}"); i+=size
        if i<len(l): seps.append(l[i]); i+=1
    if len(seps)==len(ids): ids.append('.e')
    def top(a,b):
        if b-a==1: return ids[a]
        m=(a+b)//2; return f"(.n {top(a,m)} {seps[m-1]} {top(m,b)})"
    w.append(f"def {name} : T := {top(0,len(ids))}")
ROOT=1+2+4+64
S=[ROOT]
for s in S:
    for e in (0,1):
        for f in (0,1):
            if kid(e,f,s) not in S: S.append(kid(e,f,s))
def never(sel):
    N={s for s in S if s>=4}
    while True:
        M={s for s in N if all(kid(e,f,s) in N for e,f in sel)}
        if M==N: return N
        N=M
opt=lambda l,I,J:(lambda c:0 if c==0 else 256+kid(I%2,J%2,c-256))(l[3*(I//2)+J//2])
win=lambda l,e,f:tuple(opt(l,e+1+i,f+1+j) for i in range(3) for j in range(3))
r=(0,)*4+(256+ROOT,)+(0,)*4; N=[r]; seen={r}
for l in N:
    for e in (0,1):
        for f in (0,1):
            k=win(l,e,f)
            if k not in seen: seen.add(k); N.append(k)
if __name__=='__main__':
    w=["import FateTree","/-! # Tables for the shapes of the white blocks","","Written by `tables.py`.  Nothing is assumed about them; `BlockStates.lean` checks that the lists are closed. -/","namespace Blocks","open Fate"]
    for e in (0,1):
        for f in (0,1): w.append(f"/-- The part `({e},{f})` of every state, eight bits each. -/\ndef tab{e}{f} : ℕ := {sum(kid(e,f,s)<<(8*s) for s in range(256))}")
    enc=lambda l:sum(x*512**i for i,x in enumerate(l))
    treedefs('TN',[enc(l) for l in N],w)
    for nm,sel in (('neverR',[(1,0),(1,1)]),('neverL',[(0,0),(0,1)]),('neverB',[(0,1),(1,1)]),('neverT',[(0,0),(1,0)])): treedefs(nm,list(never(sel)),w)
    w.append("end Blocks"); open('BlockTables.lean','w').write('\n'.join(w)+'\n'); print(len(S),len(N),enc(r))
