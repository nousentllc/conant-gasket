"""Compare every Lean-evaluated entry with the rational transfer program."""
import runpy
import sys
from itertools import product
api=runpy.run_path('R11-grid.py')
if not __debug__: raise RuntimeError('Run with Python assertions enabled')
for n in range(1,7):
    A = api['matrix'](n)
    for i,j in product(range(2**n),repeat=2):
        x,y,z,r=map(int,next(sys.stdin).split())
        assert (x,y,z)==(n,i,j)
        assert r==int(''.join(map(str,A[i,j])),2),(n,i,j)
    print('exact agreement',n,A.size,'entries',flush=True)
assert next(sys.stdin,None) is None
