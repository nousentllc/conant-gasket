"""Audit Lean export 3.1 root coverage, then run the hardened kernel and four independent checkers."""
from pathlib import Path
import hashlib, json, subprocess, sys, tempfile
if not __debug__:raise ValueError("Run with assertions enabled.")
file=Path(sys.argv[1])
expected=sys.argv[2].strip()
required=set(sys.argv[3:])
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
assert required and required<=proofs,required-proofs
assert axioms<={"propext","Classical.choice","Quot.sound"},axioms
print(len(required),"theorem roots with proofs. Axioms",sorted(axioms),flush=True)
print(*sorted(required),sep="\n",flush=True)
bin=Path(subprocess.check_output(["lean","--print-prefix"],text=True).strip())/"bin"
failed=[]
with tempfile.TemporaryDirectory() as d:
    cfg=Path(d)/"nanoda.json"
    cfg.write_text(json.dumps(dict(export_file_path=str(file.resolve()),num_threads=1,
        stack_size_bytes=33554432,permitted_axioms=sorted(axioms),
        unpermitted_axiom_hard_error=True,nat_extension=True,string_extension=True)))
    for cmd in ("leanchecker-paranoid","lean4lean","nanoda_bin","con-leche","con-ron"):
        assert digest()==expected
        print("Checking",cmd,flush=True)
        args=[cfg] if cmd=="nanoda_bin" else ["--verified","--jobs=1",file]
        if cmd=="lean4lean":args=["--import",file]
        if cmd=="leanchecker-paranoid":args=["--from-export",file]
        try:
            rc=subprocess.run([bin/cmd,*args],timeout=5400).returncode
        except subprocess.TimeoutExpired:
            print("Timed out after 5400 seconds",flush=True)
            rc=124
        if rc:failed.append(cmd)
        print(cmd,"exit",rc,flush=True)
assert not failed,failed
