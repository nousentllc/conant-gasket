import R18Escape
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six FixedTrial
namespace R18
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 4096

def UnitJump : Prop := ∀ (u : Address) (d : Digit), val (u++[d]) ≤ val u + 1
def Burst (b : ℕ) : Prop := ∀ u w : Address, val (u++w) ≤ val u + w.length + b

theorem fromUnit (h : UnitJump) : Burst 0 := by
  intro u w
  induction w using List.reverseRecOn with
  | nil => simp
  | append_singleton w d ih =>
    rw [← List.append_assoc,List.length_append,List.length_singleton]
    have := h (u++w) d
    omega

theorem initialVal : val [] = 0 := by
  have h := depthTest []
  simp only [List.length_nil,Nat.zero_add,Nat.zero_mul,value] at h
  by_contra! a
  exact h (down (by omega))

theorem initialPot : pot [] = 0 := by
  apply Nat.eq_zero_of_le_zero
  apply smallPot
  rw [initialVal]
  intro k
  change ‖Page.init k + Mult.tau k‖ ≤ _
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · unfold Page.init
    split
    · subst k; simp [rad,dy]
    · rw [norm_zero]; exact (dypos _).le
  · exact (Mult.decays k).trans (down (by unfold rad; omega))

theorem suffix (u : Address) :
    ∃ a w : Address, u = a++w ∧ pot u + w.length + val a ≤ 1 + val u := by
  induction u using List.reverseRecOn with
  | nil => exact ⟨[],[],rfl,by simp [initialPot]⟩
  | append_singleton u d ih =>
    obtain ⟨l,h⟩ := drift u d
    by_cases s : pot u = 0
    · exact ⟨u,[d],rfl,by rw [List.length_singleton]; omega⟩
    obtain ⟨a,w,e,b⟩ := ih
    refine ⟨a,w++[d],by rw [← List.append_assoc,e],?_⟩
    rw [List.length_append,List.length_singleton]
    omega

theorem boundedPot {b : ℕ} (h : Burst b) (u : Address) : pot u ≤ b+1 := by
  obtain ⟨a,w,e,t⟩ := suffix u
  have f := h a w
  rw [← e] at f
  omega

theorem topBudget (u : Address) (p : pot u ≤ 23) :
    ∃ a, topAt 26 (X u) a ∧
      64 * dy (val u+6) ≤ max ‖X u a‖ (cap 26 (X u)) := by
  obtain ⟨a,t⟩ := chooseTop 26 (X u)
  obtain ⟨i,e,_⟩ := peak u
  have r : rad i ≤ 26 := by
    by_contra! g
    exact (strictDy _).not_ge (e.symm.le.trans ((minimal u i).trans (down (by omega))))
  refine ⟨a,t,le_trans ?_ (le_max_left _ _)⟩
  apply le_trans _ (t.2 i r)
  rw [e]
  unfold dy
  rw [pow_add]
  exact le_of_eq (by ring)

def stride : ℕ := 8*blocks 1
theorem fixedEpoch {b : ℕ} (H : Burst b) (hb : b ≤ 22) (k : ℕ) (u : Address)
    (hu : u.length + b + 6 ≤ k) (D : ℝ) (d : 0 ≤ D)
    (base : ∀ w : Address, w.length = u.length + stride → part (B k) w ≤ D * mass w) :
    part (B k) u ≤ factor * D * mass u := by
  have high := H [] u
  rw [List.nil_append,initialVal] at high
  have p : pot u ≤ 23 := (boundedPot H u).trans (by omega)
  obtain ⟨a,t,g⟩ := topBudget u p
  let m := val u+6
  have h := rankOf localData (show m ≤ k by unfold m; omega)
  have hr : score val pot m u ≤ 38*1 := by unfold score m; split <;> omega
  have u0 : 0 ≤ mass u := positiveProb _
  have s : saving * mass u ≤ part (safe m Page.blank) u := by
    unfold part mass prob
    rw [restartFloor,mul_comm saving]
    exact mul_le_mul_of_nonneg_left (floorAt t m g) ENNReal.toReal_nonneg
  have z := tailBound h (measurableB k) (FloorBound.measurable _ _) D d (blocks 1) u base
  unfold factor
  linarith only [z,mul_le_mul_of_nonneg_left s d,
    mul_le_mul_of_nonneg_right (small _ _ hr) (mul_nonneg d u0)]

theorem iterateFixed {b : ℕ} (H : Burst b) (hb : b ≤ 22) (k j : ℕ) (u : Address)
    (h : u.length + stride*j + b + 6 ≤ k) : part (B k) u ≤ factor^j * mass u := by
  induction j generalizing u with
  | zero => rw [pow_zero,one_mul]; exact mono Set.inter_subset_right
  | succ j ih =>
    rw [Nat.mul_succ] at h
    rw [pow_succ' factor]
    apply fixedEpoch H hb k u (by omega) _ (pow_nonneg rangeFactor.1 j)
    intro w hw
    exact ih w (by omega)

theorem exponential {b : ℕ} (H : Burst b) (hb : b ≤ 22) (k j : ℕ)
    (h : stride*j+b+6 ≤ k) : (volume (Share.region k)).toReal ≤ factor^j := by
  rw [Share.areaLaw]
  have r := iterateFixed H hb k j [] (by simpa using h)
  simpa [part,mass,emptyCell,prob,paired.one] using r

theorem unitExponential (H : UnitJump) (k j : ℕ) (h : stride*j+6 ≤ k) :
    (volume (Share.region k)).toReal ≤ factor^j :=
  exponential (fromUnit H) (by decide) k j h
#print axioms R18.exponential
#print axioms R18.unitExponential
