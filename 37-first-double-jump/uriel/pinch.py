from rows20 import *
I=[i for i in rows if p[i]<=1]
L=[i for i in rows if p[i]==0]
def masks(m):return np.arange(1<<m)[:,None]>>np.arange(m)&1
H=masks(len(I))*2
B=np.zeros((2048,len(I)),dtype=np.int64)
B[:,[I.index(i) for i in L]]=masks(11)
a,b,c=[I.index(D.index(k)) for k in [(2,2),(2,3),(3,2)]]
def show(z):return {D[I[j]]:int(t) for j,t in enumerate(z) if t}
print('seed',show(x[I]%4))
for d in range(4):
 T=A[d][np.ix_(I,I)]
 print('digit',d,'sum change',show((T[[a,b,c]].sum(axis=0)-np.eye(13,dtype=int)[[a,b,c]].sum(axis=0))%4))
 print('raw32',[(D[j],int(A[d,I[c],j]%8)) for j in rows if val(A[d,I[c],j])+p[j]<3])
 Y=B@T.T
 for e in [0,1]:
  g=np.array([int(D[i]==(0,1) or (e and D[i]==(1,1))) for i in I])
  print('flat',e,set(Y[(Y%2==g).all(1),c]%4))
  vals=set()
  for z in B[(Y%2==0).all(1)][1:]:
   Z=(z+H)@T.T
   vals.update(Z[(Z%4==2*g).all(1),c]%8)
  print('rise',e,vals)
 z=np.array([int(D[i]==(0,1) or (d>=2 and D[i]==(1,1))) for i in I])
 W=(H+z)[(((H+z)@T.T)%4==0).all(1)]
 print('lifts',len(W),set((W[:,a]+W[:,b]+W[:,c])%4),[show(t) for t in W if t[c]][:1])
