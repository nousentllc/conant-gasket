"""Compare Lean's unbounded coordinate recursion to a finite expanding box."""
from itertools import product
import json,sys
if not __debug__:
    raise ValueError("Enable Python assertions")
observed={}
for line in sys.stdin:
    n,a,j,*z=json.loads(line)
    key=(n,a,j,tuple(z[:n]))
    value=z[n:]
    assert observed.setdefault(key,value)==value
for n,depth in [(2,4),(3,3),(4,2),(5,2),(6,2)]:
    board={(0,)*n:[1]*n}
    size=[1]*n
    total=0
    for a in range(depth):
        for j in range(n):
            nxt={}
            # Physical field j receives from field j-1. Form each
            # complete line by inserting sheets between adjacent children.
            rest=size.copy()
            rest[j]=1
            for start in product(*(range(m) for m in rest)):
                accum=0
                for i in range(size[j]):
                    pos=start[:j]+(i,)+start[j+1:]
                    values=board[pos]
                    sheet=values[j-1]
                    assert observed.pop((n,a,j,pos)) == [sheet,values[-1],*values[:-1]]
                    total+=1
                    for k in (2*i,2*i+1):
                        dest=pos[:j]+(k,)+pos[j+1:]
                        nxt[dest]=values.copy()
                        nxt[dest][j]+=accum
                        if k%2==0:
                            accum+=sheet
            size[j]*=2
            board=nxt
    print(f"D={n}  sweeps={depth}  cells before cuts={total}  matched inserted color and all {n} fields")
assert not observed
