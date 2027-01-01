import GraphProof
namespace Atlas
def child (q : Types) (i : Nat) (e : Bool) := col (if e then q.r else q.l) i
def daughter (q : Types) (i j : Nat) :=
  child q (child q (child q i (j.testBit 2)) (j.testBit 1)) (j.testBit 0)
def outputs (q : Types) (i : Nat) := (List.range 8).map (daughter q i)
def grouping (_g : Graph) (q r : Types) (i : Nat) := label r (col q.reps i)
def projection (g : Graph) (q r : Types) := (List.range q.width).map (grouping g q r)
def edges (q : Types) := (List.range q.width).map (outputs q)
theorem reverseData : edges D2.ordered = Lineage.Reverse.edges ∧
    projection D2.g D2.ordered D2.free = Lineage.Reverse.projection := by decide +kernel

def flight (q : Types) (a : Nat) : Nat → Nat → Nat
  | 0, i => i
  | k+1,i => daughter q (flight q a k i) (get 3 a k)

def awake (q : Types) (i : Nat) : Bool :=
  (tint q i).2 || (tint q (child q i false)).2 || (tint q (child q i true)).2 ||
  (tint q (child q (child q i false) false)).2 || (tint q (child q (child q i false) true)).2 ||
  (tint q (child q (child q i true) false)).2 || (tint q (child q (child q i true) true)).2

structure Sample where
  graph : Graph
  types : Types
  free : Types
  sink : Nat
  fromRoot : Nat
  toRoot : Nat
  scale : Nat
  low : Nat
  high : Nat
def H (c : Sample) := get 256 c.scale
def admissible (c : Sample) (i : Nat) := i < c.types.width ∧ i ≠ c.sink
instance (c : Sample) (i : Nat) : Decidable (admissible c i) := by unfold admissible; infer_instance

def checkLine (c : Sample) (i : Nat) :=
  let q := c.types
  let out := outputs q i
  let m := (out.map (H c)).sum
  out.all (fun j => decide (j < q.width)) &&
  (if i == c.sink then out.all (· == i) && !(awake q i) && H c i == 0 else
    (flight q (get 21 c.fromRoot i) 7 0 == i) &&
    (flight q (get 12 c.toRoot i) 4 i == 0) &&
    decide (0 < H c i) && decide (c.low * H c i ≤ 100000000000 * m) &&
    decide (100000000000 * m ≤ c.high * H c i)) &&
  ((grouping c.graph q c.free i == grouping c.graph q c.free c.sink) == (i == c.sink) ||
   decide (q.width ≤ c.sink))

def witness (c : Sample) :=
  let q := c.types
  decide (admissible c 0) && awake q 0 && label q 0 == 0 &&
  every (checkLine c) q.width &&
  every (fun i => (tag c.graph i != 0 ||
    label c.free i == grouping c.graph q c.free (label q i))) c.graph.n
