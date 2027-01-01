import R18State
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult
namespace R18
noncomputable section
set_option maxHeartbeats 1800000
def Drops (A : Band) := ∀ k i, i ≤ k → 3 ≤ k → ‖A.coeff k i‖ ≤ dy (k-3)
theorem dj (e : Bool) : Drops (J e) := fun k i h t => jdec e k i _ (by omega) h
theorem dp (e : Bool) : Drops (P e) := fun k i _ t => pdec e k i _ (by omega)

theorem term {x y : K} {a b c : ℕ} (hx : ‖x‖ ≤ dy a) (hy : ‖y‖ ≤ dy b)
    (h : c ≤ a+b) : ‖x*y‖ ≤ dy c := by
  rw [norm_mul]
  apply (mul_le_mul hx hy (norm_nonneg _) (dypos _).le).trans
  rw [show dy a * dy b = dy (a+b) by unfold dy; rw [pow_add]]
  exact down h

theorem tensorTail {A B : Band} (ha : Drops A) (hb : Drops B)
    {x : F} {v s : ℕ} (h : Tail x v s) : Tail ((tensor A B).op x) v (s-1) := by
  intro k
  change ‖(tensor A B).run x k‖ ≤ _
  apply sumBound _ _ _ (dypos _).le
  intro i _
  have b := h i
  by_cases l : rad k < rad i ∨ rad k ≤ 3
  · exact term (a:=0) (by simpa [dy] using (tensor A B).unit k i) b (by omega)
  have f : ‖(tensor A B).entry k i‖ ≤ dy (rad k - 3) := by
    change ‖A.coeff k.1 i.1 * B.coeff k.2 i.2‖ ≤ _
    rw [norm_mul]
    unfold rad at *
    rcases le_total k.1 k.2 with e|e
    · rw [max_eq_right e]
      exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans (hb _ _ (by omega) (by omega))
    · rw [max_eq_left e]
      exact (mul_le_of_le_one_right (norm_nonneg _) (B.unit _ _)).trans (ha _ _ (by omega) (by omega))
  exact term f b (by omega)

theorem crossPay (k i : ℕ) (hi : i < k) :
    k - 3 ≤ (k-i-3) + i*(k-i) := by
  have a := Nat.mul_le_mul_left i (show 1 ≤ k-i by omega)
  rw [Nat.mul_one] at a
  omega

theorem convTail {x : F} {v s : ℕ} (h : Tail x v s) :
    Tail ((convolution tau Mult.unit).op x) v s := by
  intro k
  change ‖(convolution tau Mult.unit).run x k‖ ≤ _
  apply sumBound _ _ _ (dypos _).le
  intro i hi
  by_cases l : rad k ≤ rad i
  · exact term (a:=0) (by simpa [dy] using (convolution tau Mult.unit).unit k i) (h i) (by omega)
  change ‖convEntry tau k i * x i‖ ≤ _
  rw [convEntry]
  split
  · have t : ‖tau (k-i)‖ ≤ dy (((k-i).1-3)+((k-i).2-3)) := decays _
    have b : ‖(2:K)^cross k i‖ ≤ dy (cross k i) := by rw [norm_pow,normTwo]; exact le_rfl
    have e : ‖tau (k-i)*2^cross k i‖ ≤ dy (rad k-3) := by
      apply term t b
      simp only [Prod.fst_sub,Prod.snd_sub,cross,rad] at *
      rcases le_total k.1 k.2 with a|a
      · have := crossPay k.2 i.2 (by omega)
        omega
      · have := crossPay k.1 i.1 (by omega)
        omega
    exact term e (h i) (by omega)
  · rw [zero_mul,norm_zero]; exact (dypos _).le

theorem plus {x y : F} {v s : ℕ} (a : Tail x v s) (b : Tail y v s) :
    Tail (x+y) v s := fun k => (Padic.nonarchimedean (x k) (y k)).trans (max_le (a k) (b k))
theorem transfer (e f : Bool) {x : F} {v s : ℕ} (h : Tail x v s) :
    Tail (op e f x) v (s-1) :=
  plus (plus (tensorTail (dj e) (dj f) h) (tensorTail (dp e) (dp f) h))
    (convTail (tensorTail (dj e) (dp f) h))

open Classical in
def pot (u : Address) := Nat.find (show ∃ s, Tail (X u) (val u) s from ⟨_,width u⟩)
theorem minimal (u : Address) : Tail (X u) (val u) (pot u) := by
  classical
  exact Nat.find_spec (show ∃ s, Tail (X u) (val u) s from ⟨_,width u⟩)
theorem smallPot (u : Address) (s : ℕ) (h : Tail (X u) (val u) s) : pot u ≤ s := by
  classical
  exact Nat.find_min' (show ∃ s, Tail (X u) (val u) s from ⟨_,width u⟩) h
theorem move (u : Address) (d : Digit) : X (u++[d]) = op d.1 d.2 (X u) := by
  rw [X,Escape.join]; rfl
theorem valMono (u w : Address) : val u ≤ val (u++w) := by
  have h : dy (val (u++w)) ≤ dy (val u) := by
    rw [← value,← value,X,Escape.join]; exact walkNorm w _
  by_contra! z
  exact (strictDy _).not_ge (h.trans (down z))
theorem drift (u : Address) (d : Digit) :
    val u ≤ val (u++[d]) ∧ pot (u++[d]) ≤ pot u - 1 + (val (u++[d]) - val u) := by
  have a := valMono u [d]
  refine ⟨a,smallPot _ _ ?_⟩
  intro k
  have b := transfer d.1 d.2 (minimal u) k
  rw [← move] at b
  by_cases g : rad k-3 ≤ pot u-1 + (val (u++[d])-val u)
  · rw [Nat.sub_eq_zero_of_le g,Nat.add_zero]
    exact (coord _ _).trans (value _).le
  exact b.trans (down (by omega))
#print axioms R18.drift
