"""Rebuild the 902da03 cut modules and verify all new theorem roots in a fresh folder."""
from pathlib import Path
import hashlib, os, re, shutil, subprocess, sys, tempfile

ROOT = Path(__file__).resolve().parent
BASE = "Entries CutRoot CutSeries CutTau CutEquation CutOperators CutLink CutShift CutTransfer".split()
NEW = "Precision CutDependence CutMatrices CutNorm CutCells CutPrice CutLine OddLift OddReset OddMix OddCriterion OddCells UnequalRule UnequalSums UnequalZ".split()
OUT = Path(sys.argv[1] if len(sys.argv) > 1 else "recheck-steps12").resolve()
OUT.mkdir(exist_ok=False)
if not __debug__:
    raise RuntimeError("Run with assertions enabled")

def digest(f):
    with f.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()

def line(s):
    print(s, flush=True)
    with (OUT/'build.txt').open('a') as dest:
        print(s, file=dest)

with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    os.environ['LEAN_PATH'] = str(work) + os.pathsep + os.environ.get('LEAN_PATH','')
    os.chdir(work)
    shutil.copy2(ROOT/'lean-toolchain',work)
    version = subprocess.check_output(['lean','--version'],text=True).strip()
    line(version)
    assert 'version 4.37.0,' in version
    for l in (ROOT/'base-902da03.sha256').read_text().splitlines():
        hashed, fname = l.split()
        assert digest(ROOT/fname) == hashed, fname
    line('All nine 46-all-cuts sources match SHA256SUMS.txt at 902da03.')
    bindir = Path(subprocess.check_output(['lean','--print-prefix'],text=True).strip())/'bin'
    bins = 'lean leanexport leanchecker-paranoid lean4lean nanoda_bin con-leche con-ron'.split()
    (OUT/'tools.sha256').write_text(''.join(f'{digest(bindir/bin)}  {bin}\n' for bin in bins))
    names = []
    hashes = []
    for m in BASE + NEW:
        f = Path(m+'.lean')
        shutil.copy2(ROOT/f,work)
        hashes.append(f'{digest(f)}  {f}\n')
        if m in NEW:
            s = f.read_text()
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s)
            ns = re.search(r'^namespace (\w+)',s,re.M)[1]
            roots = re.findall(r'^(?:@\[simp\] )?theorem ([\w.]+)',s,re.M)
            assert roots and len(roots)==len(re.findall(r'^(?:@\[simp\] )?(?:theorem|lemma) ',s,re.M))
            names.extend(ns+'.'+n for n in roots)
        cmd = ['lean','-j3','-DwarningAsError=true','-o',m+'.olean',str(f)]
        line(' '.join(cmd))
        subprocess.run(cmd,check=True)
    assert len(set(names))==len(names)
    (OUT/'sources.sha256').write_text(''.join(hashes))
    audit = Path('AuditSteps12.lean')
    audit.write_text(''.join('import '+m+'\n' for m in NEW)+'\n'.join('#print axioms '+n for n in names)+'\n')
    shutil.copy2(audit,OUT)
    with (OUT/'axioms.txt').open('w') as f:
        subprocess.run(['lean','-DwarningAsError=true','-o','AuditSteps12.olean',str(audit)],stdout=f,check=True)
    rows = (OUT/'axioms.txt').read_text().splitlines()
    assert len(rows)==len(names)
    for n,l in zip(names,rows):
        if l=="'"+n+"' does not depend on any axioms":
            continue
        assert l.startswith("'"+n+"' depends on axioms: ") and set(l.split('[')[1][:-1].split(', '))<={'propext','Quot.sound','Classical.choice'},l
    line(f'{len(names)} theorem roots passed the axiom audit.')
    with open('proof.jsonl','wb') as f:
        subprocess.run([bindir/'leanexport','AuditSteps12','--',*names],stdout=f,check=True)
    sha = digest(Path('proof.jsonl'))
    line('Export SHA256 '+sha)
    with (OUT/'checkers.txt').open('w') as f:
        subprocess.run([sys.executable,'-I',ROOT/'check-steps12.py','proof.jsonl',sha,*names],stdout=f,stderr=subprocess.STDOUT,check=True)
    line('All five checkers exited 0.')
