"""Read-only receipt audit by default. See README.md for fresh exports and replay."""
from pathlib import Path
import argparse, hashlib, os, re, shutil, subprocess, sys, tempfile

ROOT=Path(__file__).resolve().parent
PIN="b19a33db3379b26e9dd8e640ee93c4f0548fca0a"
DEPS={
 "19-reach-budget":"TailBudget Six Recovery Space Operators Decay Shell Projection Moving Infinite Words Sharp",
 "22-formal-review":"Vanish Protected",
 "23-decay":("Radicals Growth Tau Multiplier Difference Low FilterD Cylinders Observe Signal "
             "Parity Invariant Corner Truncate Residue Uniform Restart Prepend Fair Envelope "
             "Soft Core Pens Reduction Bernoulli")
}
PEN="2-lean/ConantGasket/ConantGasket"
HEADERS={
 "Rule":"Data.ZMod.Basic Tactic.Ring Algebra.BigOperators.Ring.Finset",
 "NoBubble":"Algebra.Field.ZMod Tactic.Positivity",
 "Transfer":"Algebra.Ring.GeomSum Algebra.Polynomial.Coeff Algebra.Polynomial.BigOperators Algebra.Polynomial.Degree.Lemmas Tactic.LinearCombination"
}
GROUPS=[
 ("Cal","Digits Coeffs TauSquare"),("Cal","Formula Steps"),
 ("Cal","Lift Transport"),("Cal","Calibrated"),
 ("Ink","Cells"),("Ink","Coverage"),("Ink","Origin"),
 ("Ink","Criterion"),("Ink","Encode"),("Ink","Tiles")
]
CHECKERS="leanchecker-paranoid lean4lean nanoda_bin con-leche con-ron".split()

def sha(path):
    h=hashlib.sha256()
    with path.open("rb") as f:
        for x in iter(lambda:f.read(1048576),b""):h.update(x)
    return h.hexdigest()

def verify(path,names,export=None):
    lines=path.read_text().splitlines()
    assert re.fullmatch(r'Export SHA256 [0-9a-f]{64}',lines[0]),path
    if export:assert sha(export)==lines[0].split()[-1]
    assert lines[1] in [str(len(names))+" theorem roots with proofs. Axioms "+str(a)
        for a in (["Classical.choice","Quot.sound","propext"],["propext"])],(path,lines[1])
    assert sorted(names)==lines[2:2+len(names)],path
    assert [x for x in lines if ' exit ' in x]==[x+' exit 0' for x in CHECKERS],path
    assert lines[-1]=='con-ron exit 0',path

def names_for(ns,modules):
    names=[]
    for m in modules:
        t=(ROOT/(m+'.lean')).read_text()
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',t),m
        names += [ns+'.'+n for n in re.findall(r'^theorem (\S+)', t, re.M)]
    return names

def run(args,**kw):
    subprocess.run([str(a) for a in args],check=True,**kw)


def sources():
    for base,ms in DEPS.items():
        for m in ms.split():
            yield base+'/'+m+'.lean'
    for m in HEADERS:yield PEN+'/'+m+'.lean'
    yield '23-decay/kernels.py'

def stage(tmp,full):
    mods=[]
    for base,ms in DEPS.items():
        for m in ms.split():
            shutil.copy2(ROOT.parent/base/(m+'.lean'),tmp)
            mods.append(m)
    (tmp/'ConantGasket').mkdir()
    for m,extra in HEADERS.items():
        src=(ROOT.parent/PEN/(m+'.lean')).read_text()
        if not full:
            if m=='Rule':
                assert src.startswith('import Mathlib\n')
                src=src.split('\n',1)[1]
            src=''.join('import Mathlib.'+x+'\n' for x in extra.split())+src
        (tmp/'ConantGasket'/(m+'.lean')).write_text(src)
        mods.append('ConantGasket/'+m)
    return mods

def main():
    if not __debug__:raise RuntimeError('Run with assertions.')
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--packages',type=Path,help='built, pinned .lake/packages for a fresh export and replay')
    p.add_argument('--full-imports',action='store_true',help='use intact upstream import Mathlib with a full cache')
    args=p.parse_args()
    def manifest(name,base):
        found=set()
        for l in (ROOT/name).read_text().splitlines():
            digest,f=l.split('  ',1)
            assert f not in found and sha(base/f)==digest,f
            found.add(f)
        return found
    manifest('SHA256SUMS.txt',ROOT)
    assert manifest('DEPENDENCIES.sha256',ROOT.parent)==set(sources())
    groups=[]
    allnames=[]
    for ns,g in GROUPS:
        ms=g.split()
        names=names_for(ns,ms)
        verify(ROOT/(ms[-1]+'.ext'),names)
        print(ms[-1],len(names),flush=True)
        groups.append((ms[-1],ms,names))
        allnames.extend(names)
    assert len(allnames)==len(set(allnames))
    lines=(ROOT/'axioms.txt').read_text().splitlines()
    assert len(lines)==len(allnames)
    assert set(l.split("'")[1] for l in lines)==set(allnames)
    assert all(l.endswith('depends on axioms: [propext, Classical.choice, Quot.sound]') or
               l.endswith('depends on axioms: [propext, Quot.sound]') or l.endswith('depends on axioms: [propext]') for l in lines)
    assert set(l.split()[-1] for l in (ROOT/'Scope.lean').read_text().splitlines()
        if l.startswith('#print axioms '))==set(allnames)
    print(len(allnames),'distinct roots. Stored receipts and dependencies verified.',flush=True)
    with tempfile.TemporaryDirectory(prefix='conant-r10-') as tmp:
        d=Path(tmp)
        run([sys.executable,'-B',ROOT/'generate.py'],cwd=d)
        for m in ('Digits','Coeffs','TauSquare'):
            assert (d/(m+'.lean')).read_bytes()==(ROOT/(m+'.lean')).read_bytes(),m
        print('Coefficient modules regenerated byte for byte.',flush=True)
        deps=stage(d,args.full_imports)
        if not args.packages:return
        pkg=args.packages.resolve()
        assert subprocess.check_output(['git','-C',pkg/'mathlib','rev-parse','HEAD'],text=True).strip()==PIN
        for m in ('lean-toolchain','Scope.lean','Statements.lean'):shutil.copy2(ROOT/m,d)
        for _,ms,_ in groups:
            for m in ms:shutil.copy2(ROOT/(m+'.lean'),d)
        os.chdir(d)
        prefix=Path(subprocess.check_output(['lean','--print-prefix'],text=True).strip())
        os.environ['PATH']=str(prefix/'bin')+os.pathsep+os.environ['PATH']
        os.environ['LEAN_PATH']=os.pathsep.join(map(str,[d,*sorted(pkg.glob('*/.lake/build/lib/lean'))]))
        assert 'version 4.37.0' in subprocess.check_output(['lean','--version'],text=True)
        def build(m):
            opts=['-DmaxHeartbeats=1500000'] if m.startswith('ConantGasket/') else ['-DwarningAsError=true']
            run(['lean','-M3200','-j1',*opts,'-o',m+'.olean',m+'.lean'])
        for m in deps:build(m)
        for g,ms,names in groups:
            for m in ms:build(m)
            out=d/(g+'.jsonl')
            log=d/(g+'.ext')
            with out.open('wb') as f:run(['leanexport',g,'--',*names],stdout=f)
            with log.open('wb') as f:
                try:run([sys.executable,ROOT.parent/'23-decay/kernels.py',out,sha(out),*names],stdout=f,stderr=subprocess.STDOUT)
                finally:print(log.read_text(),flush=True)
            verify(log,names,out)
            out.unlink()
        with (d/'axioms.txt').open('wb') as f:
            run(['lean','-M3200','-j1','-DwarningAsError=true','Scope.lean'],stdout=f)
        assert (d/'axioms.txt').read_bytes()==(ROOT/'axioms.txt').read_bytes()
        with (d/'statements.txt').open('wb') as f:
            run(['lean','-M3200','-j1','-DwarningAsError=true','Statements.lean'],stdout=f)
        print((d/'statements.txt').read_text(),flush=True)
        print('Fresh replay passed.',flush=True)

if __name__=='__main__':main()
