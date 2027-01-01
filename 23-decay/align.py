"""Use the published fixed-space code as a second operator implementation.
Run with the unmodified verify_fixed_space.py from the pinned upstream revision.
"""
from pathlib import Path
import hashlib,sys
from certificate import compute,trajectory
assert __debug__
s=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(s).hexdigest()=='99b6eba7a9d4fefc990837af5fc7a92a8a8ddc073a58c2fa96de2877c99916a0'
src=s.decode().split('    idx = lambda i, j:')[0]+'    return Ts,tau_s\n'
ns={}
exec(compile(src,'reference.py','exec'),ns)
for n in [6,9]:
    a,b=compute(n)
    t,u=ns['run'](n-1,3)
    for e,f in t:
        assert t[e,f].tolist()==a[2*e+f]
    for k,v in b.items():assert u[k]==v
    seq=trajectory(n,a)
    print(n,4*n**4,'operator entries and',n*n,'multiplier coefficients matched')
    for i,v in enumerate(seq):
        print(i,[(j//n,j%n,c) for j,c in enumerate(v) if c])
