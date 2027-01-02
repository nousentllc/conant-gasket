import WideEscape

/-!
# Random continuations of a word

`Fr b n g u` is the mean of `g (u ++ w)` over all words `w` of `n` digit pairs below `b`.
`Motion` lists what the proof of Theorem 8.23 needs to know about the sizes along a word.
-/

namespace Wide
noncomputable section

def Fr (b n : ℕ) (g : Word → ℝ) (u : Word) : ℝ := sumW b n (fun w => g (u++w)) / ((b:ℝ)^2)^n

section basic
variable {b : ℕ} (hb : 0 < b)
include hb
theorem apos (n : ℕ) : 0 < ((b:ℝ)^2)^n := by positivity
theorem frMono (n : ℕ) (g h : Word → ℝ) (u : Word) (l : ∀ w, w.length = n → Below b w → g (u++w) ≤ h (u++w)) :
    Fr b n g u ≤ Fr b n h u := div_le_div_of_nonneg_right (sumMono n _ _ l) (apos hb n).le
theorem frConst (n : ℕ) (c : ℝ) (u : Word) : Fr b n (fun _ => c) u = c := by
  rw [Fr,sumConst]; field_simp
theorem frLe (n : ℕ) (g : Word → ℝ) (c : ℝ) (u : Word) (l : ∀ w, w.length = n → Below b w → g (u++w) ≤ c) : Fr b n g u ≤ c :=
  (frMono hb n g (fun _ => c) u l).trans (frConst hb n c u).le
theorem frGe (n : ℕ) (g : Word → ℝ) (c : ℝ) (u : Word) (l : ∀ w, w.length = n → Below b w → c ≤ g (u++w)) : c ≤ Fr b n g u :=
  (frConst hb n c u).ge.trans (frMono hb n (fun _ => c) g u l)
theorem frAppend (m n : ℕ) (g : Word → ℝ) (u : Word) : Fr b (m+n) g u = Fr b m (Fr b n g) u := by
  unfold Fr
  rw [sumAppend]
  have : (fun w => sumW b n (fun v => g (u++w++v))/((b:ℝ)^2)^n) = fun w => (((b:ℝ)^2)^n)⁻¹ * sumW b n (fun v => g (u++(w++v))) := by
    funext w; simp only [List.append_assoc]; rw [div_eq_inv_mul]
  rw [this,sumMul,pow_add]
  have := (apos hb n).ne'; have := (apos hb m).ne'
  field_simp
omit hb in
theorem frAdd (n : ℕ) (g h : Word → ℝ) (u : Word) : Fr b n (fun w => g w + h w) u = Fr b n g u + Fr b n h u := by
  unfold Fr
  rw [← add_div]; congr 1
  have := sumSum (b:=b) n (Finset.univ : Finset Bool) (fun i w => if i then g (u++w) else h (u++w))
  simpa using this
omit hb in
theorem frMul (n : ℕ) (c : ℝ) (g : Word → ℝ) (u : Word) : Fr b n (fun w => c * g w) u = c * Fr b n g u := by
  unfold Fr; rw [sumMul,mul_div_assoc]
theorem frOne (n : ℕ) (g : Word → ℝ) (u w : Word) (nn : ∀ w, 0 ≤ g w) (hw : w.length = n) (hl : Below b w) :
    g (u++w)/((b:ℝ)^2)^n ≤ Fr b n g u :=
  div_le_div_of_nonneg_right (sumOne n (fun w => g (u++w)) (fun _ => nn _) w hw hl) (apos hb n).le
omit hb in
theorem frZero (g : Word → ℝ) (u : Word) : Fr b 0 g u = g u := by simp [Fr,sumW]
end basic

open Classical in
def ind (P : Prop) : ℝ := if P then 1 else 0
theorem ind0 (P : Prop) : 0 ≤ ind P := by unfold ind; split <;> norm_num
theorem ind1 (P : Prop) : ind P ≤ 1 := by unfold ind; split <;> norm_num
theorem indT {P : Prop} (h : P) : ind P = 1 := ite_eq_left h
theorem indF {P : Prop} (h : ¬P) : ind P = 0 := ite_eq_right h
theorem indMono {P Q : Prop} (h : P → Q) : ind P ≤ ind Q := by
  by_cases p : P
  · rw [indT p,indT (h p)]
  · rw [indF p]; exact ind0 Q

/-- Share of the continuations of length `n` along which `val` has reached `k`. -/
def reach (b : ℕ) (val : Word → ℕ) (k n : ℕ) (u : Word) : ℝ := Fr b n (fun w => ind (k ≤ val w)) u

structure Motion (b : ℕ) (val : Word → ℕ) (c : ℝ) : Prop where
  big : 2 ≤ b
  cpos : 0 < c
  mono : ∀ u w, Below b u → Below b w → val u ≤ val (u++w)
  floor : ∀ u n, Below b u → reach b val (val u+4) n u ≤ 1-c

/-! ### Bounded rises -/
variable {b : ℕ} {val : Word → ℕ} {c : ℝ}
theorem Motion.cle (m : Motion b val c) : c ≤ 1 := by
  have := m.floor [] 0 (by simp [Below])
  have z : 0 ≤ reach b val (val []+4) 0 [] := by rw [reach,frZero]; exact ind0 _
  linarith

theorem below_append {b : ℕ} {u w : Word} (h : Below b u) (g : Below b w) : Below b (u++w) := by
  intro d hd; rcases List.mem_append.mp hd with hd|hd
  · exact h d hd
  · exact g d hd

theorem Motion.linear (m : Motion b val c) (J : ℕ) (jump : ∀ u d, Below b u → d.1 < b → d.2 < b → val (u++[d]) ≤ val u + J)
    (r : ℕ) : ∀ j n u, Below b u → val u < j*(J+4)+J → reach b val ((j+r)*(J+4)) n u ≤ (1-c)^r := by
  have hb : 0 < b := by have := m.big; omega
  have q0 : 0 ≤ 1-c := by linarith [m.cle]
  induction r with
  | zero => intro j n u _ _; rw [pow_zero]; exact frLe hb n _ _ u fun w _ _ => ind1 _
  | succ r ih =>
    intro j n u hu lt
    have step : ∀ n u, Below b u → val u < (j+1)*(J+4)+J →
        reach b val ((j+(r+1))*(J+4)) n u ≤ (1-c)^r * reach b val ((j+1)*(J+4)) n u := by
      intro n
      induction n with
      | zero =>
        intro u hu lt
        by_cases g : (j+1)*(J+4) ≤ val u
        · have a := ih (j+1) 0 u hu lt
          rw [show j+1+r = j+(r+1) by ring] at a
          have : reach b val ((j+1)*(J+4)) 0 u = 1 := by rw [reach,frZero,indT g]
          rw [this,mul_one]; exact a
        · have : reach b val ((j+(r+1))*(J+4)) 0 u = 0 := by
            rw [reach,frZero,indF]
            have := Nat.mul_le_mul_right (J+4) (show j+1 ≤ j+(r+1) by omega)
            omega
          rw [this]; exact mul_nonneg (pow_nonneg q0 _) (frGe hb 0 _ 0 u fun w _ _ => ind0 _)
      | succ n jh =>
        intro u hu lt
        by_cases g : (j+1)*(J+4) ≤ val u
        · have a := ih (j+1) (n+1) u hu lt
          rw [show j+1+r = j+(r+1) by ring] at a
          have : reach b val ((j+1)*(J+4)) (n+1) u = 1 := le_antisymm (frLe hb _ _ _ _ fun w _ _ => ind1 _)
            (frGe hb _ _ _ _ fun w _ hw => (indT (g.trans (m.mono u w hu hw))).ge)
          rw [this,mul_one]; exact a
        · unfold reach
          rw [Nat.add_comm n 1,frAppend hb,frAppend hb,← frMul]
          refine frMono hb 1 _ _ u fun w hw hl => ?_
          obtain ⟨d,rfl⟩ := List.length_eq_one_iff.mp hw
          have hd := hl d (by simp)
          have := jump u d hu hd.1 hd.2
          exact jh _ (below_append hu hl) (by omega)
    have f := m.floor u n hu
    have le : reach b val ((j+1)*(J+4)) n u ≤ 1-c := by
      refine (frMono hb n _ _ u fun w _ _ => indMono fun h => ?_).trans f
      have : (j+1)*(J+4) = j*(J+4)+(J+4) := by ring
      omega
    refine (step n u hu (by have : (j+1)*(J+4) = j*(J+4)+(J+4) := by ring
                            omega)).trans ?_
    rw [pow_succ]; exact mul_le_mul_of_nonneg_left le (pow_nonneg q0 _)

/-- **Theorem 8.23(c)**, abstract form. -/
theorem Motion.exponential (m : Motion b val c) (start : val [] = 0) (J : ℕ) (hJ : 1 ≤ J)
    (jump : ∀ u d, Below b u → d.1 < b → d.2 < b → val (u++[d]) ≤ val u + J) (k n : ℕ) :
    reach b val k n [] ≤ (1-c)^(k/(J+4)) := by
  have hb : 0 < b := by have := m.big; omega
  have a := m.linear J jump (k/(J+4)) 0 n [] (by simp [Below]) (by rw [start]; omega)
  rw [Nat.zero_add] at a
  exact (frMono hb n _ _ _ fun w _ _ => indMono fun h => (Nat.div_mul_le_self k (J+4)).trans h).trans a
end
end Wide
