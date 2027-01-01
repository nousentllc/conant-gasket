import Init
set_option maxRecDepth 10000
set_option maxHeartbeats 20000000
namespace Lineage
-- Each entry specifies the emitted bit and two unordered daughters.
def gate : Nat → Nat × Nat × Nat
  | 0 => (1,0,3)
  | 1 => (1,11,14)
  | 2 => (1,1,4)
  | 3 => (0,2,5)
  | 4 => (0,12,15)
  | 5 => (1,1,6)
  | 6 => (0,13,16)
  | 7 => (1,21,29)
  | 8 => (1,17,19)
  | 9 => (0,2,7)
  | 10 => (1,17,18)
  | 11 => (1,0,9)
  | 12 => (0,8,10)
  | 13 => (1,20,21)
  | 14 => (0,2,2)
  | 15 => (0,8,8)
  | 16 => (1,1,21)
  | 17 => (1,14,24)
  | 18 => (0,16,16)
  | 19 => (0,15,15)
  | 20 => (1,22,24)
  | 21 => (0,16,23)
  | 22 => (0,30,31)
  | 23 => (1,1,25)
  | 24 => (1,0,27)
  | 25 => (0,15,35)
  | 26 => (1,27,43)
  | 27 => (0,30,32)
  | 28 => (1,26,27)
  | 29 => (1,14,28)
  | 30 => (0,15,33)
  | 31 => (0,8,34)
  | 32 => (0,8,39)
  | 33 => (0,36,37)
  | 34 => (1,17,38)
  | 35 => (0,15,37)
  | 36 => (0,36,36)
  | 37 => (0,15,36)
  | 38 => (0,15,19)
  | 39 => (1,19,41)
  | 40 => (0,4,30)
  | 41 => (1,24,44)
  | 42 => (1,0,40)
  | 43 => (1,27,42)
  | 44 => (0,30,30)
  | _ => (0,36,36)

def paths (s : Nat) : List Nat → Nat
  | [] => 1
  | b::w => if b = (gate s).1 then
      paths (gate s).2.1 w + paths (gate s).2.2 w else 0

-- Exact equality of counts, with common denominator 2^length.
theorem auxiliary (w : List Nat) :
    paths 35 w + paths 36 w = paths 33 w + paths 37 w := by
  cases w with
  | nil => rfl
  | cons b w =>
    simp only [paths, gate]
    split <;> omega

theorem hidden (w : List Nat) :
    paths 25 w + paths 36 w = paths 30 w + paths 33 w := by
  cases w with
  | nil => rfl
  | cons b w =>
    have h := auxiliary w
    simp only [paths, gate]
    split <;> omega

def hit (s : Nat) : Nat := paths s [0,0,0,0,0,0]
theorem pairWitness :
    hit 25 ^ 2 + hit 36 ^ 2 = 4160 ∧
    hit 30 ^ 2 + hit 33 ^ 2 = 2880 := by decide

-- On a random assignment of the two sides, the denominator is 2*8*8.
def side (s j : Nat) (w : List Nat) : Nat :=
  if (gate s).1 = 0 then paths (if j = 0 then (gate s).2.1 else (gate s).2.2) w else 0
def both (s : Nat) (a b : List Nat) : Nat :=
  side s 0 a * side s 1 b + side s 1 a * side s 0 b
def plus (s : Nat) := both s [0,0,0] [0,0,0] + both s [0,0,1] [0,0,1]
def minus (s : Nat) := both s [0,0,0] [0,0,1] + both s [0,0,1] [0,0,0]
def mass (s : Nat) := if s = 36 then 128 else 0
def check (s : Nat) : Bool := plus s == minus s + mass s

theorem finiteTest : (List.range 45).all check = true := by decide

theorem fourCuts (s : Nat) (h : s < 45) : plus s = minus s + mass s := by
  have k := List.all_eq_true.mp finiteTest s (List.mem_range.mpr h)
  exact eq_of_beq k

def total (f : Nat → Nat) : List Nat → Nat
  | [] => 0
  | s::ss => f s + total f ss

theorem mixture (ss : List Nat) (h : ∀ s ∈ ss, s < 45) :
    total plus ss = total minus ss + total mass ss := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    have a := fourCuts s (h s (by simp))
    have b := ih (fun j hj => h j (by simp [hj]))
    simp only [total]
    omega

def forever (s : Nat) := ∀ w : List Nat, 1 ∈ w → paths s w = 0
theorem silent : forever 36 := by
  intro w
  induction w with
  | nil => simp
  | cons b w ih =>
    intro h
    simp only [paths, gate]
    split
    · rename_i e
      subst b
      have k : 1 ∈ w := by simpa using h
      simp [ih k]
    · rfl


def testLive (s : Nat) : Bool :=
  s == 36 || paths s [1] + paths s [0,1] + paths s [0,0,1] +
               paths s [0,0,0,1] != 0
theorem liveChecks : (List.range 45).all testLive = true := by decide
theorem silentIff (s : Nat) (h : s < 45) : forever s ↔ s = 36 := by
  constructor
  · intro f
    have a := List.all_eq_true.mp liveChecks s (List.mem_range.mpr h)
    simpa [testLive, f [1] (by simp), f [0,1] (by simp),
      f [0,0,1] (by simp), f [0,0,0,1] (by simp)] using a
  · intro e
    exact e.symm ▸ silent

-- No statistic of the complete single-path count law can recover silent
-- mass even on this restricted family of equally weighted pairs.
def pairLaw (s t : Nat) (w : List Nat) := paths s w + paths t w
theorem impossible :
    ¬ ∃ f : (List Nat → Nat) → Nat, ∀ s t : Nat, s < 45 → t < 45 →
      f (pairLaw s t) = mass s + mass t := by
  rintro ⟨f,h⟩
  have e : pairLaw 25 36 = pairLaw 30 33 := funext hidden
  have a := h 25 36 (by decide) (by decide)
  have b := h 30 33 (by decide) (by decide)
  rw [e,b] at a
  contradiction

-- A general limitation of one common bias. Two different ordered labelings
-- put their sole mark at 01 vs 10. Branch weights are a,b at both cuts.
def leftLaw (a b : Nat) := (a*b,a*a+b*a+b*b)
def rightLaw (a b : Nat) := (b*a,a*a+a*b+b*b)
theorem commonBias (a b : Nat) : leftLaw a b = rightLaw a b := by
  simp [leftLaw, rightLaw, Nat.mul_comm a b]
theorem independentAxes : (1:Nat)*3 ≠ 2*1 := by decide

end Lineage

