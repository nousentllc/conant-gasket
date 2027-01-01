import Concentration
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six
namespace FixedTrial
noncomputable section
set_option maxHeartbeats 2200000

def blocks (n : ℕ) := 131072 * (38*n+132)
theorem half (m : ℕ) (hm : (m:ℝ)*(1/131072) = 1) : q^m ≤ 1/2 := by
  have a : q^m * (1+1/131072)^m ≤ 1 := by
    rw [← mul_pow]
    apply pow_le_one₀ (mul_nonneg qp (by norm_num))
    norm_num [q]
  have b : (2:ℝ) ≤ (1+1/131072)^m := by
    have f := one_add_mul_le_pow (show (-2:ℝ) ≤ 1/131072 by norm_num) m
    rw [hm] at f
    linarith only [f]
  exact (le_div_iff₀ (by norm_num : (0:ℝ)<2)).mpr
    ((mul_le_mul_of_nonneg_left b (pow_nonneg qp m)).trans a)

theorem small (n r : ℕ) (hr : r ≤ 38*n) :
    q^(blocks n) * 2^r ≤ saving/2 := by
  have hh := half 131072 (by norm_num)
  have c := (le_div_iff₀ (by norm_num : (0:ℝ)<2)).mp hh
  unfold blocks
  rw [pow_mul,pow_add,mul_right_comm]
  have h : (q^131072)^(38*n) * 2^r ≤ 1 := by
    apply (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) hr)
      (pow_nonneg (pow_nonneg qp _) _)).trans
    rw [← mul_pow]
    exact pow_le_one₀ (mul_nonneg (pow_nonneg qp _) (by norm_num)) c
  apply (mul_le_mul_of_nonneg_right h (pow_nonneg (pow_nonneg qp _) _)).trans
  rw [one_mul]
  apply (pow_le_pow_left₀ (pow_nonneg qp _) hh 132).trans
  norm_num [saving]

def Inputs : Prop := ∀ (k : ℕ) (u : Address), 17*(u.length+1)^2 ≤ k →
  ∃ (m : ℕ) (r : Address → ℕ) (a : Grid),
    Rank (B k) (safe m Page.blank) r ∧ r u ≤ 38*(u.length+1) ∧
    topAt 26 (walk Page.blank u) a ∧
    64 * dy m ≤ max ‖walk Page.blank u a‖ (cap 26 (walk Page.blank u))

theorem epoch (H : Inputs) (k : ℕ) (u : Address) (hu : 17*(u.length+1)^2 ≤ k)
    (D : ℝ) (d : 0 ≤ D)
    (base : ∀ v : Address, v.length = u.length + 8*blocks (u.length+1) →
      part (B k) v ≤ D * mass v) :
    part (B k) u ≤ factor * D * mass u := by
  obtain ⟨m,r,a,h,hr,t,g⟩ := H k u hu
  have p : 0 ≤ mass u := positiveProb _
  have s : saving * mass u ≤ part (safe m Page.blank) u := by
    unfold part mass prob
    rw [restartFloor,mul_comm saving]
    exact mul_le_mul_of_nonneg_left (floorAt t m g) ENNReal.toReal_nonneg
  have b := tailBound h (measurableB k) (FloorBound.measurable _ _) D d _ u base
  unfold factor
  linarith only [b,mul_le_mul_of_nonneg_left s d,
    mul_le_mul_of_nonneg_right (small _ _ hr) (mul_nonneg d p)]

def A : ℕ := 1+8*131072*170
theorem iter (H : Inputs) (k j : ℕ) (u : Address)
    (hu : 17*(A^j*(u.length+1))^2 ≤ k) :
    part (B k) u ≤ factor^j * mass u := by
  induction j generalizing u with
  | zero =>
    rw [pow_zero,one_mul]
    exact mono Set.inter_subset_right
  | succ j ih =>
    rw [pow_succ' factor]
    have a : 1 ≤ A := by unfold A; omega
    have b : u.length+1 ≤ A^(j+1)*(u.length+1) := Nat.le_mul_of_pos_left _ (pow_pos a _)
    apply epoch H k u ((Nat.mul_le_mul_left 17 (Nat.pow_le_pow_left b 2)).trans hu)
      _ (pow_nonneg rangeFactor.1 j)
    intro v hv
    apply ih
    apply le_trans _ hu
    apply Nat.mul_le_mul_left
    apply Nat.pow_le_pow_left
    rw [pow_succ,mul_assoc]
    apply Nat.mul_le_mul_left
    unfold blocks at hv
    unfold A
    omega

theorem area (H : Inputs) (k j : ℕ) (h : 17*(A^j)^2 ≤ k) :
    (volume (Share.region k)).toReal ≤ factor^j := by
  rw [Share.areaLaw]
  have b := iter H k j [] (by simpa using h)
  simpa [part,mass,emptyCell,prob,paired.one] using b
#print axioms FixedTrial.area
