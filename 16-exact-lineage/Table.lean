import Bits
namespace Atlas
open Lineage Gasket.Lineage Gasket.Settlement
def every (f : Nat → Bool) : Nat → Bool
| 0 => true
| n+1 => f n && every f n

theorem each {f : Nat → Bool} {n : Nat} (p : every f n = true) (i : Nat) (h : i < n) :
    f i = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [every,Bool.and_eq_true] at p
    by_cases a : i = n
    · exact a.symm ▸ p.1
    · exact ih p.2 (by omega)

def get (w x i : Nat) := (x >>> (w*i)) &&& (2^w-1)
def col := get 12

structure Sorter where
  ord : Nat
  back : Nat

def sorted (s : Sorter) (f : Nat → Nat) (i : Nat) :=
  (i == 0 || decide (f (col s.back (i-1)) < f (col s.back i)))

def perm (s : Sorter) (n i : Nat) :=
  decide (col s.ord i < n) && col s.back (col s.ord i) == i &&
  decide (col s.back i < n) && col s.ord (col s.back i) == i

def strict (s : Sorter) (f : Nat → Nat) (n : Nat) :=
  every (perm s n) n && every (sorted s f) n

theorem unique {s : Sorter} {f : Nat → Nat} {n : Nat}
    (p : strict s f n = true) {a b : Nat} (ha : a < n) (hb : b < n)
    (e : f a = f b) : a = b := by
  obtain ⟨p,q⟩ := Bool.and_eq_true_iff.mp p
  let g := fun i => f (col s.back i)
  have row (i : Nat) (hi : i < n) :
      col s.ord i < n ∧ col s.back (col s.ord i) = i := by
    have h := each p i hi
    simp only [perm,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
    exact h.1.1
  have mono (i j : Nat) (l : i < j) (r : j < n) : g i < g j := by
    induction j with
    | zero => omega
    | succ j ih =>
      have t : g j < g (j+1) := by simpa [sorted,g] using each q (j+1) r
      by_cases u : i = j
      · exact u.symm ▸ t
      · exact Nat.lt_trans (ih (by omega) (by omega)) t
  obtain ⟨u,v⟩ := row a ha
  obtain ⟨w,z⟩ := row b hb
  have eq : g (col s.ord a) = g (col s.ord b) := by simp [g,v,z,e]
  rcases Nat.lt_trichotomy (col s.ord a) (col s.ord b) with h|h|h
  · exact False.elim ((Nat.ne_of_lt (mono _ _ h w)) eq)
  · rw [h,z] at v; exact v.symm
  · exact False.elim ((Nat.ne_of_lt (mono _ _ h u)) eq.symm)

structure Graph where
  n : Nat
  width : Nat
  phase : Nat
  bits : Nat
  left : Nat
  right : Nat
  prev : Nat
  sort : Sorter

def tag (g : Graph) := get 2 g.phase
def edge (g : Graph) (i : Nat) (e : Bool) := col (if e then g.right else g.left) i
def word (g : Graph) (i : Nat) := get 24 g.bits i
def values (g : Graph) (i : Nat) : Row := fun j => get 8 (word g i) j.val
def raw (d : Nat) (g : Graph) (i : Nat) (e : Bool) :=
  let k := edge g i e
  let j := Fin.ofNat 3 (tag g i)
  let x := change d j e (values g i)
  decide (k < g.n) && tag g k == (tag g i+1)%3 &&
  values g k 0 == x 0 && values g k 1 == x 1 && values g k 2 == x 2
def isNode (d : Nat) (g : Graph) (i : Nat) :=
  let p := col g.prev i
  (decide (tag g i < 3)) &&
  (if i == 0 then tag g i == 0 && word g i == 65793 else
  decide (p < i) && (edge g p false == i || edge g p true == i)) &&
  ((tag g (col g.sort.back i) == 0) == (decide (i < g.width))) &&
  raw d g i false && raw d g i true

def key (g : Graph) (i : Nat) := 16777216 * tag g i + word g i
def valid (d : Nat) (g : Graph) := decide (0 < g.width ∧ g.width ≤ g.n) &&
  every (isNode d g) g.n && strict g.sort (key g) g.n
end Atlas
