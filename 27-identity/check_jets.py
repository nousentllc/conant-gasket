"""Reconstruct all four one-step matrices over Q from unscaled series.
Run from the complete private checkout. Independent arithmetic, outside Lean.
"""
from fractions import Fraction as F
from math import comb
from pathlib import Path
import re
if not __debug__:
    raise RuntimeError("Enable assertions")
src = (Path(__file__).resolve().parent.parent/'19-reach-budget/Six.lean').read_text()
def coeff(a,i,k):
    return sum(comb(a,d)*comb(i,k-i-d)*2**(2*i+d-k)
               for d in range(a+1) if 0 <= k-i-d <= i)
def scale(k):
    return 2**(k*(k-1)//2)
def eps(k):
    # lambda / sqrt(1+lambda)
    return F((-1)**(k-1)*comb(2*k-2,k-1),4**(k-1)) if k else F(0)
def col(row,e,j):
    s = [F(int(i == j+2),scale(i)) if j < 6 else F(0) for i in range(9)]
    a,b = int(j==6),int(j==7)
    eta = [a*int(i==0)+b*(-1)**i for i in range(9)]
    def J(u,k):
        return e*u[0]*int(k==0)+sum(coeff(1+e,i-1,k)*u[i] for i in range(1,k+2))
    def total(k):
        P = sum(coeff(e,i,k)*eta[i] for i in range(k+1))
        force = F(3,2)*P if row else P+sum(eps(d)*J(eta,k-d) for d in range(1,k+1))
        return J(s,k)+force
    return [2*scale(k)*(total(k)+(-1)**k*total(1)) for k in range(2,8)]+[e*a,-(1-e)*b]
for row in (False,True):
    for e in (0,1):
        name = ('row' if row else 'col')+'Step'+str(e)
        block = src.split('def '+name+' ',1)[1].split('\ndef ',1)[0]
        expected = [list(map(int,re.findall(r'-?\d+',x.split('vec ')[1])))
                    for x in block.splitlines() if 'vec ' in x]
        actual = list(map(list,zip(*(col(row,e,j) for j in range(8)))))
        assert len(expected)==8 and actual==expected, (name,[(i,j,actual[i][j],expected[i][j])
            for i in range(8) for j in range(8) if actual[i][j]!=expected[i][j]])
        print(name, '64 exact entries agree')
