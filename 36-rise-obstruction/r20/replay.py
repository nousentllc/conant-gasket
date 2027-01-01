from jumps import *
assert bits==32
def step(t,d):return (A[int(d)]@t)%M
def go(word):
 t=x
 for d in word:t=step(t,d)
 return t
def norm(t):
 r=min(map(val,t))
 return r,t>>r
def show(t,m):return {D[j]:int(y%m) for j,y in enumerate(t) if y%m}
for n,line in enumerate(open('probe.log')):
 word=line.split('ex=')[1].strip()
 r,t=norm(go(word[:-1]))
 s,u=norm(go(word))
 assert r==n and s==n+1 and sum(u%2)==1
 assert t[D.index((3,2))]%4==2
 assert show(t,2)==({(0,1):1} if int(word[-1])<2 else {(0,1):1,(1,1):1})
 print(n,word[-1],show(u,2),show(t,4))
assert n==30
for word in ['21','213','12002','120021']:
 r,t=norm(go(word))
 print(word,r,sum(t[D.index(k)] for k in [(2,2),(2,3),(3,2)])%4)
