import itertools
from math import comb
M=5
def j8(q,e,a,k):
    B=4*q+1;h=(2*q+1)*(4*q+1);b=4*q+2;C2=comb(e,2)
    if k==a+1: v=B*(2*q+1)**a
    else: v={(0,0):e,(1,0):C2,(1,1):B*e+h,(2,0):2*comb(e,3),(2,1):2*(B*C2+h*e),(2,2):B*(b*e+h)+h*b,(3,2):4*(e+1),(3,3):B*(b*b*e+2*h*b)+h*b*b,(4,4):4}.get((a,k),0)
    return v%8
def act(q,e,s): return [sum(j8(q,e,a,k)*s[k] for k in range(M))%8 for a in range(M)]
for chi in itertools.product((0,1),repeat=4):
    if not any(chi) or (chi[2]+chi[3])%2: continue
    good={}
    for w in itertools.product(range(4),repeat=3):
        sig=[]
        for q in range(8):
            s=list(chi)+[0]
            for d in w: s=act(q,d,s)
            if any(4*x%8 for x in s): break
            sig.append(2*sum(s[2:])%8)
        else: good.setdefault(tuple(sig),[]).append(w)
    pr=[(a,b) for a in good for b in good if all((x-y)%8==4 for x,y in zip(a,b)) and a<b]
    print(chi,[(good[a][0],good[b][0]) for a,b in pr][:2])
