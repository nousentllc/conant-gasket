import Parity
import Signal
open Six Mult Reach
namespace Escape
noncomputable section

def Good (x : F) :=
  ‖x‖ ≤ 1/4 ∧ ‖x (2,2)‖ = 1/4 ∧
  ∀ i j, 2 ≤ i → 2 ≤ j → (i ≠ 2 ∨ j ≠ 2) → ‖x (i,j)‖ ≤ 1/8

theorem smallMul (a b : K) (ha : ‖a‖ ≤ 1/2) (hb : ‖b‖ ≤ 1/4) :
    ‖a*b‖ ≤ 1/8 := by
  rw [norm_mul]
  exact (mul_le_mul ha hb (norm_nonneg _) (by norm_num)).trans (by norm_num)

theorem boundPull (A : Band) (f : Bool) (x : F) (h : ‖x‖ ≤ 1/4)
    (i j : ℕ) (hj : 2 ≤ j) :
    ‖(tensor A (P f)).op x (i,j)‖ ≤ 1/8 := by
  change ‖(tensor A (P f)).run x (i,j)‖ ≤ _
  apply sumBound _ _ _ (by norm_num)
  intro k _
  apply smallMul _ _ _ ((coord _ _).trans h)
  change ‖A.coeff i k.1 * pull f j k.2‖ ≤ _
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans (pHigh _ _ _ hj)

theorem boundMix (e f : Bool) (x : F) (h : ‖x‖ ≤ 1/4)
    (i j : ℕ) (hj : 2 ≤ j) :
    ‖(convolution tau unit).op ((tensor (J e) (P f)).op x) (i,j)‖ ≤ 1/8 := by
  let y := (tensor (J e) (P f)).op x
  change ‖(convolution tau unit).run y (i,j)‖ ≤ _
  apply sumBound _ _ _ (by norm_num)
  rintro ⟨a,b⟩ _
  change ‖convEntry tau (i,j) (a,b) * y (a,b)‖ ≤ _
  by_cases hb : 2 ≤ b
  · rw [norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) ((convolution tau unit).unit _ _)).trans
      (boundPull _ _ _ h _ _ hb)
  · exact smallMul _ _ ((convLe _ _ _).trans (tauY _
      (show 0 < j-b by omega))) ((coord y _).trans (((tensor (J e) (P f)).contraction x).trans h))

theorem jjEntry (e f : Bool) (x : F) (h : Good x)
    (i j a b : ℕ) (hi : 2 ≤ i) (hj : 2 ≤ j)
    (hne : i ≠ 2 ∨ j ≠ 2 ∨ a ≠ 2 ∨ b ≠ 2) :
    ‖Reach.j e i a * Reach.j f j b * x (a,b)‖ ≤ 1/8 := by
  by_cases H : 2 ≤ a ∧ 2 ≤ b ∧ (a ≠ 2 ∨ b ≠ 2)
  · rw [norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) ((tensor (J e) (J f)).unit (i,j) (a,b))).trans
      (h.2.2 _ _ H.1 H.2.1 H.2.2)
  apply smallMul _ _ _ ((coord x _).trans h.1)
  rw [norm_mul]
  by_cases A : a ≤ 2 ∧ (i ≠ 2 ∨ a ≠ 2)
  · exact (mul_le_of_le_one_right (norm_nonneg _) (junit _ _ _)).trans (jHigh _ _ _ hi A.1 A.2)
  · exact (mul_le_of_le_one_left (norm_nonneg _) (junit _ _ _)).trans
      (jHigh _ _ _ hj (by omega) (by omega))

theorem keep (e f : Bool) (x : F) (h : Good x) : Good (op e f x) := by
  let A := tensor (J e) (J f)
  have err (i j : ℕ) (hj : 2 ≤ j) : ‖op e f x (i,j) - A.op x (i,j)‖ ≤ 1/8 := by
    change ‖A.op x (i,j) + (tensor (P e) (P f)).op x (i,j) +
        (convolution tau unit).op ((tensor (J e) (P f)).op x) (i,j) - A.op x (i,j)‖ ≤ _
    rw [add_sub_right_comm,add_sub_cancel_left]
    exact (Padic.nonarchimedean _ _).trans
      (max_le (boundPull _ _ _ h.1 _ _ hj) (boundMix _ _ _ h.1 _ _ hj))
  refine ⟨(concrete e f x).trans h.1,?_,?_⟩
  · let g := fun p : Grid => A.entry (2,2) p * x p
    have val : ‖g (2,2)‖ = 1/4 := by
      change ‖j e 2 2 * j f 2 2 * x (2,2)‖ = _
      rw [norm_mul,norm_mul,jOdd,jOdd,h.2.1,one_mul,one_mul]
    have H : ‖A.op x (2,2) - g (2,2)‖ ≤ 1/8 := by
      change ‖(∑ p ∈ A.support (2,2), g p) - g (2,2)‖ ≤ _
      rw [← Finset.sum_erase_eq_sub (by simp [A,tensor] : (2,2) ∈ A.support (2,2))]
      apply sumBound _ _ _ (by norm_num)
      rintro ⟨a,b⟩ hab
      have ne := (Finset.mem_erase.mp hab).1
      exact jjEntry e f x h 2 2 a b le_rfl le_rfl (by
        by_contra! ha
        exact ne (Prod.ext ha.2.2.1 ha.2.2.2))
    rw [protect _ _ _ (combine _ _ _ _ (err 2 2 le_rfl) H) (by rw [val]; norm_num),val]
  · intro i j hi hj ne
    have U : ‖A.op x (i,j)‖ ≤ 1/8 := by
      change ‖A.run x (i,j)‖ ≤ _
      apply sumBound _ _ _ (by norm_num)
      rintro ⟨a,b⟩ _
      exact jjEntry e f x h i j a b hi hj (by omega)
    simpa using (Padic.nonarchimedean (_ - A.op x (i,j)) (A.op x (i,j))).trans (max_le (err i j hj) U)

theorem persists (x : F) (h : Good x) (w : List (Bool × Bool)) :
    ‖walk x w‖ = 1/4 := by
  induction w generalizing x with
  | nil => exact le_antisymm h.1 (h.2.1 ▸ coord x (2,2))
  | cons d w ih => exact ih _ (keep _ _ x h)
end
end Escape
