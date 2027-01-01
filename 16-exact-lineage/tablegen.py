from pathlib import Path
import json
from generate import sorter
m,S=json.loads(Path('../15-lineage/evidence/graph1.json').read_text())
v=[1]+[0]*366
s=['import GridCounts','namespace Atlas','open Lineage.Histogram','set_option maxRecDepth 16000','set_option maxHeartbeats 30000000']
for i in range(19):
    s.append(f'def v{i} : Nat := '+hex(sum(a<<(56*j) for j,a in enumerate(v))))
    if i:s.append(f'theorem move{i} : transfer v{i-1} = v{i} := by decide +kernel')
    u=[0]*45
    for j,a in enumerate(v):u[S[j]]+=a
    def order(x):return sorter([(v,j) for j,v in enumerate(x)])
    if i<18:s.append(f'theorem chart{i} : checkData v{i} {i} ordered{i} free{i} {order(v)} {order(u)} = true := by decide +kernel')
    u=[0]*367
    for a,r in zip(v,m):
        for j in r:u[j]+=a
    v=u
Path('Witness.lean').write_text('\n'.join(s)+'\nend Atlas\n')
s=['import Matching','import Witness','namespace Atlas','open Lineage.Histogram','set_option maxRecDepth 8192','set_option maxHeartbeats 100000']
s.append("""theorem fitLt {a b : Data} {k : ℕ} {x y : ℝ}
    (hx : x = hist (counts a) (8^17)) (hy : y = hist (counts b) (8^17))
    (lt : Lineage.Entropy.higher (counts b) (counts a)) (t : cert b k = true) : x < y :=
  lt_of_eq_of_lt hx (lt_of_lt_of_eq (compareBits lt t) hy.symm)""")
for i in range(19):
    pr='by rfl' if not i else f'(congrArg transfer stage{i-1}).trans move{i}'
    s.append(f'theorem stage{i} : vector {i} = v{i} := {pr}')
    if i<18:s.append(f'theorem table{i} : entropy D1.spec false {i} = hist (counts ordered{i}) (8^17) ∧ entropy D1.spec true {i} = hist (counts free{i}) (8^17) := realTable (by decide) stage{i} chart{i}')
s.append("attribute [local irreducible] hist entropy Lineage.Histogram.counts Lineage.Histogram.cert Lineage.Entropy.higher")
for name,mode,k,side in [('ordered','false',6,1),('free','true',3,2)]:
    for i in range(17):
        x,y=(i,i+1) if i<k else (i+1,i)
        s.append(f'theorem {name}{i}lt : entropy D1.spec {mode} {x} < entropy D1.spec {mode} {y} :=\n  fitLt table{x}.{side} table{y}.{side} {name}_step{i} cert_{name}{y}')
    def allcases(k,ls):
        return ''.join([f'  by_cases h{i} : n = {i}\n  · subst n; exact {name}{i}lt\n' for i in ls])+'  omega'
    s.append(f'theorem {name}Rise (n : ℕ) (h : n < {k}) : entropy D1.spec {mode} n < entropy D1.spec {mode} (n+1) := by\n'+allcases(k,range(k)))
    s.append(f'theorem {name}Fall (n : ℕ) (h : {k} ≤ n) (u : n < 17) : entropy D1.spec {mode} (n+1) < entropy D1.spec {mode} n := by\n'+allcases(k,range(k,17)))
s.append('end Atlas')
Path('Early.lean').write_text('\n'.join(s)+'\n')
