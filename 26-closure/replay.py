"""Audit stored Conant proof receipts or rebuild in a temporary directory.
Use python3 -B replay.py --packages /absolute/path/to/.lake/packages for fresh kernels.
"""
import ast,argparse,hashlib,os,re,shutil,subprocess as sp,sys,tempfile,importlib.util
from pathlib import Path
from verify import run,verify
if not __debug__: raise RuntimeError('Enable assertions')
here=Path(__file__).resolve().parent
base=here.parent
old=base/'24-origin'
rec=here/'receipts'
spec=importlib.util.spec_from_file_location('r10',old/'replay.py')
R=importlib.util.module_from_spec(spec)
spec.loader.exec_module(R)
kern=base/'23-decay'/'kernels.py'
groups={'Returns':'Pairing Peak Quotient Landing Count Return Bridge',
        'SeriesProof':'Bands Conjugacy Defect Cancellation Ten','Trees':'EscapeTest','MainProof':'Endpoints'}
sizes={'AllTen':162,'Grid':10,'Decoder':5,'Census':6,'Returns':50,'SeriesProof':28,'Trees':8,'MainProof':6}

def check_receipt(path,names):
    lines=path.read_text().splitlines()
    assert re.fullmatch(r'Export SHA256 [0-9a-f]{64}',lines[0])
    prefix=f'{len(names)} theorem roots with proofs. Axioms '
    assert lines[1].startswith(prefix)
    assert set(ast.literal_eval(lines[1][len(prefix):]))<={'Classical.choice','propext','Quot.sound'}
    assert lines[2:2+len(names)]==sorted(names)
    assert [l for l in lines if ' exit ' in l]==[t+' exit 0' for t in R.CHECKERS]
    assert lines[-1]=='con-ron exit 0'

def roots(group):
    report=(rec/(group+'.ext')).read_text().splitlines()
    n=sizes[group]
    assert report[1].startswith(str(n)+' theorem roots with proofs.')
    got=set(report[2:2+n])
    assert len(got)==n
    check_receipt(rec/(group+'.ext'),got)
    log={'Grid':'audit.txt','Decoder':'decoder-audit.txt'}.get(group,group+'.axioms.txt')
    text=(rec/log).read_text()
    assert set(re.findall("^'([^']+)' (?:depends|does)",text,re.M))==got,group
    if group in groups or group=='Census':
        names=set()
        for m in groups.get(group,'Census').split():
            source=(here/(m+'.lean')).read_text()
            ns,=re.findall(r'^namespace (\w+)',source,re.M)
            assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b',source)
            names.update(ns+'.'+n for n in re.findall(r'^theorem (\w+)',source,re.M))
        assert names==got
    return got

def audit():
    files=here/'SHA256SUMS.txt'
    assert len(files.read_text().splitlines())>=45
    manifest={line.split('  ',1)[1] for line in files.read_text().splitlines()}
    for path in list(here.glob('*.lean'))+list(here.glob('*.py'))+list(rec.glob('*')):
        assert str(path.relative_to(here)) in manifest,path
    for line in files.read_text().splitlines():
        sig,p=line.split('  ',1)
        assert R.sha(here/p)==sig,p
    rows=(rec/'inputs.git').read_text().splitlines()
    assert len(rows)==107
    for row in rows:
        sig,p=row.split('  ',1)
        data=(base/p).read_bytes()
        assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==sig,p
    allnames=set()
    for group in sizes:
        got=roots(group)
        assert not (got & allnames)
        allnames.update(got)
        print(group,len(got),'stored proof roots verified')
    assert len(allnames)==275
    for name in ('statements','axioms'):
        assert (rec/('AllTen.'+name+'.txt')).read_bytes()==(old/(name+'.txt')).read_bytes()
    print('107 input identities and 275 distinct named roots. Stored audit only.')

def replay_group(group,names):
    run(['leanchecker',group])
    o=Path(group+'.jsonl')
    with o.open('wb') as f:run(['leanexport',group,'--',*names],stdout=f)
    with open(group+'.ext','wb') as f:
        run([sys.executable,kern,o,R.sha(o),*names],stdout=f,stderr=sp.STDOUT)
    compare(group)

def compare(g):
    p=Path(g+'.ext')
    check_receipt(p,roots(g))
    print(g,p.read_text().splitlines()[0],flush=True)
    if p.read_text().splitlines()[0]!=(rec/p).read_text().splitlines()[0]:
        print('Export digest differs. Inspect toolchain and import environment.')
    Path(g+'.jsonl').unlink()

def fresh(packages,tmp,full):
    assert sp.check_output(['git','-C',packages/'mathlib','rev-parse','HEAD'],text=True).strip()==R.PIN
    d=tmp/'work'
    d.mkdir()
    mods=R.stage(d,full)
    for f in ('lean-toolchain','Scope.lean','Statements.lean'):shutil.copy2(old/f,d)
    for _,group in R.GROUPS:
        for m in group.split():
            shutil.copy2(old/(m+'.lean'),d)
            mods.append(m)
    assert len(mods)==56
    for f in here.glob('*.lean'):shutil.copy2(f,d)
    os.chdir(d)
    os.environ['LEAN_PATH']=os.pathsep.join(map(str,[d,*sorted(packages.glob('*/.lake/build/lib/lean'))]))
    prefix=Path(sp.check_output(['lean','--print-prefix'],text=True).strip())
    os.environ['PATH']=str(prefix/'bin')+os.pathsep+os.environ['PATH']
    run(['lean','--version'])
    def compile_module(m):
        flags=['-DmaxHeartbeats=1500000'] if m.startswith('ConantGasket/') else ['-DwarningAsError=true']
        run(['lean','-M3200','-j2',*flags,'-o',m+'.olean',m+'.lean'])
    for m in mods:compile_module(m)
    for m,file in [('Scope','axioms'),('Statements','statements')]:
        with open(file+'.txt','wb') as f:run(['lean','-j2','-DwarningAsError=true',m+'.lean'],stdout=f)
        assert Path(file+'.txt').read_bytes()==(old/(file+'.txt')).read_bytes()
    if args.check_modules: run(['leanchecker',*[m.replace('/','.') for m in mods]])
    compile_module('AllTen')
    names=[x.split("'")[1] for x in Path('axioms.txt').read_text().splitlines()]
    replay_group('AllTen',names)
    for g,group in groups.items():
        for m in group.split():compile_module(m)
        verify(g,group.split(),kern)
        compare(g)
        for label in ('statements','axioms'):
            a=Path(g+'.'+label+'.txt')
            assert a.read_bytes()==(rec/a).read_bytes()
    os.environ['LEAN_PATH']='.'
    for g in ('Grid','Decoder','Census'):
        if g!='Census':shutil.copy2(base/'25-grid'/(g+'.lean'),d)
        compile_module(g)
        names=re.findall(r"^'([^']+)' (?:depends|does)",(rec/({'Grid':'audit.txt','Decoder':'decoder-audit.txt'}.get(g,g+'.axioms.txt'))).read_text(),re.M)
        replay_group(g,names)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--packages',type=Path)
    parser.add_argument('--full-imports',action='store_true')
    parser.add_argument('--check-modules',action='store_true')
    args=parser.parse_args()
    audit()
    if args.packages:
        with tempfile.TemporaryDirectory(prefix='conant12-') as tmp:
            fresh(args.packages.resolve(),Path(tmp),args.full_imports)
        print('Fresh kernel checks passed.')
