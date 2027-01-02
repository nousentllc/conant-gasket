"""Build the modules of this folder, print statements and axioms, export, run the five checkers."""
from pathlib import Path
import hashlib,re,subprocess as sp,sys
GROUPS={'WideAll':'WideCorner WideFilter WideTauData WideTau WideBar WideCheck WideStages WideFinite WideLock WideCore WideLine WideHold WideEscape WideChance WidePower WideKillData WideTail WideGrowth WidePage'}
def run(a,**k): sp.run(a,check=True,**k)
def names(m):
    s=re.sub(r'/-.*?-/','',Path(m+'.lean').read_text(),flags=re.S); s=re.sub(r'--.*','',s)
    assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s),m
    ns='.'.join(re.findall(r'^namespace (\S+)',s,re.M))
    return [ns+'.'+n for n in re.findall(r"^theorem ([\w.']+)",s,re.M)]
def main():
    for g,ms in GROUPS.items():
        ms=ms.split()
        if '--built' not in sys.argv:
          for m in ms: run(['lean','-j2','-DmaxRecDepth=4096','-DwarningAsError=true','-o',m+'.olean',m+'.lean'],stdout=sp.DEVNULL)
        ns=sum(map(names,ms),[])
        assert len(ns)==len(set(ns))
        Path(g+'.lean').write_text(''.join('import '+m+'\n' for m in ms))
        run(['lean','-o',g+'.olean',g+'.lean'])
        for label,cmd in (('statements','#check '),('axioms','#print axioms ')):
            f=Path(g+'Audit.lean'); f.write_text('import '+g+'\n'+''.join(cmd+n+'\n' for n in ns))
            with open(f'{g}.{label}.txt','wb') as o: run(['lean',f.name],stdout=o)
        
        for m in ms: run(['leanchecker',m])
        print('Standard replay',g,'passed',len(ns),'theorems',flush=True)
        x=Path(g+'.jsonl')
        with x.open('wb') as f: run(['leanexport',g,'--',*ns],stdout=f)
        with x.open('rb') as f: sha=hashlib.file_digest(f,'sha256').hexdigest()
        with open(g+'.ext','wb') as f: run([sys.executable,'kernels.py',x.name,sha,*ns],stdout=f,stderr=sp.STDOUT)
        x.unlink(); print(g,'passed',flush=True)
if __name__=='__main__': main()
