from jumps import *
def wt(i,j):
 r=max(i,j)
 if r>=5:return r-2 if i==5 and j<=1 else r-1
 if r==4:return 2 if i==4 and j<=1 else 3
 if i==3 and j<2 or r<=2:return 0
 if (i,j) in [(2,3),(3,2)]:return 1
 return 2
p=np.array([wt(*i) for i in D])
rows=range(len(D))
assert all(val(x[j])>=p[j] for j in rows)
for d in range(4):
 piv={}
 for i in rows:
  b=sum(1<<int(j) for j in rows if p[j]==0 and A[d,i,j]%2)
  r=1<<int(i)
  while b and b.bit_length() in piv:
   u,w=piv[b.bit_length()];b^=u;r^=w
  if b:piv[b.bit_length()]=(b,r)
 for i in rows:
  if p[i]==0:continue
  l=min(val(A[d,i,j])+p[j] for j in rows)
  if l>p[i]:continue
  b=sum(1<<int(j) for j in rows if val(A[d,i,j])+p[j]==l)
  r=0
  while b and b.bit_length() in piv:
   u,w=piv[b.bit_length()];b^=u;r^=w
  print(d,D[i],l, ['BAD',b] if b or l<p[i] else [D[j] for j in rows if (r>>int(j))&1])
