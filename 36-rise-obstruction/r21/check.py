from cases import *
from replay import load
import json
for name in ['core','witness']:
 data=json.load(open(name+'.json'))
 for tag,sub in data.items():
  h={'F':[0],'FF':[0,0],'C':[1],'D':[1,0],'FC':[0,1],'RC':[1,1],'FD':[0,1,0],'RD':[1,1,0]}[tag]
  for word,spec in sub.items():
   y=load(spec)
   if name=='core':assert not y[p>0].any()
   assert all(val(y[i])>=p[i] for i in range(len(D)))
   levels=[min(map(val,y))]
   for d in word:
    y=A[int(d)]@y%M;levels.append(min(map(val,y)))
   assert levels[:-1]==[0]+list(np.cumsum(h))
   assert levels[-1]>=levels[-2]+2
 print(name,'OK')
