from jumps import *
print([(k,D[i]) for k,i in enumerate(rows) if max(D[i])<=4])
s=v.copy()
for _ in range(100):
 a=np.minimum(s,np.maximum(0,(cost+s[None,:]).min(axis=1)-1))
 if (a==s).all():break
 s=a
print(s.reshape(N,N)[:7,:7])
print('A fails',[(D[i],D[j],cost[i,j]) for i,j in zip(*np.where(cost<bits)) if max(D[i])>=4 and max(D[i])-2>max(0,max(D[j])-3)+cost[i,j]][:10])
print('margin',[(D[i],val(x[i])) for i in rows if max(D[i])>=4 and val(x[i])<=max(D[i])-2])
with open('coords','w') as f:
 for i in rows:print(*D[i],file=f)
