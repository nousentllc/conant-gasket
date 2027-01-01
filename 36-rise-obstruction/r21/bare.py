from cases import *
for e,f in product(range(2),repeat=2):
 T=np.kron(band(e,True),band(f,False))
 for idx,(a,c) in enumerate(D):
  if max(a,c)>=12:continue
  for i in [a,c]:
   if i==0:continue
   q=(3*i*i-26*i+14)//8
   assert all(val(y)+p[k]>=q for k,y in enumerate(T[idx])),(e,f,a,c,i)
print('low JP rows OK')
