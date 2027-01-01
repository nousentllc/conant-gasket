import re, subprocess, sys, time
from pathlib import Path
mods={p.stem:[l.split()[1] for l in p.read_text().splitlines() if l.startswith('import ')] for p in Path('.').glob('*.lean')}
done=[]
def visit(m):
    if m in done or m not in mods: return
    for d in mods[m]: visit(d)
    done.append(m)
for m in sorted(mods): visit(m)
Path('order').write_text(' '.join(done))
for m in done:
    t=time.time()
    r=subprocess.run(['lean','-j1','-DwarningAsError=true','-o',m+'.olean',m+'.lean'],capture_output=True,text=True)
    print(m,'exit',r.returncode,f'{time.time()-t:.0f}s',flush=True)
    if r.returncode: print(r.stdout[-3000:],r.stderr[-2000:]); sys.exit(1)
