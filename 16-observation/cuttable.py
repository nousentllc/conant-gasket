from u1 import model,group
from clocks import cuts
def table():
    E,r,u,d=model(1)
    A,dead=cuts(E)
    q=dict.fromkeys(A,0)
    while True:
        z=dict(zip(A,group((o,tuple(sorted(q[j] for j in kids))) for o,kids in A.values())))
        if z==q:break
        q=z
    m={q[i,0,0]:j for i,j in enumerate(u)}
    assert len(m)==45 and set(m)==set(q.values()) and len(set(m.values()))==45
    assert all(m[q[i,0,0]]==j for i,j in enumerate(u))
    T=[None]*45
    for i,(o,kids) in A.items():
        j=m[q[i]];row=(o,*sorted(m[q[k]] for k in kids))
        assert T[j] in (None,row)
        assert (i in dead)==(j==36)
        T[j]=row
    return T
if __name__=='__main__':print(table())
