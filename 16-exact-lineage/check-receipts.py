"""Check the recorded build inputs, root coverage and named kernel exits.

This checks provenance and consistency. Use the two shell scripts to replay
proofs. If their local exports are present, verify those digests as well.
"""
from pathlib import Path
import hashlib
import re

def need(x, message):
    if not x: raise RuntimeError(message)

def digest(path):
    out = hashlib.sha256()
    with path.open('rb') as f:
        for bs in iter(lambda: f.read(1024 * 1024), b''):
            out.update(bs)
    return out.hexdigest()

def inspect(group, build_name, expected):
    build = Path('evidence',build_name).read_text()
    proof = Path('evidence',group+'.txt').read_text()
    need('replay passed' in build and 'checks passed' in build.replace('checker commands','checks'),build_name)
    inputs = re.findall(r'^([0-9a-f]{64}) +(.*)$',build+'\n'+proof,re.M)
    for sha, name in inputs:
        need(digest(Path(name)) == sha,'input digest '+name)
    names = Path(group+'.roots').read_text().splitlines()
    roots = set(names)
    need(len(roots)==len(names)==expected,'root count '+group)
    summary = re.search(r'^(\d+) theorem roots with proofs. Axioms (.*)$',proof,re.M)
    need(summary and int(summary[1])==expected,'export audit '+group)
    need(summary[2]=="['Classical.choice', 'Quot.sound', 'propext']",'axioms '+group)
    printed = set(proof[summary.end():].split('Checking leanchecker-paranoid')[0].strip().splitlines())
    need(printed==roots,'exported names '+group)
    for name in names:
        need(re.search("(?m)^'"+re.escape(name)+"' (depends on axioms|does not depend on any axioms)",proof),'axiom audit '+name)
    for tool in ['leanchecker-paranoid','lean4lean','nanoda_bin','con-leche','con-ron']:
        need(proof.count(tool+' exit 0\n')==1,tool)
    sha = re.search(r'^Export SHA256 (\w{64})$',proof,re.M)[1]
    stream = Path('.runs',group+'.jsonl')
    if stream.exists(): need(digest(stream)==sha,'proof export '+group)
    print(group,len(inputs),'input digests,',len(names),'roots, 5 successful checkers, export',sha)
    return roots

if __name__=='__main__':
    a=inspect('all','build.txt',138)
    b=inspect('peaks','peak-build.txt',147)
    need(not a.intersection(b),'overlap')
    required={'Atlas.'+n for n in ['combined','collapse','census','classMass','sink','treeRecord',
        'speed','leading','retained','liveRatio','forward','reverse','reverseAsymptotic',
        'forwardDot','packCorrect','wholeLaw','tailStrict','unimodal','globalPeak']}
    need(required <= (a|b),'missing headline declaration')
    print(len(a|b),'distinct roots')
