"""Compares the functions u_{a,c} given by the continued fraction with those that Co-Scientist worked out from drawings of the blank page.
Reads the data embedded in ../7-co-scientist/project-files/conant_gasket_viz/13_operator_rectangle_phase_atlas.html.  Needs numpy, scipy.  Run: python3 compare_rectangle.py
"""
import json
from pathlib import Path
from verify_independent import series

page = (Path(__file__).resolve().parent / "../7-co-scientist/project-files/conant_gasket_viz/13_operator_rectangle_phase_atlas.html").read_text()
data, _ = json.JSONDecoder().raw_decode(page[page.index("const OP_DATA = ") + len("const OP_DATA = "):])
total = 0
for name, d in data.items():
    if d["phase"] != "coprime": print(name, ": number of functions by depth", {k: v["r"] for k, v in d["levels"].items()}); continue
    b, p = d["b"], d["p"]; L = series(b, p, 8)[0]; seen = {}
    for k, v in d["levels"].items():
        assert v["r"] == int(k) ** 2 + int(k) + 2
        for lead, terms in v["b"]:
            if lead[0] != "P": continue
            a, c = lead[1:]; got = {tuple(t[1:3]): t[3] for t in terms if t[0] == "R"}
            want = {(i, j): int(-L[a - i, c - j]) % p for i in range(a + 1) for j in range(c + 1) if int(-L[a - i, c - j]) % p}
            assert got == want and [t for t in terms if t[0] == "P"] == [["P", a, c, 1]], (name, a, c); seen[a, c] = got
    total += len(seen); print(name, ":", len(seen), "different functions, all coefficients equal to those of -lambda")
assert total == 60; print("ALL CHECKS PASSED:", total, "functions")
