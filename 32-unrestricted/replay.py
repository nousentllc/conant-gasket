"""Audit the receipts, compare pinned sources, or rebuild all project modules."""
from pathlib import Path
import argparse, hashlib, importlib.util, os, re, shutil, subprocess as sp, tempfile

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
here=Path(__file__).resolve().parent
base=here.parent
rec=here/"receipts"
groups={"Unrestricted":"Rescue LightWord AllSeries","ScaleBound":"Absolute Shelter Safety","Pumping":"FinitePen","Checkpoints":"InkSize PartitionLaw TailBlock","Quantitative":"Modulus AreaRate","ExplicitEscape":"EscapeFloor","Towers":"Tower"}
counts=dict(Unrestricted=22, ScaleBound=21, Pumping=6, Checkpoints=24, Quantitative=16,ExplicitEscape=4,Towers=4)
spec=importlib.util.spec_from_file_location("area",base/"30-area-review/replay.py")
area=importlib.util.module_from_spec(spec)
spec.loader.exec_module(area)
pens="Tally Fill Graft PrimePower".split()

def digest(p):
    with p.open('rb') as f:
        return hashlib.file_digest(f,"sha256").hexdigest()

def integrated_roots():
    return area.roots((here/"compat/JetClosure.lean").read_bytes()) + sum(
        [area.roots((here/(m+".lean")).read_bytes()) for m in ("AllSeries","AreaRate")],[])

def roots(g):
    return sum([area.roots((here/(m+".lean")).read_bytes()) for m in groups[g].split()],[])

def audit():
    manifest=area.hashes(here/"SHA256SUMS.txt")
    modules={m for ms in groups.values() for m in ms.split()}
    assert modules=={p.stem for p in here.glob("*.lean")} and len(modules)==14
    needed={"README.md","lean-toolchain","replay.py","receipts/standard.log",
            "receipts/inputs.sha256","receipts/tools.sha256"}
    needed.add("compat/JetClosure.lean")
    needed.update(m+".lean" for m in modules)
    needed.update("receipts/"+g+s for g in [*groups,"Integrated"] for s in (".ext",".axioms.txt",".statements.txt"))
    assert needed==set(manifest)
    for name,h in manifest.items():
        assert digest(here/name)==h,name
    for name,h in area.hashes(rec/"inputs.sha256").items():
        assert digest(base/name)==h,name
    R,parent,_=area.audit()
    assert (here/"lean-toolchain").read_bytes()==(area.here/"lean-toolchain").read_bytes()
    seen=set()
    for g in [*groups,"Integrated"]:
        if g=="Integrated":
            ns=integrated_roots()
            assert ns[0]=="Jet.heavy" and set(ns[1:])<=seen and len(ns)==len(set(ns))==17
        else:
            ns=roots(g)
            assert len(ns)==len(set(ns))==counts[g] and not seen.intersection(ns)
            seen.update(ns)
        R.verify(rec/(g+".ext"),ns)
        st=(rec/(g+".statements.txt")).read_text()
        assert re.findall(r"^((?:Jet|Rescue|FloorBound|Ladder)\.\w+)(?: |\n)",st,re.M)==ns,g
        rows=(rec/(g+".axioms.txt")).read_text().splitlines()
        assert len(rows)==len(ns)
        for n,row in zip(ns,rows):
            assert row in (f"'{n}' depends on axioms: [propext, Classical.choice, Quot.sound]",
                           f"'{n}' depends on axioms: [propext, Quot.sound]",
                           f"'{n}' depends on axioms: [propext]",
                           f"'{n}' does not depend on any axioms"),row
        log=(rec/"standard.log").read_text().splitlines()
        assert f"Standard replay {g} passed {len(ns)} roots" in log and g+" passed" in log
        print(g,len(ns),"receipts checked")
    assert len(seen)==97
    assert {"Ladder.towerIndex","FloorBound.quantitative813","Rescue.lemma817","Rescue.lightWord","FloorBound.save","Ladder.shortcut",
            "Ladder.repeated","Ladder.shrink","Ladder.geometric","Ladder.areaRate",
            "Ladder.gridRate","Ladder.closedRate","Ladder.crossLevel"}<=seen
    return R,parent

def stage(R,parent,other,tmp,alt=False):
    mods=R.stage(tmp,False)
    def take(folder,ms):
        for m in ms:
            shutil.copy2(folder/(m+".lean"),tmp)
            mods.append(m)
    for _,g in R.GROUPS:take(R.ROOT,g.split())
    take(base/"26-closure",parent.prior.split())
    for group in parent.groups.values():take(parent.here,group.split())
    assert len(mods)==87
    if alt:
        for m in "LocalJet StepRows Follow Closed Area".split():
            (tmp/(m+".lean")).write_bytes(other[m])
            mods.append(m)
        take(here/"compat",["JetClosure"])
    else:
        for group in area.jets.groups.values():take(area.jets.here,group)
        assert len(mods)==98
        (tmp/"Area.lean").write_bytes(area.alternate(other["Area"]))
        mods.append("Area")
    for m in pens:
        name="ConantGasket/"+m
        (tmp/(name+".lean")).write_bytes((b"import Mathlib\n" if m in ("Tally","PrimePower") else b"")+other[m])
        mods.append(name)
    for ms in groups.values():take(here,ms.split())
    assert len(mods)==len(set(mods))==(111 if alt else 117) and not set(groups).intersection(mods)
    shutil.copy2(here/"lean-toolchain",tmp)
    return mods

def fresh(R,parent,mods,packages,tmp,alt=False):
    V=area.jets.load("verify",base/"26-closure/verify.py")
    assert sp.check_output(["git","-C",packages/"mathlib","rev-parse","HEAD"],text=True).strip()==R.PIN
    os.chdir(tmp)
    libs=sorted(packages.glob("*/.lake/build/lib/lean"))
    os.environ["LEAN_PATH"]=os.pathsep.join(map(str,[tmp,*libs]))
    prefix=Path(sp.check_output(["lean","--print-prefix"],text=True).strip())
    os.environ["PATH"]=str(prefix/"bin")+os.pathsep+os.environ["PATH"]
    assert "version 4.37.0," in sp.check_output(["lean","--version"],text=True)
    for m in mods:
        flag="-DmaxHeartbeats=1500000" if "/" in m else "-DwarningAsError=true"
        V.run(["lean","-j2","-M12000",flag,"-o",m+".olean",m+".lean"])
    if alt:
        V.run(["leanchecker","EscapeFloor"])
        V.run(["leanchecker","Tower"])
    chosen={"Integrated":"JetClosure AllSeries AreaRate"} if alt else groups
    for g,ms in chosen.items():
        V.verify(g,ms.split(),parent.kernel)
        R.verify(Path(g+".ext"),integrated_roots() if alt else roots(g),Path(g+".jsonl"))
        for ext in (".axioms.txt",".statements.txt"):
            assert (rec/(g+ext)).read_bytes()==Path(g+ext).read_bytes()
        assert (rec/(g+".ext")).read_text().splitlines()[0]==Path(g+".ext").read_text().splitlines()[0]
        Path(g+".jsonl").unlink()

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--claude-tree",type=Path,help="pinned conant-gasket integration checkout")
    parser.add_argument("--packages",type=Path,help="directory containing built Mathlib and dependencies")
    parser.add_argument("--integration",action="store_true",help="use original Claude modules and verify the integration export")
    parser.add_argument("--sources",action="store_true",help="also reconstruct staged inputs from Git")
    args=parser.parse_args()
    R,parent=audit()
    if args.sources or args.claude_tree or args.packages or args.integration:
        other=area.read_other(args.claude_tree)
        with tempfile.TemporaryDirectory(prefix="conant16-") as d:
            tmp=Path(d).resolve()
            mods=stage(R,parent,other,tmp,args.integration)
            print(len(mods),"modules staged")
            if args.packages:
                fresh(R,parent,mods,args.packages.resolve(),tmp,args.integration)
                print("Fresh replay passed")
