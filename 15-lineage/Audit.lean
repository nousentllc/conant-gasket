import Exchange
import Bridge
import Ordered
import Unordered
import Rates

/- Independent executable audit. Enumerates ONE binary cut at a time.
Each of eight 3-bit slots stores all fields of a prefix corner. The
current corner is slot 0. A set index bit selects the lower slice.
A pair (L,H) on one axis splits into the four slots
L, L+route(L), H+route(L), H+route(L)+route(H).
Reduce at child 2 or 3 by summing everything strictly to its left. -/
namespace Audit
open Lineage.Histogram
abbrev State := Nat × Nat

def cut (direction : Nat) (s : State) (e : Nat) : State := Id.run do
  let (j,x) := s
  let a := 2^j
  let b := 2^((j+direction)%3)
  let route := fun u : Nat => if u &&& a == 0 then 0 else b
  let mut z := 0
  for i in [0:8] do
    if i &&& a == 0 then
      let l := (x >>> (3*(i+a))) &&& 7
      let h := (x >>> (3*i)) &&& 7
      let row := #[l,l ^^^ route l,h ^^^ route l,h ^^^ route l ^^^ route h]
      let mut low := 0
      for k in [0:2+e] do low := low ^^^ row[k]!
      z := z ||| (low <<< (3*(i+a))) ||| (row[2+e]! <<< (3*i))
  return ((j+1)%3,z)

-- Independently evaluate the kernel-verified physical update on each slot.
def checkedCut (dir : Nat) (s : State) (e : Nat) : Nat := Id.run do
  let g : Gasket.Network.Graph 3 := fun j k => if (j.val+dir)%3 == k.val then 1 else 0
  let state : Gasket.Lineage.Corners 3 := fun l y =>
    s.2.testBit (3*((y 0).toNat + 2*(y 1).toNat + 4*(y 2).toNat)+l.val)
  let next := Gasket.Lineage.update g (Fin.ofNat 3 s.1) (e==1) state
  let mut r := 0
  for a in [0:8] do
    for l in List.finRange 3 do
      if next l (fun j => a.testBit j.val) then r := r + 2^(3*a+l.val)
  return r

structure G where
  states : Array State
  links : Array (Nat × Nat)

def build (dir : Nat) : IO G := do
  let mut xs : Array State := #[(0,7)]
  let mut ix : Std.HashMap State Nat := (∅ : Std.HashMap State Nat).insert (0,7) 0
  let mut pairs := #[]
  for i in [0:10000] do
    if i == xs.size then return ⟨xs,pairs⟩
    let a := cut dir xs[i]! 0
    let b := cut dir xs[i]! 1
    if checkedCut dir xs[i]! 0 != a.2 || checkedCut dir xs[i]! 1 != b.2 then
      throw (IO.userError "physical update mismatch")
    for y in [a,b] do
      if !ix.contains y then
        ix := ix.insert y xs.size
        xs := xs.push y
    pairs := pairs.push (ix[a]!,ix[b]!)
  throw (IO.userError "state search truncated")

def compression (raw : Array Nat) : Array Nat := Id.run do
  let mut ix : Std.HashMap Nat Nat := ∅
  let mut r := #[]
  for a in raw do
    if !ix.contains a then ix := ix.insert a ix.size
    r := r.push ix[a]!
  return r

def classes (g : G) (swap : Bool) : IO (Array Nat) := do
  let mut u := g.states.map Prod.fst
  for depth in [1:g.states.size+2] do
    let mut keys := #[]
    for i in [0:g.states.size] do
      let (j,v) := g.states[i]!
      let (a,b) := g.links[i]!
      let (p,q) := Lineage.Machine.both swap u[a]! u[b]!
      keys := keys.push (((p*g.states.size+q)*3+j)*2+((v >>> j) &&& 1))
    let t := compression keys
    if t == u then
      IO.println s!"swap={swap} stable at cut depth {depth-1}"
      return t
    u := t
  throw (IO.userError "refinement did not stabilize")

def count (g : G) (u : Array Nat) (v : Array Nat) : Array Nat := Id.run do
  let mut bins := Array.replicate g.states.size 0
  for i in [0:g.states.size] do
    if g.states[i]!.1 == 0 then bins := bins.set! u[i]! (bins[u[i]!]! + v[i]!)
  return bins

def sweep (g : G) (v : Array Nat) : Array Nat := Id.run do
  let mut w := v
  for _ in [0:3] do
    let mut b := Array.replicate g.states.size 0
    for i in [0:g.states.size] do
      if w[i]! > 0 then
        let (p,q) := g.links[i]!
        b := b.set! p (b[p]! + w[i]!)
        b := b.set! q (b[q]! + w[i]!)
    w := b
  return w

def ordered : Array Data := #[ordered0,ordered1,ordered2,ordered3,ordered4,ordered5,ordered6,ordered7,ordered8,ordered9,ordered10,ordered11,ordered12,ordered13,ordered14,ordered15,ordered16,ordered17]
def free : Array Data := #[free0,free1,free2,free3,free4,free5,free6,free7,free8,free9,free10,free11,free12,free13,free14,free15,free16,free17]

def ensure (b : Bool) (msg : String) : IO Unit := do
  unless b do throw (IO.userError msg)

def audit (dir : Nat) : IO Unit := do
  let g ← build dir
  let u ← classes g false
  let w ← classes g true
  let ids := (Array.range g.states.size).filter (fun i => g.states[i]!.1 == 0)
  let sizes := fun (c : Array Nat) => (ids.map fun i => c[i]!).toList.eraseDups.length
  IO.println s!"direction={dir} states={g.states.size} boundary={ids.size} ordered={sizes u} free={sizes w}"
  ensure ((ids.size,sizes u,sizes w) == (if dir == 1 then (961,367,45) else (232,20,5))) "partition counts"
  -- Greatest invariant subset whose emissions are always zero.
  let mut dark := g.states.map (fun s => s.2 &&& (2^s.1) == 0)
  for _ in [0:g.states.size+1] do
    let p := (Array.range g.states.size).map fun i =>
      dark[i]! && dark[g.links[i]!.1]! && dark[g.links[i]!.2]!
    if p == dark then break
    dark := p
  let zz := ids.filter (fun i => dark[i]!)
  ensure (zz.size == (if dir == 1 then 21 else 0)) "silence count"
  let labels := (ids.map (fun i => u[i]!)).toList.eraseDups.toArray
  let groups := (ids.map (fun i => w[i]!)).toList.eraseDups.toArray
  let mut im : Std.HashMap Nat Nat := ∅
  for i in [0:labels.size] do im := im.insert labels[i]! i
  let mut rows : Std.HashMap Nat (List Nat) := ∅
  let mut proj : Std.HashMap Nat Nat := ∅
  for i in ids do
    let mut children := [i]
    for _ in [0:3] do
      children := children.flatMap fun x => [g.links[x]!.1,g.links[x]!.2]
    let edge := children.map fun x => im[u[x]!]!
    let a := im[u[i]!]!
    let b := groups.idxOf w[i]!
    ensure (rows.getD a edge == edge && proj.getD a b == b) "inconsistent quotient"
    rows := rows.insert a edge
    proj := proj.insert a b
  let quotient := (List.range labels.size).map fun a => rows[a]!
  let projection := (List.range labels.size).map fun a => proj[a]!
  IO.FS.writeFile s!"evidence/graph{dir}.json" s!"[{quotient},{projection}]\n"
  if dir == 2 then
    ensure (quotient == Lineage.Reverse.edges && projection == Lineage.Reverse.projection)
      "reverse certificate"
    IO.println "Reverse transition and projection certificates matched."
    return
  let z := zz[0]!
  let mut v := (Array.replicate g.states.size 0).set! 0 1
  for t in [0:102] do
    let next := sweep g v
    ensure (v.toList.sum == 8^t) s!"mass {t} {v.toList.sum} vs {8^t}"
    if t ≤ 17 || t == 100 then
      for (c,ds) in [(u,ordered),(w,free)] do
        let bins := count g c v
        let sink := c[z]!
        let lbl := (ids.map (fun i => c[i]!)).toList.eraseDups
        ensure (ids.all fun i => (c[i]! == sink) == dark[i]!) "silent class"
        if t ≤ 17 then
          let a := (bins.toList.filter (· > 0)).map (· * 8^(17-t))
          ensure (a.mergeSort == counts ds[t]!) s!"histogram {t}"
        if t == 17 || (t == 100 && c == u) then
          let ns := count g c next
          let pairs := (lbl.filter (· != sink)).map (fun i => (bins[i]!,ns[i]!))
          if t == 17 then
            ensure (bins[sink]! == 408111581879139) "silent mass"
            ensure (pairs == (if c == u then orderedTail else freeTail)) "tail seed"
          if c == u then ensure (pairs == (if t == 17 then data17 else data100)) "growth seed"
    v := next
  IO.println "All 36 histograms, both tail vectors and both growth vectors matched."
end Audit
def main : IO Unit := do
  Audit.audit 1
  Audit.audit 2
