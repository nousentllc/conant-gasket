from pinch import *
for d in range(4):
 T=A[d][np.ix_(I,I)]
 z=np.array([int(D[i]==(0,1) or (d>=2 and D[i]==(1,1))) for i in I])
 W=(H+z)[(((H+z)@T.T)%4==0).all(1)]
 assert len(W)==16
 for t in H//2:
  h={D[i]:t[j] for j,i in enumerate(I)}
  e,f=divmod(d,2)
  test=(h[0,0]==h[1,0]==h[2,3]==0 and h[2,2]==h[3,2]==1 and h[1,1]^e*h[0,1]==e and h[1,2]^e*h[0,2]==1 and h[2,1]^f*h[2,0]==e and h[3,1]^f*h[3,0]==0)
  assert test==bool(np.all(T@(z+2*t)%4==0))
 print('exact system',d,flush=True)
