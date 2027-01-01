from incoming import *
for d in range(4):
 T=A[d][np.ix_(I,I)]
 z=np.array([int(D[i]==(0,1) or (d>=2 and D[i]==(1,1))) for i in I])
 W=(H+z)[(((H+z)@T.T)%4==0).all(1)]
 pool=[('',np.eye(13,dtype=np.int64))]
 seen=set()
 for n in range(1,12):
  nxt=[]
  for w,P in pool:
   for r in range(4):
    R=P@A[r][np.ix_(I,I)]%4
    Q=R*(1<<p[I])
    if Q.tobytes() in seen:continue
    seen.add(Q.tobytes())
    if image(Q.T,4)(W).any():nxt.append((str(r)+w,R))
  print('flat',d,n,len(nxt),[a for a,b in nxt[:5]],flush=True)
  if n==1:assert [w for w,P in nxt]==[str(d^1)]
  if n==2:assert not nxt
  pool=nxt
  if not pool or len(pool)>1000:break
