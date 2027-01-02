import FacetTables
/-! # The finite check behind Theorems 5.2 and 5.3

A facet keeps its data in the middle of a long side constant up to the parity of the place.  So a place on a long side has one of eight classes, and
everything can be checked on the shortest member of each family. -/
set_option linter.all false
set_option maxRecDepth 100000
namespace Facets
open Blocks

/-- The class of the place `i` on a long side: the first three, the last three, and the parity in between. -/
def cl (W i : ℕ) : ℕ := bif Nat.blt i 3 then i else bif Nat.ble W (i + 3) then i + 8 - W else 3 + i % 2
/-- The class on a side that is long (`L`) or not. -/
def cls (L : Bool) (W i : ℕ) : ℕ := bif L then cl W i else i
/-- The length of a side. -/
def size (L : Bool) (c K : ℕ) : ℕ := bif L then 2 ^ K + c else c
def start (s : Slab) (W p : ℕ) : ℕ := match s with
  | .fix l _ => l | .cross a _ => a | .left _ => 0 | .right w => 2 * W - w | .pair _ => 2 * p + 1
def width (s : Slab) (W : ℕ) : ℕ := match s with
  | .fix _ w => w | .cross a b => 2 * W - a - b | .left w => w | .right w => w | .pair _ => 2
/-- `p` is a place where the piece can start. -/
def spot (s : Slab) (W p : ℕ) : Bool := match s with
  | .pair c => Nat.beq (cl W p) c && Nat.blt (p + 1) W | _ => Nat.beq p 0
/-- The place `X` of the new grid lies in the piece. -/
def hit (s : Slab) (W X : ℕ) : Bool := match s with
  | .pair c => Nat.ble 1 X && (Nat.beq (cl W ((X - 1) / 2)) c && Nat.blt ((X - 1) / 2 + 1) W)
  | .fix l w => Nat.ble l X && Nat.blt X (l + w)
  | .cross a b => Nat.ble a X && Nat.blt (X + b) (2 * W)
  | .left w => Nat.blt X w
  | .right w => Nat.ble (2 * W) (X + w) && Nat.blt X (2 * W)
/-- The piece fits an old side `(L, c)` and a new side `(L', c')`.  If a side becomes long, its length is `8 + c'` or, for `d = 1`, `16 + c'`. -/
def fits (L : Bool) (c : ℕ) (s : Slab) (L' : Bool) (c' d : ℕ) : Bool := match s with
  | .fix l w => !L && (Nat.ble (l + w) (2 * c) && bif L' then Nat.beq w ((bif Nat.beq d 0 then 8 else 16) + c') else Nat.beq w c')
  | .cross a b => L && (L' && (Nat.beq (c' + a + b) (2 * c) && (Nat.ble a 1 && (Nat.ble b 1 && Nat.ble 1 c'))))
  | .left w => L && (!L' && (Nat.beq w c' && (Nat.beq w 1 || Nat.beq w 3)))
  | .right w => L && (!L' && (Nat.beq w c' && (Nat.beq w 1 || Nat.beq w 3)))
  | .pair _ => L && (!L' && Nat.beq 2 c')
/-- The piece ends at the old side. -/
def outer (c : ℕ) (s : Slab) : Bool := match s with
  | .fix l w => Nat.beq (l + w) (2 * c) | .cross _ b => Nat.beq b 0 | .left _ => false | .right _ => true | .pair _ => false
def spots (s : Slab) (W : ℕ) : List ℕ := (List.range W).filter (spot s W)
/-- Class in the new facet, class of the old cell, and digit, for all places of a piece of the shortest side. -/
def trip (L : Bool) (c : ℕ) (s : Slab) (L' : Bool) : List (ℕ × ℕ × ℕ) :=
  (spots s (size L c 3)).flatMap fun p => (List.range (width s (size L c 3))).map fun i =>
    (cls L' (width s (size L c 3)) i, cls L (size L c 3) ((start s (size L c 3) p + i) / 2), (start s (size L c 3) p + i) % 2)
/-- The classes of the old cells in which the piece ends, if it ends inside. -/
def ends (L : Bool) (c : ℕ) (s : Slab) : List ℕ :=
  (spots s (size L c 3)).map fun p => cls L (size L c 3) ((start s (size L c 3) p + width s (size L c 3)) / 2)
def oddEnd (L : Bool) (c : ℕ) (s : Slab) : Bool :=
  (spots s (size L c 3)).all fun p => Nat.beq ((start s (size L c 3) p + width s (size L c 3)) % 2) 1

/-- The state of a cell by classes. -/
def tab (k : Kind) (i j : ℕ) : ℕ := Nat.shiftRight k.t (8 * (10 * i + j)) % 256
def none : Kind := ⟨false, 0, false, 0, 0, 0⟩
def kindAt (q : ℕ) : Kind := (data.getD q (none, [])).1
def rulesAt (q : ℕ) : List (Slab × Slab × ℕ) := (data.getD q (none, [])).2

/-- The sizes of the new kind belong to one exponent. -/
def expOK (k q : Kind) : Bool :=
  (bif k.LW || k.LH then (!q.LW || k.LW) && ((!q.LH || k.LH) && (!(q.LW && q.LH) || Nat.beq q.d k.d)) else Nat.ble q.d 1) &&
    ((q.LW && q.LH) || Nat.beq q.d 0)
/-- One new facet: its cells have the states in the table, and the lines along its right and lower side are drawn. -/
def ruleOK (k : Kind) (r : Slab × Slab × ℕ) : Bool :=
  match kindAt r.2.2, trip k.LW k.cW r.1 (kindAt r.2.2).LW, trip k.LH k.cH r.2.1 (kindAt r.2.2).LH with
  | q, tw, th => (fits k.LW k.cW r.1 q.LW q.cW 0 && (fits k.LH k.cH r.2.1 q.LH q.cH q.d && (expOK k q && Nat.blt r.2.2 data.length))) &&
    ((tw.all fun a => th.all fun b => Nat.beq (kid a.2.2 b.2.2 (tab k a.2.1 b.2.1)) (tab q a.1 b.1)) &&
    ((outer k.cW r.1 || (oddEnd k.LW k.cW r.1 && (ends k.LW k.cW r.1).all fun i => th.all fun b => Nat.beq (kid 1 b.2.2 (tab k i b.2.1) % 2) 1)) &&
     (outer k.cH r.2.1 || (oddEnd k.LH k.cH r.2.1 && (ends k.LH k.cH r.2.1).all fun j => tw.all fun a => Nat.beq (kid a.2.2 1 (tab k a.2.1 j) / 2 % 2) 1))))
/-- The new facets fill the double. -/
def covers (k : Kind) (rs : List (Slab × Slab × ℕ)) : Bool :=
  (List.range (2 * size k.LW k.cW 3)).all fun X => match rs.filter (fun r => hit r.1 (size k.LW k.cW 3) X) with
    | rx => (List.range (2 * size k.LH k.cH 3)).all fun Y => rx.any fun r => hit r.2.1 (size k.LH k.cH 3) Y
/-- Inside no line is drawn, on the left and the upper side all lines are. -/
def linesOK (k : Kind) : Bool :=
  (List.range (bif k.LW then 8 else k.cW)).all fun i => (List.range (bif k.LH then 8 else k.cH)).all fun j =>
    Nat.beq (tab k i j % 2) (bif Nat.beq i 0 then 1 else 0) && Nat.beq (tab k i j / 2 % 2) (bif Nat.beq j 0 then 1 else 0)
def formOK (k : Kind) : Bool := Nat.ble 1 k.cW && (Nat.ble 1 k.cH && ((!k.LW || Nat.ble k.cW 2) && (!k.LH || Nat.ble k.cH 2)))
def kindOK (e : Kind × List (Slab × Slab × ℕ)) : Bool := formOK e.1 && (linesOK e.1 && (e.2.all (ruleOK e.1) && covers e.1 e.2))

theorem ok0 : data0.all kindOK = true := by decide +kernel
theorem ok1 : data1.all kindOK = true := by decide +kernel
theorem ok2 : data2.all kindOK = true := by decide +kernel
theorem ok3 : data3.all kindOK = true := by decide +kernel
theorem ok4 : data4.all kindOK = true := by decide +kernel
theorem ok5 : data5.all kindOK = true := by decide +kernel
theorem ok6 : data6.all kindOK = true := by decide +kernel
theorem ok7 : data7.all kindOK = true := by decide +kernel
theorem ok8 : data8.all kindOK = true := by decide +kernel
theorem all_ok : data.all kindOK = true := by
  simp only [data, List.all_append, ok0, ok1, ok2, ok3, ok4, ok5, ok6, ok7, ok8, Bool.and_true]
end Facets
