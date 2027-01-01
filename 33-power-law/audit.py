"""Check archived proof inventories and identities. Run verify*.sh for kernel replay."""
from pathlib import Path
from hashlib import sha256
import re

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
base = Path(__file__).resolve().parent
engines = ["leanchecker-paranoid", "lean4lean", "nanoda_bin", "con-leche", "con-ron"]
seen = set()

def hashes(manifest, root):
    for line in manifest.read_text().splitlines():
        h, name = line.split("  ", 1)
        assert sha256((root / name).read_bytes()).hexdigest() == h, name

def roots(src):
    ns = None
    for line in src.read_text().splitlines():
        if line.startswith("namespace "):
            ns = line.split()[1]
        if line.startswith("theorem "):
            assert ns
            yield ns + "." + line.split()[1]

def audit(label, std, ext, digest, expected):
    assert "Lean default kernel accepts the solution" in std.read_text()
    lines = ext.read_text().splitlines()
    assert lines[0] == "Export SHA256 " + digest.read_text().split()[0]
    assert lines[1] == f"{len(expected)} theorem roots with proofs. Axioms ['Classical.choice', 'Quot.sound', 'propext']"
    assert set(lines[2:2+len(expected)]) == expected
    for engine in engines:
        assert lines.count(engine+" exit 0") == 1, (label, engine)
    seen.update(expected)
    print(label, len(expected), "roots")

for group in ["receipts","sprint-receipts","detail-receipts","stop-receipts","explicit-receipts"]:
    d = base / group
    manifest = d / "sources.sha256"
    hashes(manifest, base)
    expected = set((d / "roots.txt").read_text().split())
    modules = [base / line.split("  ",1)[1] for line in manifest.read_text().splitlines() if line.endswith(".lean")]
    assert expected == {r for m in modules for r in roots(m)}
    audit(group,d/"standard.log",d/"independent.log",d/"export.sha256",expected)

hist = base / "history/R17"
hashes(hist / "sources.sha256", base)
assert set((hist/"roots.txt").read_text().split()) <= seen
comp = base / "companion"
hashes(comp / "sources.sha256",base.parent)
for name in ["14-query-geometry/RealRank.lean","18-observation/GridBridge.lean"]:
    src = base.parent / name
    m = comp / src.stem
    audit(name,m.with_suffix(".std"),m.with_suffix(".ext"),m.with_suffix(".sha256"),set(roots(src)))
for src in list(base.glob("*.lean"))+[base.parent / name for name in
    ["14-query-geometry/RealRank.lean","18-observation/GridBridge.lean"]]:
    assert set(roots(src)) <= seen, src
    for line in src.read_text().splitlines():
        assert not re.search(r"\b(sorry|admit|axiom|native_decide)\b",line.split("--")[0]), (src,line)
print(len(seen), "distinct named theorem roots across the archived exports")
