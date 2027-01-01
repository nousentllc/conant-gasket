from pinch import *
assert bits==16 and N>=7
assert np.all(p<=bits)
assert all(val(x[i])>=p[i] for i in rows)
for d in range(4):
 T=A[d]
 for i in rows:
  if not p[i] or max(D[i])>5:continue
  res=T[i]*(1<<p)
  assert (res%(1<<p[i])==0).all()
  assert (((res>>p[i])%2)[p>0]==0).all()
  assert np.any(((B@T[np.ix_(I,L)]-(res[L]>>p[i]))%2==0).all(1))
 assert all(val(T[I[c],i])+p[i]>=3 for i in rows if i not in I)
 for j,k in [(b,0),(c,1)]:
  vec=np.zeros(len(D),dtype=np.int64)
  vec[D.index((0,k))]=2*(d//2)
  vec[D.index((1,k))]=2
  assert (((T[I[j]]-vec)*(1<<p))%4==0).all()
print('seed, profile, both mod4 rows OK')
for d in range(4):
 T=A[d][np.ix_(I,I)]
 Y=B@T.T
 K=B[(Y%2==0).all(1)]
 assert len(K)==16
 for e in [0,1]:
  g=np.array([int(D[i]==(0,1) or (e and D[i]==(1,1))) for i in I])
  assert (Y[(Y%2==g).all(1),c]%4==2).all()
  for z in K[1:]:
   Z=(z+H)@T.T
   assert (Z[(Z%4==2*g).all(1),c]%8==4).all()
 # Construct separating functionals directly on the incoming 13 rows mod 8.
 for z in K[1:]:
  W=(H+z)[(((H+z)@T.T)%4==0).all(1)]
  if z[I.index(D.index((2,0)))]:assert not len(W);continue
  assert len(W)==16
  if show(z)==({(0,1):1} if d<2 else {(0,1):1,(1,1):1}):continue
  for r in range(4):
   Q=A[r][I,:]*(1<<p)
   # enumerate via pivot elimination
   G=Q.T%8
   U=2*W%8
   for j in range(13):
    t=min(range(len(G)),key=lambda i:val(G[i,j]))
    if not G[t,j]:continue
    s=1<<val(G[t,j])
    u=G[t]*pow(int(G[t,j]//s),-1,8)%8
    G=(G-G[:,j:j+1]//s*u)%8
    G[t]=u*(8//s)%8
    U=(U-U[:,j:j+1]//s*u)%8
   assert (U!=0).any(1).all()
print('pinch c32 and six exclusions per digit OK')
F=lambda n:n*(n-1)//2-(0 if n<4 else n-2 if n<6 else n)
for i,j in product(range(7),repeat=2):
 assert F(i)+F(j)<=F(i+j)
 if i>=2:
  for k in range(j,7):
   if j or not k:assert F(i)+F(j)+2*k-j<=F(i+k)
print('high fee finite cases OK')
for d in range(4):
 T=A[d]
 assert not (T[I[c],I]%2).any()
 assert (T@x%2).any()
 if d==0:
  u=np.zeros(len(D),dtype=np.int64)
  for k,t in [((0,1),1),((1,2),2),((2,2),2),((3,2),2)]:u[D.index(k)]=t
  assert not (T@u%4).any()
print('abstract countermodel and seed checked')
