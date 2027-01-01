"""R13. Default checks the recorded bundle only. --packages runs fresh checks."""
from pathlib import Path
import argparse, hashlib, importlib.util, os, re, shutil, subprocess as sp, sys, tempfile
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
here = Path(__file__).resolve().parent
base = here.parent
rec = here / 'receipts'
groups = {'Separation': 'Radius Leakage Modes Layer Kill Threshold',
          'Forced': 'Tracking', 'WindowProof': 'Attainment High JetWindow',
          'Exact': 'Realize RadicalLaw Rect RootMap SeriesBands Axes Identity Route'}
prior = 'Pairing Peak Quotient Landing Count Return Bridge Bands Conjugacy Defect Cancellation EscapeTest Endpoints'
kernel = base / '23-decay/kernels.py'

def module(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m

def audit():
    for line in (here/'SHA256SUMS.txt').read_text().splitlines():
        digest, path = line.split('  ', 1)
        assert hashlib.sha256((here/path).read_bytes()).hexdigest() == digest, path
    for line in (rec/'inputs.git').read_text().splitlines():
        oid, path = line.split('  ', 1)
        b = (base/path).read_bytes()
        assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest() == oid, path
    R = module('origin', base/'24-origin/replay.py')
    assert (here/'lean-toolchain').read_bytes() == (R.ROOT/'lean-toolchain').read_bytes()
    total = set()
    for g, mods in groups.items():
        names = []
        for m in mods.split():
            s = (here/(m+'.lean')).read_text()
            ns, = re.findall(r'^namespace (\w+)', s, re.M)
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', s), m
            names.extend(ns+'.'+n for n in re.findall(r'^theorem (\w+)', s, re.M))
        R.verify(rec/(g+'.ext'), names)
        assert len(set(names)) == len(names) and not total.intersection(names)
        total.update(names)
        a = (rec/(g+'.axioms.txt')).read_text().splitlines()
        assert len(a) == len(names)
        for name, row in zip(names, a):
            prefix = f"'{name}' depends on axioms: "
            assert row.startswith(prefix)
            assert row[len(prefix):] in ('[propext, Classical.choice, Quot.sound]',
                                        '[propext, Quot.sound]')
        st = (rec/(g+'.statements.txt')).read_text()
        assert re.findall(r'^(\w+\.\w+) ', st, re.M) == names
        print(g, len(names), 'stored roots')
    assert len(total) == 143
    return R

def fresh(R, packages, d):
    V = module('verify', base/'26-closure/verify.py')
    head = sp.check_output(['git','-C',packages/'mathlib','rev-parse','HEAD'],text=True).strip()
    assert head == R.PIN, head
    mods = R.stage(d, False)
    for _, group in R.GROUPS:
        for m in group.split():
            shutil.copy2(R.ROOT/(m+'.lean'), d)
            mods.append(m)
    assert len(mods) == 56
    for m in prior.split():
        shutil.copy2(base/'26-closure'/(m+'.lean'), d)
        mods.append(m)
    for f in here.glob('*.lean'):
        shutil.copy2(f, d)
    shutil.copy2(here/'lean-toolchain', d)
    os.chdir(d)
    os.environ['LEAN_PATH'] = os.pathsep.join(map(str,[d,*sorted(packages.glob('*/.lake/build/lib/lean'))]))
    prefix = Path(sp.check_output(['lean','--print-prefix'],text=True).strip())
    os.environ['PATH'] = str(prefix/'bin')+os.pathsep+os.environ['PATH']
    assert 'version 4.37.0,' in sp.check_output(['lean','--version'],text=True)
    def build(m):
        flag = '-DmaxHeartbeats=1500000' if '/' in m else '-DwarningAsError=true'
        V.run(['lean','-j2','-M4200',flag,'-o',m+'.olean',m+'.lean'])
    for m in mods:
        build(m)
    for g, group in groups.items():
        for m in group.split():
            build(m)
        V.verify(g,group.split(),kernel)
        for suffix in ('.axioms.txt','.statements.txt'):
            assert Path(g+suffix).read_bytes() == (rec/(g+suffix)).read_bytes()
        lines = (rec/(g+'.ext')).read_text().splitlines()
        count = int(lines[1].split()[0])
        R.verify(Path(g+'.ext'), lines[2:2+count], Path(g+'.jsonl'))

if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--packages',type=Path)
    args = ap.parse_args()
    R = audit()
    if args.packages:
        with tempfile.TemporaryDirectory(prefix='conant13-') as t:
            fresh(R,args.packages.resolve(),Path(t))
        print('Fresh checkers passed')
