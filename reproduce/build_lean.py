#!/usr/bin/env python3
"""Build the Lean proofs behind the paper from source and print the headline theorems with their axioms.

    cd 2-lean/ConantGasket && lake exe cache get && lake build && cd ../..     # once: Mathlib (about 8 GB) and the base project
    python3 reproduce/build_lean.py                                            # everything
    python3 reproduce/build_lean.py --only cube --jobs 4

The Lean files lie in the folders in which they were written, and some folders use the same file name for different files.  This script
splits them into three worlds, picks the right file for each name, compiles the import graph in order into reproduce/out/<world>,
and then asks Lean for the type and the axioms of every theorem in HEADLINES.  It fails if anything fails to compile, if an axiom
other than propext, Classical.choice and Quot.sound is used, or if the output differs from reproduce/expected.txt.
The raised recursion limit concerns only the search for a proof term; what the kernel accepts does not depend on it.
"""
import argparse, concurrent.futures as cf, os, re, shutil, subprocess, sys, time
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
BASE = ROOT / "2-lean/ConantGasket"
# folders of each world, the first folder that has a file of the wanted name wins
WORLDS = {
    "plane": ["47-escape-all-cuts", "44-odd-residues", "46-all-cuts", "45-facets", "42-fragility", "41-white-blocks", "40-fate-law", "38-unit-jump", "33-power-law", "34-by-hand-to-lean", "36-exact-statements", "37-first-double-jump", "35-power-law-second-proof", "32-unrestricted/compat", "32-unrestricted", "31-escape", "30-area-review",
              "29-page-area", "28-jet-estimate", "27-identity", "26-closure", "24-origin", "23-decay", "22-formal-review", "19-reach-budget", "25-grid"],
    "cube": ["12-grid-threshold", "11-cyclic-lean", "13-memory-and-weights", "14-query-geometry", "22-cut-order"],
    "companion": ["18-observation"],
}
HEADLINES = {   # world: [(module, theorem, what it is)]
    "plane": [
        ("ConantGasket", "Conant.persistence", "Lemma 2.4: six zeros mean white for ever"),
        ("ConantGasket", "Conant.B1_bubble", "Theorem 3.2, the first block"),
        ("ConantGasket", "Conant.B2_bubble", "Theorem 3.2, the second block"),
        ("ConantGasket", "Conant.conant_white_area", "Theorem 4.1, the area"),
        ("ConantGasket", "Conant.classification", "Theorem 6.1"),
        ("ConantGasket", "Conant.fill_page", "Theorem 6.9"),
        ("ConantGasket", "Conant.cut_and_paste", "Theorem 7.1"),
        ("ConantGasket", "Conant.Eight.seventeen_fortieths", "Theorem 8.7"),
        ("ConantGasket", "Conant.dichotomy", "Theorem 8.2"),
        ("PlaneCutoff", "Cutoff.theorem810", "Theorem 8.10"),
        ("AllStates", "States.proposition813", "Proposition 8.13"),
        ("AllSeries", "Rescue.lemma817", "Lemma 8.17"),
        ("R19Explicit", "Sprint.explicit818", "Theorem 8.18"),
        ("R19Half", "Sprint.lemma819", "Lemma 8.19, the rule"),
        ("R18Tau", "R18.rawTau", "Lemma 8.19, the denominators"),
        ("R19Stop", "Sprint.paper820", "Corollary 8.20, conditional"),
        ("R18Rate", "R18.unitExponential", "after Corollary 8.20, conditional"),
        ("UnitJump", "UnitStep.unitJump", "Theorem 8.21(a): v never rises by more than 1"),
        ("UnitJump", "UnitStep.printed", "Theorem 8.21(b): exponential decay, as printed"),
        ("FateLaw", "Fate.fate", "Theorem 9.1, every doodle"),
        ("FatePage", "Fate.fate_blank", "Theorem 9.1, the blank page"),
        ("FateBlocks", "Fate.even_kind", "Corollary 9.2, even"),
        ("FateBlocks", "Fate.odd_kind", "Corollary 9.2, odd"),
        ("FateBlocks", "Fate.block_same", "Corollary 9.2, one kind for each block"),
        ("FateAreas", "Fate.areas", "Corollary 9.2, 17/40 and 23/40"),
        ("FateAreas", "Fate.crossed_both", "Corollary 9.2, last sentence"),
        ("BlockShapes", "Blocks.shapes", "Theorem 4.3, shapes"),
        ("BlockShapes", "Blocks.contacts", "Theorem 4.3, contacts"),
        ("BlockShapes", "Blocks.corner", "Theorem 4.3, the example"),
        ("FragTheorem", "Frag.fragile_a", "Proposition 8.22(a)"),
        ("FragTheorem", "Frag.fragile_b", "Proposition 8.22(b)"),
        ("FacetTheorems", "Facets.shapes", "Theorem 5.2"),
        ("FacetTheorems", "Facets.families", "Theorem 5.3"),
        ("FacetTheorems", "Facets.endless", "Theorem 5.3, the infinite family"),
        ("WidePage", "Wide.size823", "Theorem 8.23(a)"),
        ("WidePage", "Wide.power823", "Theorem 8.23(b)"),
        ("WidePage", "Wide.exponential823", "Theorem 8.23(c)"),
        ("CutEquation", "CutEq.uniqueHalf", "Theorem 8.23, Step 1: exactly one tau for b = 4q+2"),
        ("CutTau", "Cut.decays", "Theorem 8.23, Step 1: the bound (T)"),
        ("CutTransfer", "CutShift.child", "Theorem 8.23, Step 1: the child rule"),
        ("CutCells", "CutCells.weightedChild", "Theorem 8.23, Step 1: the child rule for cells of the pen rule"),
        ("CutNorm", "CutNorm.concrete", "Theorem 8.23, Step 1: the operators never increase size"),
        ("CutDependence", "Cut.dependence", "Theorem 8.23, Step 1: how tau depends on b"),
        ("CutLine", "CutLine.shellL", "Theorem 8.23, Step 2: equation (L)"),
        ("UnequalZ", "Unequal.lemma81", "Theorem 6.7: Lemma 8.1 for unequal cuts"),
        ("OddResidues", "OddGasket.oddResidues", "Proposition 8.9"),
        ("CutLink", "CutOps.matrixJ", "Theorem 8.23, Step 2: the entries of J"),
        ("Printed", "Printed.power818", "Theorem 8.18 by the second proof"),
        ("DoublingArea", "Conant.Doubling.area_strict", "Corollary 8.6"),
        ("Waiting", "Conant.Waiting.line_within", "Corollary 6.3"),
        ("Waiting", "Conant.Waiting.sharp", "Corollary 6.3, sharpness"),
        ("Waiting", "Conant.Waiting.continued_fraction", "Corollary 6.4"),
        ("Mirror", "Conant.Mirror.same_iff", "Proposition 5.4(b)"),
        ("Trains", "Conant.Trains.trains", "Corollary 5.5"),
        ("Blanking", "Conant.Blanking.blanking_frame", "Corollary 7.2"),
        ("Twins", "Conant.Twins.twins", "Theorem 11.2"),
        ("Twins", "Conant.Twins.quaternion_dihedral", "Theorem 11.1, the same points"),
        ("NotAutomatic", "Blank.not_automatic", "Theorem 10.3, independence and automata"),
        ("TransferExact", "Exact.sums", "Lemma 2.2, the formula"),
        ("TransferExact", "Exact.leading", "Lemma 2.2(a)"),
        ("TransferExact", "Exact.vanish", "Lemma 2.2(b)"),
        ("TransferExact", "Exact.finite", "Lemma 2.3, first sentence"),
        ("TransferExact", "Exact.finite_up", "Lemma 2.3, second sentence"),
        ("TwoLevels", "Exact.lemma81", "Lemma 8.1"),
        ("TwoLevels", "Exact.theorem82", "Theorem 8.2, with the residues"),
        ("TwoLevels", "Exact.theorem82_area", "Theorem 8.2, in terms of area"),
        ("TwoLevels", "Exact.blank_caseII", "Theorem 8.2, last claim"),
        ("Conserved", "Phi.part_a", "Theorem 8.5(a)"),
        ("Conserved", "Phi.uniqueness", "Theorem 8.5(a), uniqueness"),
        ("Conserved", "Phi.ready_bubble", "Theorem 8.5(b), first sentence"),
        ("Conserved", "Phi.phi_zero", "Theorem 8.5(b), second sentence"),
        ("Conserved", "Phi.phi_one", "Theorem 8.5(b), last sentence"),
        ("Conserved", "Phi.part_c", "Theorem 8.5(c)"),
        ("TauUnique", "TauU.exactly_one", "Lemma 8.11, first sentence"),
        ("TauUnique", "TauU.child_rule", "Lemma 8.11, the child rule"),
        ("TauUnique", "TauU.zero_quiet", "Lemma 8.11, last sentence"),
        ("Dimension", "Count.theorem101", "Theorem 10.1"),
        ("Invisible", "Count.Hidden.child", "Lemma 10.2"),
        ("PageCount", "Count.page_count", "Theorem 10.3, the count"),
        ("R20Fee", "Sharp.decays", "before a first larger rise: the multiplier"),
        ("R20Drift", "Sharp.drift", "before a first larger rise: the drift"),
        ("WiringLock", "WiringLock.wiring_lock", "companion, Theorem 3.2"),
    ],
    "cube": [
        ("Grid", "Gasket.Grid.critical", "Theorem 11.3, the threshold"),
        ("Grid", "Gasket.Grid.coexistence", "Theorem 11.3, at the threshold"),
        ("Coupling", "Gasket.Odd.both", "Theorem 11.4, odd weights"),
        ("CutOrder", "Gasket.CutOrder.part_a", "Theorem 11.5(a)"),
        ("CutOrder", "Gasket.CutOrder.part_b", "Theorem 11.5(b)"),
        ("RealRank", "Gasket.Query.cor42b", "companion, Corollary 4.2(b)"),
    ],
    "companion": [("GridBridge", "Fold.Grid.theorem63", "companion, step to the two-word model of Theorem 6.3")],
}
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
IMPORT = re.compile(r"^(?:public )?import (?:all )?([\w.]+)", re.M)

def find(world, m):
    for d in WORLDS[world]:
        p = ROOT / d / f"{m}.lean"
        if p.exists(): return p
    return None

def main():
    a = argparse.ArgumentParser(); a.add_argument("--only", choices=WORLDS); a.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 2) // 2))
    a.add_argument("--resume", action="store_true", help="keep what an interrupted run has compiled"); a.add_argument("--write-expected", action="store_true"); a = a.parse_args()
    env = dict(os.environ)
    base = subprocess.run(["lake", "env", "printenv", "LEAN_PATH"], cwd=BASE, capture_output=True, text=True, check=True).stdout.strip()
    report = []
    for world in [a.only] if a.only else WORLDS:
        out = ROOT / "reproduce/out" / world; (None if a.resume else shutil.rmtree(out, ignore_errors=True)); out.mkdir(parents=True, exist_ok=True)
        todo = [m for m, _, _ in HEADLINES[world]]; src = {}
        while todo:
            m = todo.pop(); p = find(world, m)
            if m in src or p is None: continue
            src[m] = p; todo += IMPORT.findall(p.read_text())
        deps = {m: {x for x in IMPORT.findall(p.read_text()) if x in src} for m, p in src.items()}
        ready = {m for m, p in src.items() if a.resume and (out / f"{m}.olean").exists() and (out / f"{m}.lean").read_bytes() == p.read_bytes()}
        for m, p in src.items(): shutil.copy(p, out / f"{m}.lean")
        env["LEAN_PATH"] = f"{out}{os.pathsep}{base}"
        def lean(m):
            t = time.time(); r = subprocess.run(["lean", "-j1", "-s65536", "-DmaxRecDepth=4096", "-o", f"{m}.olean", f"{m}.lean"], cwd=out, env=env, capture_output=True, text=True)
            return m, r, time.time() - t
        done, run, t0 = ready, {}, time.time(); print(f"{world}: {len(src)} files", flush=True)
        with cf.ThreadPoolExecutor(a.jobs) as ex:
            while len(done) < len(src):
                for m in src:
                    if m not in done and m not in run and deps[m] <= done: run[m] = ex.submit(lean, m)
                if not run: sys.exit("import cycle")
                for f in cf.wait(run.values(), return_when=cf.FIRST_COMPLETED).done:
                    m, r, t = f.result(); del run[m]
                    if r.returncode:
                        print(r.stdout[-3000:], r.stderr[-1000:]); ex.shutdown(cancel_futures=True); sys.exit(f"FAILED: {src[m].relative_to(ROOT)}")
                    done.add(m); print(f"  [{len(done)}/{len(src)}] {src[m].relative_to(ROOT)}  {t:.0f} s", flush=True)
        text = "".join(f"import {m}\n" for m in sorted({m for m, _, _ in HEADLINES[world]})) + "".join(f"#check @{t}\n#print axioms {t}\n" for _, t, _ in HEADLINES[world])
        (out / "Headlines.lean").write_text(text)
        r = subprocess.run(["lean", "-j1", "Headlines.lean"], cwd=out, env=env, capture_output=True, text=True)
        if r.returncode: sys.exit(r.stdout + r.stderr)
        for ax in re.findall(r"depends on axioms: \[([^\]]*)\]", r.stdout):
            bad = {x.strip() for x in ax.split(",")} - ALLOWED
            if bad: sys.exit(f"unexpected axioms: {bad}")
        report.append(f"## {world}\n" + "".join(f"# {t}: {w}\n" for _, t, w in HEADLINES[world]) + r.stdout); print(f"{world}: done in {time.time() - t0:.0f} s", flush=True)
    got = "\n".join(report); (ROOT / "reproduce/out/headlines.txt").write_text(got); exp = ROOT / "reproduce/expected.txt"
    if a.write_expected: exp.write_text(got)
    elif not a.only and got != exp.read_text(): sys.exit("output differs from reproduce/expected.txt")
    print(f"ALL HEADLINE THEOREMS CHECKED: {sum(len(HEADLINES[w]) for w in ([a.only] if a.only else WORLDS))}, axioms: propext, Classical.choice, Quot.sound only")

if __name__ == "__main__": main()
