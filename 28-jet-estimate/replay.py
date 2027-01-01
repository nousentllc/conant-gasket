"""Audit R14 and parent inputs. Pass --packages for a clean project build and six replays."""
from pathlib import Path
import argparse, hashlib, importlib.util, os, re, shutil, subprocess as sp, tempfile

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled")
here = Path(__file__).resolve().parent
base = here.parent
rec = here / "receipts"
groups = {"JetLocal": "JetBand JetIdeal JetCol0 JetCol1 JetRow0 JetRow1 JetConv".split(),
          "JetResult": "JetTransport JetMatrix JetPath JetClosure".split()}

def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod

def audit():
    manifest = {}
    for row in (here / "SHA256SUMS.txt").read_text().splitlines():
        sha, name = row.split("  ", 1)
        assert name not in manifest and hashlib.sha256((here / name).read_bytes()).hexdigest() == sha, name
        manifest[name] = sha
    for g in groups:
        for ext in (".ext", ".axioms.txt", ".statements.txt"):
            assert "receipts/" + g + ext in manifest
    assert all(f in manifest for f in ("replay.py", "lean-toolchain", "receipts/inputs.git",
                                        "receipts/tools.sha256", "receipts/standard.log"))
    paths = set()
    for line in (rec / "inputs.git").read_text().splitlines():
        oid, name = line.split("  ", 1)
        data = (base / name).read_bytes()
        assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest() == oid,name
        paths.add(name)
    parent = load("identity",base / "27-identity/replay.py")
    R = parent.audit()
    assert (here / "lean-toolchain").read_bytes() == (parent.here / "lean-toolchain").read_bytes()
    assert {"27-identity/"+m+".lean" for block in parent.groups.values()
            for m in block.split()} <= paths
    assert {p.stem for p in here.glob("*.lean")} == set(sum(groups.values(), []))
    names = {}
    seen = set()
    for g, ms in groups.items():
        names[g] = []
        for m in ms:
            assert m+".lean" in manifest
            s = (here / (m+".lean")).read_text()
            assert re.findall(r"^namespace (\w+)",s,re.M) == ["Jet"]
            assert not re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b",s)
            names[g].extend("Jet."+n for n in re.findall(r"^theorem (\w+)",s,re.M))
        ns = names[g]
        assert len(ns)==len(set(ns)) and not seen.intersection(ns)
        seen.update(ns)
        R.verify(rec / (g+".ext"), ns)
        statements = (rec/(g+".statements.txt")).read_text()
        assert re.findall(r"^(Jet\.\w+) ",statements,re.M)==ns
        rows = (rec/(g+".axioms.txt")).read_text().splitlines()
        assert len(rows)==len(ns)
        for n,row in zip(ns,rows):
            assert row in (f"'{n}' does not depend on any axioms",
                           f"'{n}' depends on axioms: [propext]",
                           f"'{n}' depends on axioms: [propext, Classical.choice, Quot.sound]"),row
        assert f"Standard replay {g} passed {len(ns)} roots" in (rec/"standard.log").read_text().splitlines()
        print(g,len(ns),"verified receipts")
    assert len(seen)==73 and {"Jet.estimate","Jet.fullError","Jet.radius26","Jet.addressLimit"} <= seen
    return R,parent,names

def fresh(R,parent,names,packages,tmp):
    V = load("check",base/"26-closure/verify.py")
    assert sp.check_output(["git","-C",packages/"mathlib","rev-parse","HEAD"],text=True).strip()==R.PIN
    modules = R.stage(tmp,False)
    def stage(folder,ms):
        for m in ms:
            shutil.copy2(folder/(m+".lean"),tmp)
            modules.append(m)
    for _,g in R.GROUPS:
        stage(R.ROOT,g.split())
    stage(base/"26-closure",parent.prior.split())
    for group in parent.groups.values():
        stage(parent.here,group.split())
    assert len(modules)==87
    shutil.copy2(here/"lean-toolchain",tmp)
    os.chdir(tmp)
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str,[tmp,*sorted(packages.glob("*/.lake/build/lib/lean"))]))
    prefix=Path(sp.check_output(["lean","--print-prefix"],text=True).strip())
    os.environ["PATH"]=str(prefix/"bin")+os.pathsep+os.environ["PATH"]
    assert "version 4.37.0," in sp.check_output(["lean","--version"],text=True)
    def build(m):
        flag="-DmaxHeartbeats=1500000" if "/" in m else "-DwarningAsError=true"
        V.run(["lean","-j2","-M4200",flag,"-o",m+".olean",m+".lean"])
    for m in modules:
        build(m)
    for g,ms in groups.items():
        for m in ms:
            shutil.copy2(here/(m+".lean"),tmp)
            build(m)
        V.verify(g,ms,parent.kernel)
        R.verify(tmp/(g+".ext"), names[g], tmp/(g+".jsonl"))
        for ext in (".axioms.txt",".statements.txt"):
            assert (rec/(g+ext)).read_bytes()==(tmp/(g+ext)).read_bytes()

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--packages",type=Path)
    args=parser.parse_args()
    audited=audit()
    if args.packages:
        with tempfile.TemporaryDirectory(prefix="conant14-") as d:
            fresh(*audited,args.packages.resolve(),Path(d))
        print("Fresh replay passed")
