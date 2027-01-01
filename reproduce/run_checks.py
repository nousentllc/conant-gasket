#!/usr/bin/env python3
"""Run the programs in 3-checks and compare what they print with 3-checks/expected-output.

    python3 reproduce/run_checks.py            # about 40 minutes on two cores; needs numpy, scipy, sympy
    python3 reproduce/run_checks.py facets fate    # only programs whose name contains one of these words

verify_grid_model needs a sample printed by Lean; it runs if reproduce/build_lean.py has built the cube files.  Not run here:
compare_lean_matrix (Lean 4.15), compare_terlep_slide (needs his slides), the make_*.py plates and survey_g15.c (see the README).
"""
import concurrent.futures as cf, os, re, subprocess, sys, time
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent; D = ROOT / "3-checks"; OUT = ROOT / "reproduce/out/checks"
ARGS = {"verify_fixed_space": ["--big"]}
SKIP = {"compare_lean_matrix", "compare_terlep_slide"}
MORE = ["exact_shares", "compare_rectangle", "check_against_conant"]

clean = lambda s: re.sub(r" +\d+ ?s$", "", s, flags=re.M)     # run times at the end of a line do not count

def sample():
    cube = ROOT / "reproduce/out/cube"; out = OUT / "sample.jsonl"
    if not (cube / "Grid.olean").exists(): return None
    r = subprocess.run(["lean", "--run", str(ROOT / "12-grid-threshold/Sample.lean")], cwd=cube, env={**os.environ, "LEAN_PATH": str(cube)}, capture_output=True, text=True)
    if r.returncode: print(r.stderr[-500:]); return None
    out.write_text(r.stdout); return str(out)

def run(name):
    args = ARGS.get(name, []); t = time.time()
    if name == "verify_grid_model":
        s = sample()
        if s is None: return name, "skipped (build the cube files first)", 0
        args = [s]
    r = subprocess.run([sys.executable, f"{name}.py", *args], cwd=D, capture_output=True, text=True); (OUT / f"{name}.txt").write_text(r.stdout + r.stderr)
    exp = D / "expected-output" / f"{name}.txt"
    if r.returncode: res = "FAILED"
    elif not exp.exists(): res = "passed (no stored output)"
    else: res = "same output" if clean(exp.read_text()) == clean(r.stdout) else "passed, OUTPUT DIFFERS"
    return name, res, time.time() - t

OUT.mkdir(parents=True, exist_ok=True)
names = [p.stem for p in sorted(D.glob("verify_*.py"))] + MORE; names = [n for n in names if n not in SKIP and (len(sys.argv) < 2 or any(w in n for w in sys.argv[1:]))]
bad = 0
with cf.ThreadPoolExecutor(max(1, (os.cpu_count() or 2) // 2)) as ex:
    for f in cf.as_completed([ex.submit(run, n) for n in names]):
        n, res, t = f.result(); bad += "FAILED" in res or "DIFFERS" in res; print(f"{n:28} {res}  {t:.0f} s", flush=True)
print("ALL CHECKS PASSED" if not bad else f"{bad} PROBLEMS"); sys.exit(bool(bad))
