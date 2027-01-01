"""Audit saved evidence or reproduce both routes in disjoint project directories."""
from pathlib import Path
import argparse, hashlib, importlib.util, os, re, shutil, subprocess as sp, tempfile

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled")
here = Path(__file__).resolve().parent
base = here.parent
rec = here / "receipts"
CLAUDE = "de6ecaeaf66af736c26f3d6381f5ec664be3ffef"
groups = {"DepthReview":"Nesting DepthLimit", "JointArea":"Area PlaneCutoff",
          "Theorem810":"LocalJet StepRows Follow Closed Area", "Guard":"Sanity",
          "ClaudeDepth":"Nesting DepthLimit"}
pens = "Tally Fill Graft PrimePower Order2 TwoAdic EightTables Classification Eight Dichotomy Exists".split()
spec = importlib.util.spec_from_file_location("jets",base/"28-jet-estimate/replay.py")
jets = importlib.util.module_from_spec(spec)
spec.loader.exec_module(jets)

def sha(b):
    return hashlib.sha256(b).hexdigest()

def hashes(p):
    result={}
    for line in p.read_text().splitlines():
        digest,name=line.split("  ",1)
        assert name not in result and re.fullmatch(r'[0-9a-f]{64}',digest)
        result[name]=digest
    return result

def read_other(tree):
    data={}
    for name,digest in hashes(rec/"claude.sha256").items():
        if tree:
            b=(tree/name).read_bytes()
        else:
            b=sp.check_output(["git","-C",str(here),"show",CLAUDE+":conant-gasket/"+name])
        assert sha(b)==digest,name
        data[Path(name).stem]=b
    return data

def alternate(b):
    assert b.startswith(b"import Closed\n")
    result=b.replace(b"import Closed\n",b"import JetClosure\n",1)
    assert sha(result)==(rec/"alternate.sha256").read_text().split()[0]
    return result

def local_source(m):
    return (here/(m+".lean")).read_bytes()

def depth_on_closed():
    b=local_source("DepthLimit")
    assert b.startswith(b"import JetClosure\n") and b.count(b"Jet.addressLimit")==2
    return b.replace(b"import JetClosure\n",b"import Closed\n",1).replace(b"Jet.addressLimit",b"Jet.decay")

def roots(b):
    src=b.decode()
    ns,=re.findall(r"^namespace (\w+)",src,re.M)
    assert not re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b",src)
    return [ns+"."+n for n in re.findall(r"^theorem (\w+)",src,re.M)]

def audit(other=None):
    manifest=hashes(here/"SHA256SUMS.txt")
    assert {"replay.py","README.md","lean-toolchain","receipts/standard.log","receipts/tools.sha256",
            "receipts/claude-exports.sha256","receipts/Cross.log","receipts/dependencies.log",
            "receipts/inputs.sha256","receipts/claude.sha256","receipts/alternate.sha256"}<=manifest.keys()
    for name,digest in manifest.items():
        assert sha((here/name).read_bytes())==digest,name
    for name,digest in hashes(rec/"inputs.sha256").items():
        assert sha((base/name).read_bytes())==digest,name
    R,parent,_=jets.audit()
    assert (here/"lean-toolchain").read_bytes()==(jets.here/"lean-toolchain").read_bytes()
    local={"Nesting","DepthLimit","PlaneCutoff"}
    assert {p.stem for p in here.glob("*.lean")}==local
    assert all(m+".lean" in manifest for m in local)
    names={}
    for g,mods in groups.items():
        for ext in (".ext",".axioms.txt",".statements.txt"):
            assert "receipts/"+g+ext in manifest
        statements=(rec/(g+".statements.txt")).read_text()
        ns=re.findall(r"^((?:Cutoff|Share|Jet)\.\w+)(?: |\n)",statements,re.M)
        assert len(ns)==len(set(ns))==dict(DepthReview=9,JointArea=27,Theorem810=117,Guard=3,ClaudeDepth=9)[g]
        if other is not None:
            expected=[]
            for m in mods.split():
                src=local_source(m) if m in local else other[m]
                if g=="JointArea" and m=="Area":
                    src=alternate(src)
                if g=="ClaudeDepth" and m=="DepthLimit":
                    src=depth_on_closed()
                expected+=roots(src)
            assert ns==expected,g
        else:
            assert [n for n in ns if n.startswith("Cutoff.")]==[
                n for m in mods.split() if m in local for n in roots(local_source(m))]
        names[g]=ns
        R.verify(rec/(g+".ext"),ns)
        lines=(rec/(g+".axioms.txt")).read_text().splitlines()
        assert len(lines)==len(ns)
        for n,line in zip(ns,lines):
            assert line in (f"'{n}' depends on axioms: [propext, Classical.choice, Quot.sound]",
                            f"'{n}' depends on axioms: [propext, Quot.sound]",
                            f"'{n}' depends on axioms: [propext, Classical.choice]",
                            f"'{n}' depends on axioms: [propext]",
                            f"'{n}' does not depend on any axioms"),line
        log=(rec/"standard.log").read_text().splitlines()
        assert f"Standard replay {g} passed {len(ns)} roots" in log and g+" passed" in log
        print(g,len(ns),"verified receipts")
    assert len(set(n for ns in names.values() for n in ns if n.startswith("Cutoff.")))==21
    assert {"Cutoff.theorem810","Cutoff.noLaterBubble","Share.vanish"}<=set(names["JointArea"])
    assert "Share.vanish" in names["Theorem810"]
    assert set(names["JointArea"]) & set(names["Theorem810"])=={n for n in names["JointArea"] if n.startswith("Share.")}
    for g in ("Theorem810","Guard"):
        assert (rec/(g+".ext")).read_text().splitlines()[0].split()[-1]==hashes(rec/"claude-exports.sha256")[g+".jsonl"]
    assert names["ClaudeDepth"]==names["DepthReview"]
    for ext in (".axioms.txt",".statements.txt"):
        assert (rec/("ClaudeDepth"+ext)).read_bytes()==(rec/("DepthReview"+ext)).read_bytes()
        assert (rec/("Theorem810"+ext)).read_bytes().endswith(
            (rec/("JointArea"+ext)).read_bytes().split(b"Cutoff.nested ",1)[0].split(b"'Cutoff.nested'",1)[0])
    return R,parent,names

def fresh(R,parent,names,other,packages,tmp):
    V=jets.load("verify",base/"26-closure/verify.py")
    assert sp.check_output(["git","-C",packages/"mathlib","rev-parse","HEAD"],text=True).strip()==R.PIN
    mods=R.stage(tmp,False)
    def stage(folder,ms):
        for m in ms:
            shutil.copy2(folder/(m+".lean"),tmp)
            mods.append(m)
    for _,g in R.GROUPS:
        stage(R.ROOT,g.split())
    stage(base/"26-closure",parent.prior.split())
    for group in parent.groups.values():
        stage(parent.here,group.split())
    assert len(mods)==87
    shutil.copy2(here/"lean-toolchain",tmp)
    libs=sorted(packages.glob("*/.lake/build/lib/lean"))
    def enter(d):
        os.chdir(d)
        os.environ["LEAN_PATH"]=os.pathsep.join(map(str,[d,*libs]))
    enter(tmp)
    prefix=Path(sp.check_output(["lean","--print-prefix"],text=True).strip())
    os.environ["PATH"]=str(prefix/"bin")+os.pathsep+os.environ["PATH"]
    assert "version 4.37.0," in sp.check_output(["lean","--version"],text=True)
    def build(m):
        flag="-DmaxHeartbeats=1500000" if "/" in m else "-DwarningAsError=true"
        V.run(["lean","-j2","-M12000",flag,"-o",m+".olean",m+".lean"])
    def replay(g):
        for m in groups[g].split():
            src=local_source(m) if m in ("Nesting","DepthLimit","PlaneCutoff") else other[m]
            if g=="JointArea" and m=="Area":
                src=alternate(src)
            if g=="ClaudeDepth" and m=="DepthLimit":
                src=depth_on_closed()
            Path(m+".lean").write_bytes(src)
            build(m)
        V.verify(g,groups[g].split(),parent.kernel)
        R.verify(Path(g+".ext"),names[g],Path(g+".jsonl"))
        assert Path(g+".ext").read_text().splitlines()[0]==(rec/(g+".ext")).read_text().splitlines()[0]
        Path(g+".jsonl").unlink()
        for ext in (".axioms.txt",".statements.txt"):
            assert (rec/(g+ext)).read_bytes()==Path(g+ext).read_bytes()
    for m in mods:
        build(m)
    separate=tmp.parent/"claude"
    shutil.copytree(tmp,separate)
    for ms in jets.groups.values():
        stage(jets.here,ms)
        for m in ms:
            build(m)
    replay("DepthReview")
    replay("JointArea")
    enter(separate)
    replay("Theorem810")
    replay("ClaudeDepth")
    Path("PlaneCutoff.lean").write_bytes(local_source("PlaneCutoff"))
    build("PlaneCutoff")
    V.run(["leanchecker","Nesting","PlaneCutoff"])
    for m in pens:
        mod="ConantGasket/"+m
        Path(mod+".lean").write_bytes((b"import Mathlib\n" if m in ("Tally","PrimePower") else b"")+other[m])
        build(mod)
    replay("Guard")

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--packages",type=Path)
    parser.add_argument("--claude-tree",type=Path,help="conant-gasket directory of the integration checkout")
    parser.add_argument("--sources",action="store_true",help="verify pinned Git sources as well")
    args=parser.parse_args()
    other=read_other(args.claude_tree) if args.packages or args.claude_tree or args.sources else None
    audited=audit(other)
    if args.packages:
        with tempfile.TemporaryDirectory(prefix="conant15-") as d:
            tmp=Path(d)/"joint"
            tmp.mkdir()
            fresh(*audited,other,args.packages.resolve(),tmp)
        print("Fresh replay passed")
