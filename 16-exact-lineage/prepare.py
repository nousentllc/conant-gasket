"""Collect exact module closure, pins and roots in a new build directory."""
import hashlib, json, re, shutil, subprocess, sys
from pathlib import Path
dst=Path(sys.argv[1])
cache=Path(sys.argv[2])
dirs=list(map(Path,['.','../15-lineage','../14-query-geometry','../12-grid-threshold','../11-cyclic-lean']))
for dep in json.loads(Path('lake-manifest.json').read_text())['packages']:
    d=cache/dep['name']
    rev=subprocess.check_output(['git','-C',str(d),'rev-parse','HEAD'],text=True).strip()
    if rev!=dep['rev']: raise RuntimeError(f"wrong revision of {d.name}: {rev}")
    print('dependency',d.name,rev)
seen=set()
roots=[]
def add(name):
    if name in seen or name=='Std' or name.startswith('Mathlib.'):return
    seen.add(name)
    paths=[d/(name+'.lean') for d in dirs if (d/(name+'.lean')).is_file()]
    if len(paths)!=1: raise RuntimeError(paths)
    path=paths[0]
    src=path.read_text()
    for mod in re.findall(r'^import (\S+)',src,re.M):add(mod)
    if path.parent==Path('.'):
        ns=re.search(r'^namespace (\S+)',src,re.M)[1]
        roots.extend(ns+'.'+t for t in re.findall(r'^theorem (\S+)',src,re.M))
    print(hashlib.sha256(path.read_bytes()).hexdigest(),path)
    shutil.copyfile(path,dst/path.name)
    with (dst/'modules').open('a') as out: print(name,file=out)
add('LineageProof')
if len(set(roots))!=len(roots):raise RuntimeError("duplicate root")
with (dst/'all.roots').open('w') as out:
    for name in sorted(roots):print(name,file=out)
for f in ['lean-toolchain','kernels.py','certify.sh','lake-manifest.json']:
    shutil.copyfile(f,dst/f)
