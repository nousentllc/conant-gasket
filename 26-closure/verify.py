from pathlib import Path
import hashlib,re,subprocess as sp,sys,os
def run(args,**kw):
    sp.run(args,check=True,**kw)
def verify(group,ms,kernel):
    names=[]
    for m in ms:
        s=Path(m+'.lean').read_text()
        ns=re.findall(r'^namespace (\w+)',s,re.M)
        assert len(ns)==1 and not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s)
        names.extend(ns[0]+'.'+n for n in re.findall(r'^theorem (\w+)',s,re.M))
    assert len(names)==len(set(names))
    Path(group+'.lean').write_text(''.join('import '+m+'\n' for m in ms))
    run(['lean','-j2','-DwarningAsError=true','-o',group+'.olean',group+'.lean'])
    run(['leanchecker',*ms])
    print('Standard replay',group,'passed',len(names),'roots',flush=True)
    for label,cmd in [('statements','#check '),('axioms','#print axioms ')]:
        f=Path(group+'Audit.lean')
        f.write_text('import '+group+'\n'+''.join(cmd+n+'\n' for n in names))
        with open(group+'.'+label+'.txt','wb') as o:run(['lean','-j2','-DwarningAsError=true',f.name],stdout=o)
    x=Path(group+'.jsonl')
    with x.open('wb') as f:run(['leanexport',group,'--',*names],stdout=f)
    with x.open('rb') as f:sha=hashlib.file_digest(f,'sha256').hexdigest()
    with open(group+'.ext','wb') as f:run([sys.executable,str(kernel),x.name,sha,*names],stdout=f,stderr=sp.STDOUT)
    print(group,'passed',flush=True)
