from jumps import *
lines=open('focus.log').readlines()
word=next(line.split()[2] for line in lines if line.startswith('single '))
t=x
for d in word[:-1]:t=A[int(d)]@t%M
u=A[int(word[-1])]@t%M
r=min(map(val,t))
assert min(map(val,u))==r+1
for y,k in [(t,r),(u,r+1)]:
 print(word,k,{D[i]:int(a>>k)%4 for i,a in enumerate(y) if int(a>>k)%4})
 assert [D[i] for i,a in enumerate(y) if (a>>k)%2]==[(0,1)]
print('edges',next(i.split('edges=')[1].split()[0] for i in lines if i.startswith('30 ')))
n=sum(int(i.split('pinch=')[1].split()[0]) for i in lines if 'pinch=' in i)
print('visits',n)
s=0
for d,line in enumerate(lines[-4:]):
 a=line.split()
 assert a[:2]==['syndromes',str(d)]
 h=list(map(int,a[2:]))
 assert len(h)==512 and not h[0]
 s+=sum(h)
 print('digit',d,'distinct',sum(t>0 for t in h),'singleton violations',[h[1<<i] for i in range(9)])
assert s==2*n
for d,line in enumerate(lines[-4:]):
 h=list(map(int,line.split()[2:]))
 e,f=divmod(d,2)
 for i,count in enumerate(h):
  mask=96+2*f+e*f
  assert bool(count)==(not (i&20) and ((i&mask).bit_count()%2!=0 or bool(i&256)))
 print(d,'exact empirical support confirmed')
