#!/usr/bin/env python3
"""Make the three release archives from the committed files.  Usage: python3 reproduce/make_release.py OUTDIR

conant-gasket-reproducibility.zip   papers with sources, all Lean files, programs, expected output, review log
conant-gasket-lean.zip              only what the Lean build needs
conant-gasket-images.zip            every picture, with an index of captions and makers, and the interactive pages
Material by others stays out, except Sigrist's table of region counts (OEIS, CC BY-SA 4.0), which two checks read.
"""
import csv, hashlib, io, re, subprocess, sys, zipfile
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent; OUT = Path(sys.argv[1]); OUT.mkdir(parents=True, exist_ok=True)
files = subprocess.run(["git", "ls-files", "-z"], cwd=ROOT, capture_output=True, text=True, check=True).stdout.split("\0")[:-1]
if subprocess.run(["git", "status", "--porcelain", "-uno"], cwd=ROOT, capture_output=True, text=True).stdout: sys.exit("commit first")
commit = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True).stdout.strip()
OTHERS = {"4-sources/SOURCES.md", "4-sources/sigrist/region-counts-n0-to-42.txt"}
PAGES = "7-co-scientist/project-files/conant_gasket_viz/"
date = subprocess.run(["git", "log", "-1", "--format=%cd", "--date=format:%Y %m %d %H %M %S"], cwd=ROOT, capture_output=True, text=True).stdout.split()

def archive(name, items):
    items = {**items, "COMMIT.txt": f"{commit}\nhttps://github.com/nousentllc/conant-gasket\n".encode()}
    items.pop("SHA256SUMS.txt", None)
    items["SHA256SUMS.txt"] = "".join(f"{hashlib.sha256(b).hexdigest()}  ./{p}\n" for p, b in sorted(items.items())).encode()
    with zipfile.ZipFile(OUT / f"{name}.zip", "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
        for p, b in sorted(items.items()):
            i = zipfile.ZipInfo(f"{name}/{p}", tuple(map(int, date))); i.compress_type = zipfile.ZIP_DEFLATED; i.external_attr = 0o644 << 16; z.writestr(i, b)
    print(f"{name}.zip  {len(items)} files  {(OUT / (name + '.zip')).stat().st_size / 1e6:.1f} MB")

def index():
    rows = []
    for tex, where in (("0-paper/conant_gasket_complete.tex", "paper"), ("0-paper/conant_gasket_supplement.tex", "supplement"), ("18-companion/conant_gasket_memory.tex", "companion")):
        s = (ROOT / tex).read_text(); s = s[s.index(r"\begin{document}"):]; folder = tex.rsplit("/", 1)[0]
        for f in re.finditer(r"\\begin\{figure\}(?:.|\n)*?\\end\{figure\}|^\\plate\{[^\n]*", s, re.M):
            b = f[0]; pics = re.findall(r"figures/([\w.-]+\.(?:png|pdf))", b) or re.findall(r"\\plate\{[^}]*\}\{([^}]*)\}", b)
            caps = []
            for m in re.finditer(r"\\caption\{|\\plate\{[^}]*\}\{[^}]*\}\{", b):
                d, j = 1, m.end()
                while d and j < len(b): d += (b[j] == "{" and b[j-1] != "\\") - (b[j] == "}" and b[j-1] != "\\"); j += 1
                caps.append(re.sub(r"\\label\{[^}]*\}", "", b[m.end():j-1]).replace("\n", " ").strip())
            for k, p in enumerate(pics):
                rows.append([f"{folder}/figures/{p}", where, "Google's AI Co-Scientist" if p.startswith("cosci_") else "Claude, for this paper", caps[min(k, len(caps) - 1)] if caps else ""])
    return rows

read = lambda p: (ROOT / p).read_bytes()
archive("conant-gasket-reproducibility", {p: read(p) for p in files if not p.startswith(("4-sources/", PAGES)) or p in OTHERS or p == PAGES + "13_operator_rectangle_phase_atlas.html"})
archive("conant-gasket-lean", {p: read(p) for p in files if p.startswith(("2-lean/", "reproduce/")) or re.match(r"([1-4]\d)-", p) and not p.startswith("18-companion")})
rows = index(); t = io.StringIO(); w = csv.writer(t); w.writerow(["file", "used in", "made by", "caption (LaTeX)"]); w.writerows(rows)
pics = {p: read(p) for p in files if re.match(r"(0-paper|18-companion)/figures/", p) or p.startswith((PAGES, "play/"))}
missing = [r[0] for r in rows if r[0] not in pics]; assert not missing, missing
archive("conant-gasket-images", {**pics, "INDEX.csv": t.getvalue().encode("utf-8-sig")}); print(len(rows), "pictures in the index")
