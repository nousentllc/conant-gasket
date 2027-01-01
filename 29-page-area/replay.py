"""Theorem 8.10 in Lean. Default audits the stored receipts. --packages rebuilds everything and runs all checkers."""
from pathlib import Path
import argparse, hashlib, importlib.util, os, re, shutil, subprocess as sp, sys, tempfile
if not __debug__:
    raise RuntimeError('Run with assertions enabled')
here = Path(__file__).resolve().parent
base = here.parent
rec = here/'receipts'
groups = {'Theorem810': 'LocalJet StepRows Follow Closed Area', 'Guard': 'Sanity'}
# Only the guards use these. They are the classification and the existence of bubbles.
pens = 'Tally Fill Graft PrimePower Order2 TwoAdic EightTables Classification Eight Dichotomy Exists'
cg = base/'2-lean/ConantGasket/ConantGasket'

def module(name, path):
    s = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m

def names(g):
    out = []
    for m in groups[g].split():
        s = (here/(m+'.lean')).read_text()
        ns, = re.findall(r'^namespace (\w+)', s, re.M)
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b', s), m
        out.extend(ns+'.'+n for n in re.findall(r'^theorem (\w+)', s, re.M))
    assert len(out) == len(set(out))
    return out

def audit(R):
    for line in (here/'SHA256SUMS.txt').read_text().splitlines():
        digest, path = line.split('  ', 1)
        assert hashlib.sha256((here/path).read_bytes()).hexdigest() == digest, path
    for g in groups:
        R.verify(rec/(g+'.ext'), names(g))
        for row in (rec/(g+'.axioms.txt')).read_text().splitlines():
            used = re.search(r'depends on axioms: \[(.*)\]$', row)
            assert used is None or set(used[1].split(', ')) <= {'propext', 'Classical.choice', 'Quot.sound'}, row
        print(g, len(names(g)), 'stored roots')

def source(m):
    p = cg/(m+'.lean')
    return p if p.exists() else here/(m+'.lean')

def fresh(R, packages, d):
    V = module('verify', base/'26-closure/verify.py')
    plain = V.run
    def run(cmd, **kw):
        # One module at a time keeps the standard replay near 3 GB.
        for c in ([[cmd[0], m] for m in cmd[1:]] if cmd[0] == 'leanchecker' else [cmd]):
            plain(c, **kw)
    V.run = run
    head = sp.check_output(['git','-C',packages/'mathlib','rev-parse','HEAD'],text=True).strip()
    assert head == R.PIN, head
    mods = R.stage(d, False)
    def take(folder, ms):
        for m in ms:
            shutil.copy2(base/folder/(m+'.lean'), d)
            mods.append(m)
    for _, g in R.GROUPS:
        take('24-origin', g.split())
    N = module('r13', base/'27-identity/replay.py')
    take('26-closure', N.prior.split())
    for g in N.groups.values():
        take('27-identity', g.split())
    for m in pens.split():
        s = source(m).read_text()
        # Rule.lean is staged with narrow imports, so these two need the full library.
        (d/'ConantGasket'/(m+'.lean')).write_text(('import Mathlib\n' if m in ('Tally','PrimePower') else '')+s)
        mods.append('ConantGasket/'+m)
    for g in groups.values():
        take('29-page-area', g.split())
    shutil.copy2(here/'lean-toolchain', d)
    os.chdir(d)
    os.environ['LEAN_PATH'] = os.pathsep.join(map(str,[d,*sorted(packages.glob('*/.lake/build/lib/lean'))]))
    prefix = Path(sp.check_output(['lean','--print-prefix'],text=True).strip())
    os.environ['PATH'] = str(prefix/'bin')+os.pathsep+os.environ['PATH']
    assert 'version 4.37.0,' in sp.check_output(['lean','--version'],text=True)
    # A receipt group must not reuse a module name, since verify.py writes <group>.lean.
    assert not set(groups) & set(mods)
    done = set()
    def build(m):
        if m in done:
            return
        for x in re.findall(r'^import (\S+)', (d/(m+'.lean')).read_text(), re.M):
            if x.replace('.','/') in mods:
                build(x.replace('.','/'))
        flag = '-DmaxHeartbeats=1500000' if '/' in m else '-DwarningAsError=true'
        V.run(['lean','-j2','-M12000',flag,'-o',m+'.olean',m+'.lean'], stdout=sp.DEVNULL if '/' in m else None)
        done.add(m)
    for m in mods:
        build(m)
    print(len(done), 'modules built', flush=True)
    for g, ms in groups.items():
        V.verify(g, ms.split(), base/'23-decay/kernels.py')
        R.verify(Path(g+'.ext'), names(g), Path(g+'.jsonl'))
        Path(g+'.jsonl').unlink()
        for suffix in ('.ext','.axioms.txt','.statements.txt'):
            if args.record:
                shutil.copy2(g+suffix, rec)

if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--packages', type=Path)
    ap.add_argument('--record', action='store_true', help='store the receipts of this run')
    args = ap.parse_args()
    R = module('origin', base/'24-origin/replay.py')
    if args.packages:
        with tempfile.TemporaryDirectory(prefix='conant28-') as t:
            fresh(R, args.packages.resolve(), Path(t).resolve())
        print('Fresh checkers passed')
    if not args.record:
        audit(R)
