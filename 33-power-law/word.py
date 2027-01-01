from itertools import product
D=list(product(range(2),repeat=2))
W=[0,0,2,1,1,3,0,2]
def J(e):
 return [[e,1,0,0],[0,1-e,1,0],[0,0,1,1],[0]*4]
def P(e):
 return [[1,0,0,0],[e,0,0,0],[0]*4,[0]*4]
def act(m,d):
 e,f=D[d]
 z=0
 for a,c in product(range(4),repeat=2):
  for i,j in product(range(4),repeat=2):
   if m>>(4*i+j)&1:
    r=J(e)[a][i]*J(f)[c][j]^P(e)[a][i]*P(f)[c][j]^int(a>0)*J(e)[0][i]*P(f)[c][j]
    z^=r<<(4*a+c)
 return z
def run(m,w):
 for d in w:m=act(m,d)
 return m
def parity(m):return (m&0xcc00).bit_count()%2
if __name__=='__main__':
 print([(i,hex(run(1<<i,W)),parity(1<<i)) for i in range(16)])
