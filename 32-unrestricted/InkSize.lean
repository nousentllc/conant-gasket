import Identity
open Reach Escape Page Ink Six Conant
namespace Ladder
noncomputable section

theorem sumCap (s : ℕ → ℤ) (q m : ℕ) (b : ℤ) (hb : 0 ≤ b)
    (l : q < 2^m) (h : ∀ i < 2^m, s i ≤ b) :
    (∑ i ∈ Finset.range (q+1), s i) ≤ 2^m * b := by
  have r := Finset.sum_le_sum (s:=Finset.range (q+1)) (f:=s) (g:=fun _ => b)
    (fun i hi => h i (by have := Finset.mem_range.mp hi; omega))
  rw [Finset.sum_const,Finset.card_range,nsmul_eq_mul] at r
  exact r.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast l) hb)

theorem scaleUp (b : ℤ) (p : 0 ≤ b) (n : ℕ) : b ≤ 2^n*b :=
  le_mul_of_one_le_left p (one_le_pow₀ (by decide))

theorem frameBound (n : ℕ) :
    ∀ x < 2^n, ∀ y < 2^n, let s := levels 2 (Conant.blank ℤ) n
    s.v x y ≤ 2^(n*n) ∧ s.h x y ≤ 2^(n*n) := by
  induction n with
  | zero =>
    intro x hx y hy
    simp [Conant.blank]
    split_ifs <;> norm_num
  | succ n ih =>
    let s := levels 2 (Conant.blank ℤ) n
    let b := (2:ℤ)^(n*n)
    have p : 0 ≤ b := by unfold b; positivity
    have sm (i : ℕ) (hi : i < 2^(n+1)) : i / 2 < 2^n := by
      rw [pow_succ] at hi
      omega
    have vert (i : ℕ) (hi : i < 2^(n+1)) (q : ℕ) (hq : q < 2^n) :
        stageV 2 s i q ≤ 2^n*b := by
      rw [stageV]
      split
      · exact (ih _ (sm _ hi) q hq).1.trans (scaleUp b p n)
      · exact sumCap _ q n b p hq (fun j hj => (ih _ (sm _ hi) _ hj).2)
    intro x hx y hy
    rw [levels_succ]
    have eq : (2:ℤ)^((n+1)*(n+1)) = 2^(n+1)*(2^n*b) := by
      unfold b
      rw [← pow_add,← pow_add]
      congr 1
      ring
    rw [eq]
    have non : 0 ≤ 2^n*b := by positivity
    constructor
    · exact (vert _ hx _ (sm _ hy)).trans (scaleUp _ non _)
    · change (if y % 2 = 0 then s.h (x/2) (y/2) else
          ∑ i ∈ Finset.range (x+1), stageV 2 s i (y/2)) ≤ _
      split
      · exact ((ih _ (sm _ hx) _ (sm _ hy)).2.trans (scaleUp b p n)).trans (scaleUp _ non _)
      · exact sumCap _ _ _ _ non hx (fun i hi => vert i hi _ (sm _ hy))

theorem countBound (u : Address) : countP u ≤ (2:ℤ)^(u.length + u.length*u.length) := by
  have h := descendant [] u
  simp only [List.nil_append,Inside,show loc [] = (0,0) by rfl] at h
  have l := (Nat.div_eq_zero_iff.mp h.1).resolve_left (by positivity)
  have r := (Nat.div_eq_zero_iff.mp h.2).resolve_left (by positivity)
  rw [pow_add]
  exact sumCap _ _ _ _ (by positivity) r (fun i hi => (frameBound _ _ l i hi).2)

def floorIndex (t : ℕ) := t+t*t+1+6

theorem countFloor (u : Address) :
    64 * dy (floorIndex u.length) ≤ ‖walk Page.blank u (0,0)‖ := by
  rw [Formal.counts,floorIndex,dy,pow_add _ _ 6,← mul_assoc,mul_comm (64:ℝ),mul_assoc]
  norm_num
  apply le_of_not_ge
  intro h
  have dv := (normIff (countP u) _).mp h
  have b := Int.le_of_dvd (show 0 < countP u from positive u) dv
  rw [pow_succ] at b
  linarith [countBound u,positive u]
end
end Ladder
