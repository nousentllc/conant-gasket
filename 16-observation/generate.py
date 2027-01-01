from sparse import recipes
def word(w):return '['+','.join(w)+']'
with open("Recover.lean","w") as f:
    f.write("""import Lineage
namespace Recover
open Lineage
set_option maxHeartbeats 4000000
set_option maxRecDepth 5000
abbrev Recipe := List (Int × List Nat × List Nat)
def recipe : Nat → Int × Recipe
""")
    for i,(d,r) in enumerate(recipes()):
        f.write('  | %d => (%d,[%s])\n'%(i,d,','.join('(%d,%s,%s)'%(x,word(a),word(b)) for x,a,b in r)))
    f.write("""  | _ => (0,[])
def score (s : Nat) : Recipe → Int
  | [] => 0
  | (c,a,b)::t => c * paths s a * paths s b + score s t
def entry (i s : Nat) : Bool :=
  score s (recipe i).2 == (if s = i then (recipe i).1 else 0)
def row (i : Nat) : Bool :=
  ((recipe i).1 != 0) && (recipe i).2.all (fun z => z.2.1.length == 7 && z.2.2.length == 7) &&
    (List.range 45).all (entry i)
""")
    for i in range(45):f.write('theorem row%d : row %d = true := by decide\n'%(i,i))
    f.write("""theorem allRows : (List.range 45).all row = true := by
  have e : List.range 45 = ["""+','.join(map(str,range(45)))+"""] := by decide
  rw [e]
  simp only [List.all_cons, List.all_nil, Bool.and_true, """+', '.join('row%d'%i for i in range(45))+"""]
""")
    f.write(open('Recovery.inc').read())
