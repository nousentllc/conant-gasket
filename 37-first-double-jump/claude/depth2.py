import sys
sys.argv=['x','16','0']
exec(open('back.py').read().split("if __name__")[0])
import itertools
for d in range(4):
    a=[h for h in itertools.product([(g,e) for g in range(4) for e in (0,1)],repeat=2) if alive(list(h),d)]
    s=[''.join(f"{g}{'+' if e else ''}" for g,e in h) for h in a]
    print('final digit',d,'histories of two levels that remain',s); assert all(h[0][1] or h[1][1] for h in a)
    one=[h for h in [(g,0) for g in range(4)] if alive([h],d)]; assert one==[(d^1,0)]
print('a flat predecessor must be (e,1-f); two flat ones are impossible: confirmed')
