import TailBlock
open Reach Escape Page Ink MeasureTheory FloorBound
namespace Ladder
noncomputable section

def waitSteps (D : ℕ) := 4^D * D
def factor : ℝ := 1-saving/2
def scale : ℕ := 10*4^64

theorem rangeFactor : 0 ≤ factor ∧ factor < 1 := by norm_num [factor,saving]

theorem progress {k D : ℕ} (h : accessibleWithin k D) :
    prob (B k) / 2 ≤ prob (covered k (waitSteps D)) := by
  have a := (repeated h (4^D)).trans (mul_le_mul_of_nonneg_right (halve D) (positiveProb _))
  unfold waitSteps
  linarith

theorem advanceLevel {k D : ℕ} (h : accessibleWithin k D) (m : ℕ)
    (km : k ≤ m) (bound : floorIndex (waitSteps D) ≤ m) :
    prob (B m) ≤ factor * prob (B k) := by
  have a := shrink k (waitSteps D) m km bound
  have b := mul_le_mul_of_nonneg_left (progress h) savingPos.le
  unfold factor
  linarith

def checkpoints (d : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => let k := checkpoints d j
           max (k+1) (floorIndex (waitSteps (d k)))

theorem rising (d : ℕ → ℕ) : StrictMono (checkpoints d) := by
  apply strictMono_nat_of_lt_succ
  intro j
  rw [checkpoints]
  exact Nat.lt_of_succ_le (le_max_left _ _)

theorem byLevel (d : ℕ → ℕ) (h : ∀ k, accessibleWithin k (d k)) (j : ℕ) :
    prob (B (checkpoints d j)) ≤ factor^j := by
  induction j with
  | zero =>
    rw [pow_zero]
    have a := mono (Set.subset_univ (B (checkpoints d 0)))
    simpa [prob,paired.one] using a
  | succ j ih =>
    rw [pow_succ',checkpoints]
    exact (advanceLevel (h _) _ (Nat.le_succ _ |>.trans (le_max_left _ _))
      (le_max_right _ _)).trans (mul_le_mul_of_nonneg_left ih rangeFactor.1)

theorem later (d : ℕ → ℕ) (h : ∀ k, accessibleWithin k (d k)) (j k : ℕ)
    (b : checkpoints d j ≤ k) : prob (B k) ≤ factor^j := by
  refine le_trans (mono ?_) (byLevel d h j)
  rw [Formal.events,Formal.events]
  exact decreasing (Nat.succ_le_succ b)

theorem halfAux (p : ℝ) (m : ℕ) (hp : 0 ≤ 1-p/2) (h : 0 < p)
    (eq : (m:ℝ)*(p/2) = 1) : (1-p/2)^m ≤ 1/2 := by
  have a : (1-p/2)^m * (1+p/2)^m ≤ 1 := by
    rw [← mul_pow]
    exact pow_le_one₀ (mul_nonneg hp (by positivity)) (by nlinarith)
  have b : 2 ≤ (1+p/2)^m := by
    have f := one_add_mul_le_pow (show -(2:ℝ) ≤ p/2 by linarith) m
    linarith
  exact (le_div_iff₀ (by norm_num : (0:ℝ)<2)).mpr
    ((mul_le_mul_of_nonneg_left b (pow_nonneg hp m)).trans a)

theorem halfScale : factor^scale ≤ 1/2 :=
  by
    unfold factor
    apply halfAux
    · norm_num [saving]
    · norm_num [saving]
    · norm_num [saving,scale]

theorem dyadic (d : ℕ → ℕ) (h : ∀ k, accessibleWithin k (d k)) (r k : ℕ)
    (b : checkpoints d (scale*r) ≤ k) : prob (B k) ≤ dy r := by
  refine (later d h _ _ b).trans ?_
  rw [pow_mul]
  exact pow_le_pow_left₀ (pow_nonneg rangeFactor.1 _) halfScale _
end
end Ladder
