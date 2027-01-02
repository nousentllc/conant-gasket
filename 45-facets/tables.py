"""Finds all kinds of facets and the facets inside their doubles, and writes FacetTables.lean.

The states of the cells are those of ../41-white-blocks.  A kind is the array of states of a facet, with the middle of a long
side reduced to the parity of the place.  Each family is tried at three sizes here; Lean proves it for all.  Standard library only, a second."""
import re
from pathlib import Path
src=open(Path(__file__).resolve().parent.parent/'41-white-blocks/BlockTables.lean').read()
TAB={k:int(re.search(r'def tab%s : ℕ := (\d+)'%k,src).group(1)) for k in ('00','01','10','11')}
KID=[[[(TAB[f'{e}{f}']>>(8*s))&255 for s in range(256)] for f in (0,1)] for e in (0,1)]
def cut(t): return [0]+[i for i in range(1,len(t)) if t[i]]+[len(t)]
def kids(A):                 # A = tuple of columns, each a tuple of states
    w,h=len(A),len(A[0]); B=[[KID[x&1][y&1][A[x>>1][y>>1]] for y in range(2*h)] for x in range(2*w)]
    vs=[0]+[x for x in range(1,2*w) if B[x][0]&1]+[2*w]; out=[]
    for l,r in zip(vs,vs[1:]):
        hs=[0]+[y for y in range(1,2*h) if B[l][y]>>1&1]+[2*h]
        for t,b in zip(hs,hs[1:]):
            C=tuple(tuple(B[x][t:b]) for x in range(l,r))
            assert all((C[i][j]&1)==(i==0) and (C[i][j]>>1&1)==(j==0) for i in range(r-l) for j in range(b-t)),'not a box'
            out.append((l,t,C))
    return out
def cl(W,i): return i if i<3 else (i+8-W if i+3>=W else 3+i%2)
def form(A):
    w,h=len(A),len(A[0]); mid=lambda d:3<=d<=8
    LW= w>=9 and not mid(h); LH= h>=9 and not mid(w)
    return LW,LH
def expo(d):
    for c in (1,2):
        m=d-c
        if m>=8 and m&(m-1)==0: return m.bit_length()-1,c
    raise ValueError(d)
def key(A):
    w,h=len(A),len(A[0]); LW,LH=form(A)
    kw,cw=expo(w) if LW else (None,w); kh,ch=expo(h) if LH else (None,h)
    K=kw if LW else kh; d=(kh-kw) if LW and LH else 0
    fw=(lambda i:cl(w,i)) if LW else (lambda i:i); fh=(lambda j:cl(h,j)) if LH else (lambda j:j)
    T={}
    for i in range(w):
        for j in range(h):
            q=(fw(i),fh(j)); assert T.setdefault(q,A[i][j])==A[i][j],('not class-constant',w,h,q)
    return (LW,cw,LH,ch,d,tuple(sorted(T.items()))),K
def inst(k,K):
    LW,cw,LH,ch,d,T=k; T=dict(T); w=2**K+cw if LW else cw; h=2**(K+d)+ch if LH else ch
    return tuple(tuple(T[(cl(w,i) if LW else i),(cl(h,j) if LH else j)] for j in range(h)) for i in range(w))
def slab(L,c,W,l,w,p0=None):           # parent side, start, width -> name
    if not L: return ('fix',l,w)
    r=l+w
    if l<=1 and r>=2*W-1: return ('cross',l,2*W-r)
    if l==0: return ('left',w)
    if r==2*W: return ('right',w)
    assert w==2 and l%2==1,(W,l,w); return ('pair',cl(W,l//2))
kinds=[]; idx={}; rules={}
def add(k):
    if k not in idx: idx[k]=len(kinds); kinds.append(k)
    return idx[k]
add(key(((71,),))[0]); i=0
while i<len(kinds):
    k=kinds[i]; res=None
    for K in ((3,4,5) if k[0] or k[2] else (3,)):
        A=inst(k,K); W,H=len(A),len(A[0]); rs=set()
        for l,t,C in kids(A):
            q,K2=key(C)
            if q[0] or q[2]:
                want=3 if not(k[0] or k[2]) else (K+1 if q[0] else K+k[4]+1); assert K2==want,(k[:5],q[:5],K,K2)
            rs.add((slab(k[0],k[1],W,l,len(C)),slab(k[2],k[3],H,t,len(C[0])),add(q)))
        assert res is None or res==rs,(k[:5],K,res^rs); res=rs
    rules[i]=sorted(res,key=str); i+=1
print('kinds',len(kinds),'families',sum(1 for k in kinds if k[0] or k[2]),'rules',sum(map(len,rules.values())),'max',max(map(len,rules.values())))
kinds,rules=kinds,[rules[i] for i in range(len(kinds))]
b=lambda x:'true' if x else 'false'
def sl(s): return 'Slab.'+s[0]+''.join(f' {x}' for x in s[1:])
L=['/-! # Kinds of facets, and what each leaves one level later','','Written by `tables.py`.  Nothing is assumed about them; `FacetChecks.lean` checks them. -/',
'namespace Facets',
'/-- A piece of one side of a facet one level later; `W` is the old length, so the new grid has the places `0, …, 2W`.',
'`fix l w`: from `l` to `l+w`, for a side of bounded length.  `cross a b`: from `a` to `2W-b`.  `left w`: from `0` to `w`.  `right w`: from `2W-w` to `2W`.',
'`pair c`: from `2p+1` to `2p+3`, where `p` is a place of class `c`. -/',
'inductive Slab | fix (l w : ℕ) | cross (a b : ℕ) | left (w : ℕ) | right (w : ℕ) | pair (c : ℕ)',
'/-- A kind of facet.  The width is `cW`, or `2^K + cW` if `LW`; the height is `cH`, or `2^(K+d) + cH` if `LH`.  `t` holds the states of the cells by classes, eight bits each. -/',
'structure Kind where',' LW : Bool',' cW : ℕ',' LH : Bool',' cH : ℕ',' d : ℕ',' t : ℕ']
N=25; parts=[]
for p in range(0,len(kinds),N):
    nm=f'data{p//N}'; parts.append(nm); rows=[]
    for k,r in zip(kinds[p:p+N],rules[p:p+N]):
        t=sum(s<<(8*(10*i+j)) for (i,j),s in k[5])
        rows.append(f'(Kind.mk {b(k[0])} {k[1]} {b(k[2])} {k[3]} {k[4]} {t}, ['+', '.join(f'({sl(a)}, {sl(c)}, {q})' for a,c,q in r)+'])')
    L.append(f'def {nm} : List (Kind × List (Slab × Slab × ℕ)) := [\n '+',\n '.join(rows)+']')
L.append('/-- All kinds, each with the facets in its double: a piece across, a piece down, and the number of the kind. -/')
L.append('def data : List (Kind × List (Slab × Slab × ℕ)) := '+' ++ '.join(parts)); L.append('end Facets')
open(Path(__file__).resolve().parent/'FacetTables.lean','w').write('import BlockStates\n'+'\n'.join(L)+'\n')
