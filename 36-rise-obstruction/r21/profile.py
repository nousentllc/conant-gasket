from cases import *
assert N>=13 and bits>=16
L=np.flatnonzero(p==0)
B=(np.arange(2048)[:,None]>>np.arange(11))%2
for i in range(len(D)):
 if max(D[i])<12:assert val(x[i])>=p[i]
for d,T in enumerate(A):
 U=B@T[np.ix_(L,L)].T%2
 ker=B[(U==0).all(1)]
 assert len(ker)==16
 for i in range(len(D)):
  if max(D[i])>=12 or p[i]==0:continue
  res=T[i]*(1<<p)
  assert (res%(1<<p[i])==0).all(),(d,D[i])
  assert (((res>>p[i])%2)[p>0]==0).all(),(d,D[i])
  assert (ker@(res[L]>>p[i])%2==0).all(),(d,D[i])
 print(d,'profile proved on outputs of radius 0..11')
print(p.reshape(N,N)[:7,:7])
