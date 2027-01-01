from cases import *
pool=[((i,j),(1,)) for i in range(4) for j in range(4)]
for n in range(3,9):
 nxt=[]
 for w,h in pool:
  for step in [0,1]:
   if sum(h)+step>6:continue
   for d in range(4):
    a=(d,)+w; b=(step,)+h
    if solve(a,b) is not None:nxt.append((a,b))
 from collections import Counter
 print(n,len(nxt),Counter(h for w,h in nxt),[''.join(map(str,w))+'/'+''.join(map(str,h)) for w,h in nxt[:6]],flush=True)
 pool=nxt
 if len(nxt)>5000:break
