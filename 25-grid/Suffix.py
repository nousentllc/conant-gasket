"""Ranks restricted to two equal terminal bits on both axes, from the binary recurrence."""
import runpy
from itertools import product
import numpy as np
api=runpy.run_path('R11-grid.py')
for n in range(2,9):
    N=n+1
    T=[api['branch'](e,f,N) for e,f in product([0,1],repeat=2)]
    # Span propagation without enumerating every word
    def span(A):
        b=A.copy()%2
        k=0
        for c in range(A.shape[1]):
            nz=np.flatnonzero(b[k:,c])
            if not len(nz): continue
            i=k+nz[0];b[[i,k]]=b[[k,i]]
            b[k+1:]^=b[k+1:,c:c+1]*b[k]
            k+=1
        return b[:k]
    B=span(np.array([(b[0]@b)%2 for b in T]))
    for m in range(n-2):
        B=span(np.vstack([B@b%2 for b in T]))
    print(n,len(B),n*n-1,flush=True)
