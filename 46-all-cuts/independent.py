"""Independent exact recurrence in the original variables, and two-level pen comparison."""
from fractions import Fraction as F
from math import comb
from itertools import product

def conv(a,b,n):
    return [sum(a[k]*b[i-k] for k in range(i+1)) for i in range(n+1)]

def tau(b,n=10):
    # z = x^(1/b)-1. Solve (lambda-z)*tau + lambda*z*tau*swap(tau) = lambda*z
    # after division by lambda, in total-degree order.
    z=[0,F(1,b)]
    for i in range(2,n+2): z.append(z[-1]*(F(1,b)-i+1)/i)
    powers=[[1]+[0]*n]
    for _ in range(n): powers.append(conv(powers[-1],z,n))
    t=[[0]*(n+1) for _ in range(n+1)]
    h=[[0]*(n+1) for _ in range(n+1)]
    for d in range(1,2*n+1):
        for i in range(max(1,d-n),min(n,d)+1):
            j=d-i
            h[i][j]=sum(powers[k+1][i]*t[j][k] for k in range(i))
            v=sum(z[k+1]*t[i-k][j] for k in range(1,i))
            v-=sum(h[a][c]*t[i-a][j-c] for a in range(1,i) for c in range(1,j+1))
            t[i][j]=(v+(z[i] if not j else 0))/(1-z[1])
    return t

def check_pen(b):
    # Level one R=1+e, P=1+fR. Direct row/column sums for the next level.
    t=tau(b,2)
    for e,f in product(range(b),repeat=2):
        P=1+f*(1+e)
        X=e+f*e*(e+1)//2
        R=1+e
        # T on 1+tau via the four low coefficients of the output
        def mats(d):
            return [[d,b-1,0],[comb(d,2),d*(b-1)+comb(b,2),b*(b-1)]],[[1,0,0],[d,b,0]]
        J,S=mats(e)
        K,U=mats(f)
        def apply(A,B,i,j):
            return sum(A[i][a]*B[j][c]*(t[a][c]+int(a==c==0)) for a,c in product(range(3),repeat=2))
        def child(i,j):
            return apply(J,K,i,j)+apply(S,U,i,j)+sum(t[a][c]*apply(J,U,i-a,j-c) for a in range(i+1) for c in range(j+1))
        A,B,C,D=[child(i,j) for i,j in product(range(2),repeat=2)]
        for g,h in product(range(b),repeat=2):
            pen=P+h*(R+(b-1)*X+g*P)+(b-1)*sum(R+(b-1)*(e+r*e*(e+1)//2)+g*(1+r*R) for r in range(f))
            assert pen==A+g*h*A+(b-1)*(h*C+g*B)+(b-1)**2*D
    print(b,b**4,'cells OK')
for b in (6,10,14): check_pen(b)
def weight(i): return i*(i-1)//2
def scaled(b):
    t=tau(b)
    return [int((t[i][j]*2**(weight(i)+weight(j))).numerator)*pow((t[i][j]*2**(weight(i)+weight(j))).denominator,-1,128)%128 for i,j in product(range(11),repeat=2)]
for b in range(6,262,4):
    s=scaled(b)
    assert all(v%2**max(0,max(divmod(k,11))-3)==0 for k,v in enumerate(s))
    assert s==scaled(b+256)
print('64 classes and 64 shifted representatives OK, including j=7')
