from cuttable import table
from itertools import combinations_with_replacement
from collections import Counter
from functools import lru_cache
import sympy as S
from math import lcm
T=table()
@lru_cache(None)
def law(i,k):
    if k==0:return Counter({'':1})
    o,x,y=T[i]
    return Counter({str(o)+w:n for w,n in (law(x,k-1)+law(y,k-1)).items()})
W=[law(i,7) for i in range(45)]
words=sorted(set().union(*W))
D={}
for a,b in combinations_with_replacement(words,2):
    c=tuple(w[a]*w[b] for w in W)
    if any(c):D.setdefault(c,(a,b))
cols=sorted(D,key=lambda c:(sum(bool(x) for x in c),sum(c)))
M=S.Matrix(cols);I=M.T.rref()[1]
B=M[list(I),:]
assert len(I)==45
inv=B.inv()
print('events',len(words),len(cols),'terms',sum(x!=0 for x in inv),'max',max(sum(x!=0 for x in row) for row in inv.tolist()))
print('det',B.det(method='domain-ge'))
def recipes():
    for i,row in enumerate(inv.tolist()):
        d=lcm(*(int(x.q) for x in row))
        yield d,[(int(x*d),*D[cols[j]]) for j,x in zip(I,row) if x]
if __name__=='__main__':
    for i,(d,r) in enumerate(recipes()):print(i,d,len(r))
