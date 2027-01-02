"""Gemini's three paths. Reuse the archived operator definitions in this repository."""
from pathlib import Path
import ast
s=Path('input/verify_all_cuts.py').read_text().split('# 1. the operators')[0]
exec(compile(ast.parse(s), 'archived-definition-section','exec'))
for b,w in [(6,[(1,4),(2,2),(4,2),(3,3),(1,1)]),(10,[(0,6),(3,0),(9,5)]),(14,[(4,10),(7,2),(5,1)])]:
    p=q=0
    N=10
    rule=Rule(b,N)
    state=[row[:] for row in rule.tau()]
    state[0][0]+=1
    vals=[0]
    for n,(e,f) in enumerate(w,1):
        p,q=b*p+e,b*q+f
        state=T(rule,e,f,state)
        vals.append(min(v2(state[i][j]) for i in range(N+1-n) for j in range(N+1-n)))
    print(b,w,(p,q),vals,flush=True)
    assert vals[-2:]==[0,3]
w=[(2401//6**i%6,5671//6**i%6) for i in range(4,-1,-1)]
r=Rule(6,10)
state=[row[:] for row in r.tau()]
state[0][0]+=1
vals=[0]
for n,(e,f) in enumerate(w,1):
    state=T(r,e,f,state)
    vals.append(min(v2(state[i][j]) for i in range(11-n) for j in range(11-n)))
print('Printed cell (2401,5671)',w,vals)
