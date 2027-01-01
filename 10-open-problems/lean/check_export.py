"""Audit Lean export 3.1 root coverage, then run the other three external checkers."""
from pathlib import Path
import hashlib, json, subprocess, sys, tempfile
if not __debug__:raise ValueError("Run with assertions enabled.")
file=Path(sys.argv[1])
expected=sys.argv[2].strip()
if len(sys.argv)>3:
    required=set(sys.argv[3:])
else:
    required={"ConantLift.quaternion","ConantLift.reflectionTop","ConantLift.rotationTop","CyclicCorner.exposed"}
def digest():
    with file.open("rb") as f:
        h=hashlib.sha256()
        for data in iter(lambda:f.read(1024*1024),b""):h.update(data)
        return h.hexdigest()
assert digest()==expected
print("Export SHA256",expected,flush=True)
names={0:""}
proofs,axioms,definitions=set(),set(),set()
with file.open("rb") as f:
    for line in f:
        r=json.loads(line)
        if "in" in r:
            x=r.get("str",r.get("num"))
            part=x.get("str",x.get("i"))
            names[r["in"]]=(names[x["pre"]]+"."+str(part)).lstrip(".")
        if "thm" in r:
            t=r["thm"]
            if "value" in t and isinstance(t["value"],int):
                proofs.add(names[t["name"]])
        if "def" in r:
            t=r["def"]
            if isinstance(t.get("value"),int) and t["safety"]=="safe":
                definitions.add(names[t["name"]])
        if "axiom" in r:
            axioms.add(names[r["axiom"]["name"]])
defs=required & {"Conant.Pic.map"}
assert defs<=definitions and len(required) in (4,25)
assert (required-defs)<=proofs,sorted(required-defs-proofs)
assert axioms<={"propext","Classical.choice","Quot.sound"},axioms
print(len(required-defs),"theorems with proofs,",len(defs),"safe definitions with bodies. Axioms",sorted(axioms),flush=True)
print(*sorted(required),sep="\n",flush=True)
bin=Path(subprocess.check_output(["lean","--print-prefix"],text=True).strip())/"bin"
failed=[]
with tempfile.TemporaryDirectory() as d:
    cfg=Path(d)/"nanoda.json"
    cfg.write_text(json.dumps(dict(export_file_path=str(file.resolve()),num_threads=2,
        stack_size_bytes=33554432,permitted_axioms=sorted(axioms),
        unpermitted_axiom_hard_error=True,nat_extension=True,string_extension=True)))
    for cmd in ("con-ron","con-leche","nanoda_bin"):
        assert digest()==expected
        print("Checking",cmd,flush=True)
        args=[cfg] if cmd=="nanoda_bin" else ["--verified","--jobs=2",file]
        rc=subprocess.run([bin/cmd,*args],timeout=600).returncode
        if rc:failed.append(cmd)
        print(cmd,"exit",rc,flush=True)
assert not failed,failed
