from cases import *
from replay import load
import json
out={}
for n in range(1,13):
 w=(0,)*n+(1,)
 for h in [(1,)*n,(0,)+(1,)*(n-1)]:
  spec=solve(w,h,True)
  z=load(spec)
  assert not z[p>0].any()
  steps=[0]
  for d in w:
   z=A[d]@z%M
   steps.append(min(map(val,z)))
  assert steps[:-1]==[0]+list(np.cumsum(h)) and steps[-1]>=steps[-2]+2
  out[''.join(map(str,h))]=[spec,steps]
 print(n,steps,flush=True)
json.dump(out,open('series.json','w'),indent=2)
