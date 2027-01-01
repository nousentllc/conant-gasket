import Scale
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six
namespace FixedTrial
noncomputable section
set_option maxHeartbeats 2000000

structure LocalData (v s : Address → ℕ) : Prop where
  value : ∀ u, ‖walk Page.blank u‖ = dy (v u)
  depth : ∀ u, v u ≤ (u.length+1)^2 + (u.length+1)
  width : ∀ u, s u ≤ 6*(u.length+1)
  budget : ∀ u, ∃ a, topAt 26 (walk Page.blank u) a ∧
    64 * dy (v u + 15*(u.length+1)) ≤ max ‖walk Page.blank u a‖ (cap 26 (walk Page.blank u))
  step : ∀ u (d : Digit), v u ≤ v (u++[d]) ∧
    s (u++[d]) ≤ (s u - 1) + (v (u++[d]) - v u)
  escape : ∀ u k, s u = 0 → v u ≤ k → Live (B k) u →
    ∃ w : Word 8, v u < v (u ++ List.ofFn w)

variable {v s : Address → ℕ}
theorem extend (H : LocalData v s) (u w : Address) :
    v u ≤ v (u++w) ∧ s (u++w) ≤ (s u - w.length) + (v (u++w) - v u) := by
  induction w generalizing u with
  | nil => simp
  | cons d w ih =>
    obtain ⟨a,b⟩ := H.step u d
    obtain ⟨c,f⟩ := ih (u++[d])
    rw [List.append_assoc,List.singleton_append] at c f
    rw [List.length_cons]
    omega

def score (v s : Address → ℕ) (m : ℕ) (u : Address) :=
  if v u ≤ m then s u + 2*(m+1-v u) else 0

theorem rankOf (H : LocalData v s) {m k : ℕ} (mk : m ≤ k) :
    Rank (B k) (safe m Page.blank) (score v s m) := by
  constructor
  intro u e f
  obtain ⟨a,t,h⟩ := f
  have b := t u.length
  rw [(cellEq _ _).mp h,H.value] at b
  have vm : v u ≤ m := by
    by_contra! g
    have z : dy (v u) ≤ dy (m+1) := pow_le_pow_of_le_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num) g
    have p := dypos m
    have y := b.trans z
    unfold dy at y p
    rw [pow_succ] at y
    linarith
  have aux (w : Word 8) := extend H u (List.ofFn w)
  unfold score
  refine ⟨by split <;> omega,?_,?_⟩
  · intro w
    have z := aux w
    rw [List.length_ofFn] at z
    split_ifs <;> omega
  · by_cases h0 : s u = 0
    · obtain ⟨w,hw⟩ := H.escape u k h0 (vm.trans mk) e
      refine ⟨w,?_⟩
      have z := aux w
      rw [List.length_ofFn] at z
      split_ifs <;> omega
    · let w : Word 8 := fun _ => (false,false)
      refine ⟨w,?_⟩
      have z := aux w
      rw [List.length_ofFn] at z
      split_ifs <;> omega

theorem inputsOf (H : LocalData v s) : Inputs := by
  intro k u h
  let m := v u + 15*(u.length+1)
  have mk : m ≤ k := by
    unfold m
    nlinarith [H.depth u]
  obtain ⟨a,t,g⟩ := H.budget u
  refine ⟨m,score v s m,a,rankOf H mk,?_,t,g⟩
  have b := H.width u
  unfold score m
  split <;> omega

theorem blankArea (H : LocalData v s) (k j : ℕ) (h : 17*(A^j)^2 ≤ k) :
    (volume (Share.region k)).toReal ≤ factor^j := area (inputsOf H) k j h
#print axioms FixedTrial.blankArea
