"""Builds the pages around index.html.  Standard library only.  Run from anywhere: python3 landing/build_pages.py

  results.html   every numbered statement of the paper in plain words, with what it rests on.
                 Numbers and marks are compared with the LaTeX source; the script stops if they differ.
  play/*.html    Co-Scientist's interactive pages with a bar on top: what you see, what to try, the way back.
                 The originals in 7-co-scientist are not touched.
  index.html     only the squares between <!--squares--> and <!--/squares-->.
"""
import html, json, pathlib, re
ROOT = pathlib.Path(__file__).resolve().parent.parent
REPO = 'https://github.com/nousentllc/conant-gasket/'
TREE, BLOB = REPO + 'tree/main/', REPO + 'blob/main/'
ICON = "<link rel=\"icon\" href=\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 8 8'%3E%3Cpath fill='%23fff' d='M0 0h8v8H0z'/%3E%3Cpath fill='%23ffe100' d='M5 3h1v1H5zM6 7h1v1H6zM1 1h2v2H1zM3 5h1v2H3z'/%3E%3Cpath stroke='%23111' stroke-width='.35' fill='none' d='M.2.2h7.6v7.6H.2zM4 0v8M0 4h4M4 5h4M2 4v4M6 0v3M4 2h4'/%3E%3C/svg%3E\">"
L36, L34, L2 = '36-exact-statements', '34-by-hand-to-lean', '2-lean/ConantGasket'
# number, status (L Lean, P in part, H by hand, C computed), plain words, folder or program or web address
S = [('The rule and the running sums', [
 ('2.1','L','How the lines drawn in a cell follow from the cell one round earlier.',L2),
 ('2.2','L','How running sums of every order pass to the finer grid, with their exact coefficients.',L36),
 ('2.3','L','Modulo a prime power, finitely many of these sums decide their own future.',L36),
 ('2.4','L','Six running sums decide the same six sums one round later. If all six are 0, nothing is ever drawn in the cell again.',L2),
 ('2.5','H','From a blank page the lines always cut the square into rectangles.','verify_wave2.py')]),
('Conant’s question', [
 ('3.1','L','Six zeros mean white for ever. If the six are not all 0, a line enters the cell within two rounds.',L2),
 ('3.2','L','The two big white squares of side 1/8 are never entered by a line. This answers Conant’s question.',L2),
 ('3.3','H','The exact size of the empty space around each of these two squares, at every round.','verify_bubbles.py')]),
('The shape of the gasket', [
 ('4.1','P','The white blocks have total area 1 (Lean). The gasket has dimension 1.9446 (computed).',L2),
 ('4.2','C','A random point waits 1097/38 = 28.87 rounds on average before it is in a white block.','verify_fate.py'),
 ('4.3','L','Every white block is a square or an upright 1 × 2 rectangle. Two of them have at most one point in common.','41-white-blocks'),
 ('4.4','H','The gasket is not a Sierpiński carpet, not even after stretching and bending.','verify_fate.py')]),
('Regions and symmetry', [
 ('5.1','L','Colin Barker’s formula from 2019 for the number of regions. Open Math Agents proved it before we did.','https://github.com/lefttosolve2/open-math-agents'),
 ('5.2','L','The complete list of region shapes: six kinds with both sides at least 3, and the thin ones.','45-facets'),
 ('5.3','L','Every region with both sides at least 3 starts an endless family.','45-facets'),
 ('5.4','L','Mirror-symmetric patches come from three simple maps on the cell’s sums.',L34),
 ('5.5','L','Five endless strips of half-symmetric patches, at every scale.',L34)]),
('Which rules leave white blocks?', [
 ('6.1','L','The full answer for every number of parts and colours: no white, white on part of the page, or white everywhere.',L2),
 ('6.2','L','If a prime divides the number of colours but not the number of parts, a blank page never gets a white block.',L2),
 ('6.3','L','How long a cell can then stay empty at most.',L34),
 ('6.4','L','If the number of colours divides the number of parts minus 1, every line’s colour comes from a continued fraction.',L34),
 ('6.5','H','Different cuts across and down: two conditions that rule out white blocks.','verify_unequal.py'),
 ('6.6','H','Different cuts across and down, a prime number of colours: exactly when white fills the page.','verify_unequal_fill.py'),
 ('6.7','H','The same for every power of a prime, with all exceptions.','verify_unequal_proof.py'),
 ('6.8','L','For many rules one fixed square inside every cell stays white, whatever was drawn first.',L2),
 ('6.9','L','Outside the exceptional family, one fixed address is white in every cell of every starting picture, so white fills the page.',L2),
 ('6.10','C','The dimension of the drawing for 2 to 7 parts with as many colours.','verify_odd.py')]),
('Cut and paste', [
 ('7.1','L','Any set of cells can take over the future of another drawing. Only lines in it or next to it change.',L2),
 ('7.2','L','So any shape made of cells can be turned white for ever. This is how the names are written.',L34)]),
('Eight colours and beyond', [
 ('8.1','L','In the exceptional family, a white block forces one double sum to be divisible by a power of 2.',L36),
 ('8.2','L','At almost every point this double sum decides between a white block and no white block.',L36),
 ('8.3','L','How powers of 2 pass from the sums of a cell to those of the next round.',L2),
 ('8.4','L','Even in the exceptional family a blank page always gets white blocks.',L2),
 ('8.5','L','One bit that never changes decides whether a white area survives the next doubling of the colours.',L36),
 ('8.6','L','From four colours on, every doubling of the colours loses white area.',L34),
 ('8.7','L','With halves and eight colours, white covers exactly 17/40 of the page.',L2),
 ('8.8','C','Exact shares for 6, 10 and 14 parts with eight colours, and for halves with sixteen: fractions with up to 206 digits.','exact_shares.py'),
 ('8.9','H','In the long run, remainders with the same power of 2 are equally likely.','verify_attacks.py'),
 ('8.10','L','For halves, the white share tends to 0 as the colours double again and again.','30-area-review'),
 ('8.11','L','All sums of a cell fit into one power series, and one round is one operation on it.',L36),
 ('8.12','H','Size bounds for these operations, used in the first proof of 8.10.','verify_vanishing.py'),
 ('8.13','L','Every state that is not 0 keeps its size with a fixed positive chance.','31-escape'),
 ('8.14','L','The same in one dimension, with explicit numbers.','23-decay'),
 ('8.15','H','A series that no address can bring to light is 0. Used in the first proof of 8.10.','verify_vanishing.py'),
 ('8.16','L','Only the state 0 is almost sure to shrink away.','31-escape'),
 ('8.17','L','Every state brings a sizeable part back to its first few coefficients with a fixed chance.','32-unrestricted'),
 ('Corner lemma','L','From there it can be brought to the corner, where it never gets lost again.','23-decay'),
 ('Core proposition','L','An explicit chance of survival when the first coefficients are large from the start.','23-decay'),
 ('8.18','L','The white share falls at least as fast as a very small power of the number of doublings.','33-power-law'),
 ('8.19','L','A second equation for the series, and the size of its denominators.','33-power-law'),
 ('8.20','L','A faster rate under an assumption about how much one round can add.','33-power-law'),
 ('8.21','L','For halves one round never adds more than one factor of 2. So the white share falls exponentially, if slowly.','38-unit-jump'),
 ('8.22','L','How fragile a point’s fate is: the exact chance that flipped digits change it.','42-fragility'),
 ('8.23','H','The white share tends to 0 for 6, 10, 14, … parts too. Most of the first two of nine steps are in Lean.','46-all-cuts')]),
('What a white block decides', [
 ('9.1','L','A white block decides what happens there when the number of colours doubles.','40-fate-law'),
 ('9.2','L','With eight colours each white block of the original fills with white (17/40 of the page) or has none at all (23/40).','40-fate-law')]),
('How many independent colours', [
 ('10.1','L','If a prime of the number of colours divides neither the number of parts nor that number minus 1, k rounds give exactly k² + k + 2 independent colour functions.',L36),
 ('10.2','L','Some pairs of sums stay invisible in every picture.',L36),
 ('10.3','L','For the rules of 10.1, no finite automaton can draw the picture.',L34)]),
('Groups, cubes and other orders', [
 ('11.1','P','The quaternion and the dihedral gasket end white at the same points (Lean), on 7.9068632% of the page (computed).',L34),
 ('11.2','L','When two groups must give the same white points.',L34),
 ('11.3','P','In dimension D, white first fails to fill the cube at 2^(D+1) colours (Lean). The exact shares are computed.','12-grid-threshold'),
 ('11.4','L','Giving the sheets odd weights does not change this.','13-memory-and-weights'),
 ('11.5','L','In a cube the order of the cuts decides: no white, some white, or white everywhere.','22-cut-order')])]
NAMES = {'L':'Lean','P':'In part','H':'By hand','C':'Computed'}

def check():
    s = (ROOT/'0-paper/conant_gasket_complete.tex').read_text()
    kinds = {'theorem','lemma','corollary','proposition'}; got = []; sec = n = 0
    for m in re.finditer(r'\\section\{|\\begin\{(theorem|lemma|corollary|proposition|cornerlemma|coreprop)\}(?:\[[^\]]*\])?(?:\\label\{[^}]*\})?\s*\\mk\{((?:[^{}]|\{[^{}]*\})*)\}', s):
        if not m[1]: sec += 1; n = 0; continue
        full = re.match(r'\\textbf\{Lean\}(?!, (?:without|in the form))(?:;.*|, by others.*)?$', m[2])
        k = 'L' if full else 'P' if 'textbf{Lean}' in m[2] else 'C' if m[2].startswith('Computed') else 'H'
        if m[1] in kinds: n += 1; got.append((f'{sec}.{n}', k))
        else: got.append(({'cornerlemma':'Corner lemma','coreprop':'Core proposition'}[m[1]], k))
    mine = [(r[0], r[1]) for _, rows in S for r in rows]
    assert got == mine, [x for x in zip(got, mine) if x[0] != x[1]][:5] or (len(got), len(mine))
    for _, rows in S:
        for r in rows: assert r[3].startswith('http') or (ROOT/r[3]).is_dir() or (ROOT/'3-checks'/r[3]).is_file(), r
    return mine

rid = lambda n: 'r' + re.sub(r'\W+', '-', n.lower())
def head(title, desc, depth=''):
    return f'''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>{title}</title><meta name="description" content="{desc}">
<meta property="og:title" content="{title}"><meta property="og:description" content="{desc}"><meta property="og:image" content="https://nousentllc.github.io/conant-gasket/landing/share.png"><meta name="twitter:card" content="summary_large_image">
{ICON}<link href="https://fonts.googleapis.com/css2?family=Hanken+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet"><link rel="stylesheet" href="{depth}landing/pages.css"></head><body>
'''

def results(mine):
    c = {k: sum(1 for _, x in mine if x == k) for k in 'LPHC'}; N = len(mine); out = []
    for sec, rows in S:
        out.append(f'<section><h2>{sec}</h2><ul class="rows">')
        for n, k, t, u in rows:
            url, lab = (u, 'Their repository') if u.startswith('http') else (TREE + u, 'Lean files') if (ROOT/u).is_dir() else (BLOB + '3-checks/' + u, 'Check program')
            if n == '8.23': lab = 'Lean so far'
            if n in ('4.2','6.10','8.8'): lab = 'Program'
            out.append(f'<li id="{rid(n)}" data-k="{k}"><b class="n">{n}</b><span class="t">{t}</span><span class="k {k}"><i></i>{NAMES[k]}</span><a href="{url}">{lab}</a></li>')
        out.append('</ul></section>')
    btn = ''.join(f'<button data-f="{k}" aria-pressed="false"><i class="sq {k}"></i>{NAMES[k]} <b>{c[k]}</b></button>' for k in 'LPHC')
    page = head('Every result, and what it rests on: Conant’s gasket', f'All {N} numbered results about Conant’s gasket in plain words, and whether a proof assistant, a proof by hand or a computation stands behind each.') + f'''<main class="in">
<p class="back"><a href="index.html">Conant’s gasket</a></p>
<h1>Every result, and what it rests on</h1>
<p class="lead">The paper has {N} numbered results. Here they are in plain words. The exact statements are in <a href="0-paper/conant_gasket_complete.pdf">the paper</a> under the same numbers.</p>
<div class="tools"><button data-f="" aria-pressed="true">All <b>{N}</b></button>{btn}<label>Search <input type="search" id="q" autocomplete="off"></label></div>
<dl class="legend"><div><dt><i class="sq L"></i>Lean</dt><dd>A proof assistant has checked the whole proof, starting from the pen rule. You only have to trust that the statement says what we mean.</dd></div><div><dt><i class="sq P"></i>In part</dt><dd>Lean has checked one half. The other half is an exact computation.</dd></div><div><dt><i class="sq H"></i>By hand</dt><dd>The proof is written out in the paper. Two AI systems have read most of them. No person has.</dd></div><div><dt><i class="sq C"></i>Computed</dt><dd>The result of a program, which you can run again.</dd></div></dl>
<p id="none" hidden>No result matches.</p>
{"".join(out)}
<p class="small">“Parts” is the number of pieces each gap is cut into, “colours” the number of pen colours. Conant’s gasket has two of each. “Halves” means two parts. 5.1 was proved by others; 8.20 holds under an assumption that it names.</p>
</main>
<script>
const rows=[...document.querySelectorAll('.rows li')],q=document.getElementById('q'),bs=[...document.querySelectorAll('[data-f]')];let f='';
function go(){{const w=q.value.toLowerCase().split(/\\s+/).filter(Boolean);let n=0;for(const r of rows){{const s=r.textContent.toLowerCase(),ok=(!f||r.dataset.k===f)&&w.every(x=>s.includes(x));r.hidden=!ok;n+=ok}}
 document.querySelectorAll('main section').forEach(s=>s.hidden=!s.querySelector('li:not([hidden])'));document.getElementById('none').hidden=n>0}}
bs.forEach(b=>b.onclick=()=>{{f=b.dataset.f;bs.forEach(x=>x.setAttribute('aria-pressed',x===b));go()}});q.oninput=go;
const show=()=>{{const r=document.getElementById(location.hash.slice(1));rows.forEach(x=>x.classList.toggle('on',x===r));if(r){{f='';q.value='';bs.forEach((x,i)=>x.setAttribute('aria-pressed',!i));go();r.scrollIntoView({{block:'center'}})}}}};addEventListener('hashchange',show);show();
</script></body></html>
'''
    (ROOT/'results.html').write_text(page)
    flat = [r for _, rows in S for r in rows]
    sq = ''.join(f'<a class="sq {k}" href="results.html#{rid(n)}" title="{n} ({NAMES[k]}): {html.escape(t)}" aria-label="{n}, {NAMES[k]}"></a>' for n, k, t, u in flat)
    i = ROOT/'index.html'; s = i.read_text()
    if '<!--squares-->' in s:
        s = re.sub(r'(?s)<!--squares-->.*?<!--/squares-->', lambda m: f'<!--squares--><div class="sqs">{sq}</div><!--/squares-->', s)
        for k in 'LPHC': s = re.sub(rf'(<b data-count="{k}">)\d+', rf'\g<1>{c[k]}', s)
        s = re.sub(r'(<b data-count="N">)\d+', rf'\g<1>{N}', s); i.write_text(s)
    return c

# file, short name, title, what you see, what to try, where in the paper, what has changed since
P = [
 ('04_shaving_telescope_bubble_atlas','shapes','Every region, by shape','On the left, one of the two biggest white squares with the empty margin around it. The margin halves each round and never reaches the square. On the right, all 1,201 regions after six rounds.','Press “Animate Shaving”. Then move over the picture on the right to measure a region.','Theorems 3.3, 4.3 and 5.2',''),
 ('14_q9_fiber_bundle_spectral_folding','nine','77 kinds of cell, really nine','Each dot is one kind of cell that lines still cross. Kinds that wait equally long for a white block belong together, and there are only nine such groups.','Press “Animate Collapse” and watch 77 dots become nine.','Theorem 4.2',''),
 ('12_clayboard_scratchpad_axiom_breaker','clay','Break one part of the rule','The gasket drawn with one part of the rule changed: another order of the rays, more colours, or thirds instead of halves.','Choose a variant above the picture. Then click the small pad to change the starting lines, and see which squares stay white all the same.','Theorems 6.1 and 6.9',''),
 ('conant_gasket_discovery_terminal','sums','The running sums in 3D','Everything in one place: the drawing for any rule, the tables behind it, and the running sums as a landscape.','Choose a rule above the drawing. Drag the landscape to turn it.','Sections 2, 6 and 8','The page names an early Lean proof. By now most of the paper is in Lean: see <a href="../results.html">the list of results</a>.'),
 ('08_2adic_tower_bubble_collapse','tower','Doubling the colours','Which cells are still white with 2, 4, 8, 16 and 32 colours, one colour of the map for each doubling.','Press m=2, m=4, m=8 and so on to lift off one layer after the other.','Theorems 8.10 and 8.21','The page counts cells after a few rounds, so its shares are far below the final ones: 100%, 100%, 42.5%, 21.4% and 10.7%. That they tend to 0 has been proved since.'),
 ('09_sierpinski_carpet_bubble_topology','corners','Blocks that touch at a corner','White blocks never share a piece of an edge, but some meet in a single corner. In a Sierpiński carpet that never happens.','Click a row of the table to zoom in on a corner.','Theorem 4.3 and Corollary 4.4','That blocks meet in at most one point is now proved in Lean.'),
 ('07_never_blank_tapestry_isomorphism','tapestry','Two look-alike squares','With eight colours the two big white squares fill with lines. The two patterns look alike. The third picture shows every place where they differ.','Choose other regions from the two menus. A few pairs really are identical.','Section 9',''),
 ('06_sl2_shear_continued_fractions','thirds','Cut into thirds','With thirds nothing stays white. The colour of every line can be read off a continued fraction built from its position.','Click any cell of the drawing.','Theorem 6.2 and Corollary 6.4',''),
 ('01_cut_paste_forced_bubbles','paste','Cut, paste and forced squares','Paint a shape, and the page changes the lines around it so that the shape stays white for ever. Nothing else in the picture moves.','Press “Load G4G”. Then try “Forced 1/128” with a random doodle: sixteen small squares survive anything.','Theorems 6.8, 6.9 and 7.1',''),
 ('02_seventeen_fortieths_anatomy','fortieths','Where 17/40 comes from','With eight colours, each colour of this map is the chance that a random point of the cell ends up white. Only 13 different chances occur.','Move over the map, or click a row of the table to see one chance alone.','Theorem 8.7 and Corollary 9.2',''),
 ('03_theorem2_red_team_debugger','attack','Attacking the no-white theorem','A test bench for one proof: if the colours and the parts do not fit together, no cell can stay empty. The tables show the equations that force a line into it.','Switch between the cases at the top of the first table. The third panel shows why one condition is needed: with a prepared start, a cell does stay white.','Theorem 6.2',''),
 ('05_spectral_portrait_barker_conjecture','count','Counting regions, and the dimension','The numbers that govern how fast the regions multiply. The largest gives the gasket’s dimension, 1.9446.','Click a point of the left chart. Switch the right chart to “Recurrence Filter”.','Theorems 4.1 and 5.1','The page calls Barker’s formula a conjecture. Open Math Agents proved it in Lean in December 2026.'),
 ('10_binary_digit_matrix_pattern_decider','motifs','Which small patterns occur?','Draw a pattern of lines on two by two cells. The page tells whether it ever occurs in the gasket, and where first. 52 of 256 do.','Click the eight edges of the small square.','Section 4',''),
 ('11_even_odd_lattice_mcilroy_facets','edges','Regions along the edges','The gasket grows outwards too: each drawing is the corner of a bigger one. Along the bottom edge the gaps have sizes 2, 3, 5, 9, 17 and so on.','Switch between the bottom and the right edge in the second panel.','Section 4','The order of the gaps, which the page checks by computer, has been proved for all rounds since.'),
 ('13_operator_rectangle_phase_atlas','independent','Independent colours','For some rules every round brings new colour functions that no earlier ones can explain. Their number is k² + k + 2.','Move the slider for the depth and compare the rules above it.','Theorem 10.1','The page checks the formula up to round 6. It is now proved in Lean for every round.'),
 ('15_v9_mirror_fracture_lab','mirror','Every kind of cell has a twin','With eight colours the 726 kinds of cell come in pairs. If one ends white with some chance, the other does with the opposite chance.','Click the twelve bits and watch the chance change.','Section 8.3 and Section 9','')]
SRC = ROOT/'7-co-scientist/project-files/conant_gasket_viz'
TEX = [(r'\\mathbb\{Z\}', 'ℤ'), (r'\\mathbb\{F\}_2', '𝔽₂'), (r'\\bmod', 'mod'), (r'\\times', '×'), (r'\\neq', '≠'), (r'\\mid', '|'), (r'\\ell', 'ℓ'), (r'\\le\b', '≤'), (r'\\[;,]', ' '),
       (r'\^\{?(\w+)\}?', r'<sup>\1</sup>'), (r'_\{?(\w)\}?', r'<sub>\1</sub>')]
def untex(s):
    def one(m):
        t = m[1]
        for a, b in TEX: t = re.sub(a, b, t)
        return t
    return re.sub(r'\$([^$<>]{1,70})\$', one, s)
BAR = '''<style>
#cg{font:16px/1.45 "Hanken Grotesk",system-ui,"Segoe UI",sans-serif;margin:-20px -24px 22px;text-align:left}#cg *{box-sizing:border-box;font-family:inherit}
#cg nav{background:#ffe100;color:#111;display:flex;flex-wrap:wrap;gap:4px 22px;padding:11px 24px;font-weight:600;align-items:center}#cg nav a{color:#111;text-underline-offset:.18em}#cg nav span{margin-left:auto;display:flex;gap:18px}
#cg div{padding:20px 24px 18px;border-bottom:1.5px solid currentColor}#cg h2{font-size:26px;line-height:1.15;font-weight:600;margin:0 0 8px;letter-spacing:0;text-transform:none;color:inherit}#cg p{margin:.45em 0;max-width:72ch;font-size:16px;color:inherit}#cg .s{font-size:14px;opacity:.78}
#cg p a{color:inherit}#cg a:focus-visible{outline:3px solid #111;outline-offset:2px}
@media(max-width:620px){#cg nav span{margin-left:0;width:100%}body{overflow-x:clip}body :is(canvas,svg,img){max-width:100%}body table{display:block;overflow-x:auto;max-width:100%}body *{min-width:0}}
</style>'''
def play():
    d = ROOT/'play'; d.mkdir(exist_ok=True); cards = []
    for i, (f, n, t, see, do, ref, new) in enumerate(P):
        s = (SRC/(f + '.html')).read_text(); pre, nxt = P[i-1], P[(i+1) % len(P)]
        parts = re.split(r'(<(?:script|style)\b.*?</(?:script|style)>)', s, flags=re.S)
        s = ''.join(x if k % 2 else untex(x) for k, x in enumerate(parts))
        if n == 'sums': s = s.replace('$z = X^2 Y^2 P \\bmod 2$', 'z = X²Y²P mod 2').replace('$\\le 2$', '≤ 2').replace('$b=2, m=8$', 'b = 2, m = 8')
        bar = f'''{BAR}<div id="cg"><nav aria-label="Conant’s gasket"><a href="../index.html">Conant’s gasket</a><a href="index.html">All sixteen pages</a><span><a href="{pre[1]}.html">Previous</a><a href="{nxt[1]}.html">Next</a></span></nav>
<div><h2>{t}</h2><p>{see}</p><p><b>Try this.</b> {do}</p>{f"<p><b>Since then.</b> {new}</p>" if new else ""}<p class="s">In the paper: {ref}. Below is the page as Google’s AI Co-Scientist made it, for experts. Theorem numbers in it belong to earlier notes. Where it differs from the paper, the paper is right.</p></div></div>'''
        if 'padding: 20px 24px 28px' not in s: bar = bar.replace('margin:-20px -24px 22px', 'margin:0 0 6px')   # body without padding of its own
        assert s.count('<body>') == 1; s = s.replace('<body>', '<body>\n' + bar, 1)
        if 'name="viewport"' not in s: s = s.replace('<head>', '<head><meta name="viewport" content="width=device-width,initial-scale=1">', 1)
        s = re.sub(r'<title>.*?</title>', f'<title>{t}: Conant’s gasket</title>{ICON}<link href="https://fonts.googleapis.com/css2?family=Hanken+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">', s, count=1, flags=re.S)
        (d/(n + '.html')).write_text(s)
        cards.append(f'<a href="{n}.html"><img src="../landing/{n}.webp" width="560" height="560" loading="lazy" alt=""><b>{t}</b><span>{see.split(". ")[0].rstrip(".")}.</span></a>')
    (d/'index.html').write_text(head('Sixteen pages to play with: Conant’s gasket', 'Interactive pages about Conant’s gasket, built by Google’s AI Co-Scientist while it attacked the proofs.', '../') + f'''<main class="in">
<p class="back"><a href="../index.html">Conant’s gasket</a></p>
<h1>Sixteen pages to play with</h1>
<p class="lead">Google’s AI Co-Scientist built these while attacking the proofs. Each one opens with a short note on what you see and what to try. Below the note is the page as it was made, for experts.</p>
<div class="cards">{"".join(cards)}</div></main></body></html>
''')

if __name__ == '__main__':
    mine = check(); c = results(mine); play(); print(len(mine), 'results, as in the paper:', c); print(len(P), 'pages in play/')
