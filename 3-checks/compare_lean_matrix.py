"""Compares the matrix M_entry of ../2-lean/ConantExtensions.lean with the rule used by the Python programs.
Needs Lean 4.15.0.  Run: python3 compare_lean_matrix.py path/to/lean      (about a minute)
"""
import sys, subprocess, re, ast, tempfile, os
src = open('verify_wave2.py').read(); exec(src[:src.index("def matrix(")])            # the function row(b, sum, e, f)
w = open('../2-lean/ConantExtensions.lean').read(); w=w[:w.index("/-! ## 4. Fate-Law")]
tests=[(b,e,f) for b,e,f in ((2,0,1),(2,1,1),(3,2,1),(6,3,2),(6,5,4),(10,7,9))]
w+="\ndef gs : List Gen := (List.range 4).flatMap fun a => (List.range 4).flatMap fun c => [⟨.P,a,c⟩, ⟨.R,a,c⟩]\ndef big : List Gen := (List.range 5).flatMap fun a => (List.range 5).flatMap fun c => [⟨.P,a,c⟩, ⟨.R,a,c⟩]\n"
for t in tests: w+="#eval gs.map fun r => big.map fun c => M_entry %d %d %d r c\n"%t
w+="end ConantExtensions\n"; tmp = os.path.join(tempfile.mkdtemp(), 'ev.lean'); open(tmp, 'w').write(w)
out = subprocess.run([sys.argv[1], tmp],capture_output=True,text=True,timeout=500).stdout
vals=[ast.literal_eval(x) for x in re.findall(r"\[\[.*?\]\]",out,re.S)]; assert len(vals)==len(tests),(len(vals),out[:500])
G=[(t,a,c) for a in range(4) for c in range(4) for t in (0,1)]; B=[(t,a,c) for a in range(5) for c in range(5) for t in (0,1)]; n=0
for (b,e,f),V in zip(tests,vals):
    for g,r in zip(G,V):
        R=row(b,g,e,f); assert all(h in B for h in R)
        for h,x in zip(B,r): assert x==R.get(h,0),(b,e,f,g,h,x,R.get(h,0)); n+=1
print("Lean's M_entry agrees with the rule in",n,"entries")
