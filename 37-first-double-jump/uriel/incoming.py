from pinch import *
def image(X,m):
 Y=X.copy()%m
 moves=[]
 for j in range(Y.shape[1]):
  t=min(range(len(Y)),key=lambda i:val(Y[i,j]))
  if not Y[t,j]:continue
  s=1<<val(Y[t,j])
  u=(Y[t]*pow(int(Y[t,j]//s),-1,m))%m
  moves.append((j,s,u))
  Y=(Y-(Y[:,j:j+1]//s)*u)%m
  Y[t]=(u*(m//s))%m
 def check(Z):
  Z=Z%m
  for j,s,u in moves: Z=(Z-(Z[:,j:j+1]//s)*u)%m
  return (Z==0).all(1)
 assert check(X).all()
 return check
imgs=[image(T[I,:].T*(1<<p[:,None]),8) for T in A]
for d in range(4):
 T=A[d][np.ix_(I,I)]
 for z in B[(B@T.T%2==0).all(1)][1:]:
  W=(H+z)[(((H+z)@T.T)%4==0).all(1)]
  if not len(W):continue
  print(d,show(z),[int(sum(test(2*W))) for test in imgs])
for i in range(4):
 for j in range(4):
  y=A[j]@(A[i]@x)
  if sum(y[I][[a,b,c]])%4: print('sum change',i,j,min(map(val,y)),sum(y[I][[a,b,c]])%4)
