import Nine
import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open Filter
open scoped Topology
namespace Nine

def validRows (d : ℕ) (r : ℕ → List ℕ) : Prop :=
  ∀ i < 81, ok d (r i) p (p i) (mark i) = true

def mean (w f : ℕ → ℝ) := ∑ i ∈ Finset.range 81, w i * f i
def liftP (i : ℕ) : ℝ := p i
def signal (i : ℕ) : ℝ := mark i
def pulled (r : ℕ → List ℕ) (i : ℕ) : ℝ := ((r i).map p).sum

theorem localBalance {d : ℕ} {r : ℕ → List ℕ} (h : validRows d r) (i : ℕ) (hi : i < 81) :
    (d:ℝ) * (liftP i + 5 * 256111) =
      pulled r i + d * 5 * 1514376 * signal i := by
  have H := h i hi
  simp only [ok,Bool.and_eq_true,beq_iff_eq] at H
  unfold liftP pulled signal
  exact_mod_cast H.2

theorem weighted {d : ℕ} {r : ℕ → List ℕ} (h : validRows d r) (w : ℕ → ℝ)
    (hw : ∑ i ∈ Finset.range 81, w i = 1) :
    (d:ℝ) * (mean w liftP + 5 * 256111) =
      mean w (pulled r) + d * 5 * 1514376 * mean w signal := by
  have E : mean w liftP + 5 * 256111 =
      ∑ i ∈ Finset.range 81, w i * (liftP i + 5 * 256111) := by
    simp only [mul_add,Finset.sum_add_distrib,← Finset.sum_mul,hw,one_mul,mean]
  rw [E]
  unfold mean
  rw [Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [mul_left_comm,localBalance h i (Finset.mem_range.mp hi)]
  ring

theorem stationary {d : ℕ} {r : ℕ → List ℕ} (h : validRows d r) (hd : 0 < d)
    (w : ℕ → ℝ) (hw : ∑ i ∈ Finset.range 81, w i = 1)
    (inv : mean w (pulled r) = d * mean w liftP) :
    mean w signal = 256111 / 1514376 := by
  have H := weighted h w hw
  rw [inv] at H
  apply mul_left_cancel₀ (show (d:ℝ) ≠ 0 by positivity)
  linarith

theorem common (x y : ℕ → ℝ)
    (hx : ∑ i ∈ Finset.range 81, x i = 1) (hy : ∑ i ∈ Finset.range 81, y i = 1)
    (ix : mean x (pulled a) = 12 * mean x liftP)
    (iy : mean y (pulled b) = 36 * mean y liftP) :
    mean x signal = 256111 / 1514376 ∧ mean y signal = 256111 / 1514376 := by
  exact ⟨stationary (d:=12) (r:=a) (fun i h => (rows i h).1) (by decide) x hx (by simpa only [Nat.cast_ofNat] using ix),
    stationary (d:=36) (r:=b) (fun i h => (rows i h).2.1) (by decide) y hy (by simpa only [Nat.cast_ofNat] using iy)⟩

theorem split27 (x y : ℝ)
    (hx : x * 13122000000000000 ≤ 30434695721262)
    (hy : 30903630788466 ≤ y * 13122000000000000) :
    35736 / 1000000000 < y-x := by linarith
end Nine
