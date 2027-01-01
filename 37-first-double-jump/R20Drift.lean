import R20Fee
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult
open R18
namespace Sharp
noncomputable section
set_option maxHeartbeats 1800000
def Strong (x : F) (v s : ℕ) := ∀ k, ‖x k‖ ≤ dy (v + (loss (rad k) - s))
def Drops (A : Band) := ∀ k i, i ≤ k → 4 ≤ k → ‖A.coeff k i‖ ≤ dy (k-2)
theorem dj (e : Bool) : Drops (J e) := fun k i h t => jdec e k i _ (by omega) h
theorem dp (e : Bool) : Drops (P e) := fun k i _ t => pdec e k i _ (by omega)

theorem tensorTail {A B : Band} (ha : Drops A) (hb : Drops B)
    {x : F} {v s : ℕ} (h : Tail x v s) : Strong ((tensor A B).op x) v s := by
  intro k
  change ‖(tensor A B).run x k‖ ≤ _
  apply sumBound _ _ _ (dypos _).le
  intro i _
  have b := h i
  unfold loss; split <;> rename_i hk
  case isFalse => exact term (a:=0) (by simpa [dy] using (tensor A B).unit k i) b (by omega)
  by_cases l : rad k < rad i ∨ rad k ≤ 3
  · exact term (a:=0) (by simpa [dy] using (tensor A B).unit k i) b (by omega)
  have f : ‖(tensor A B).entry k i‖ ≤ dy (rad k - 2) := by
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
    4 ≤ k → k - 2 ≤ loss (k-i) + i*(k-i) := by
  intro hk
  unfold loss
  by_cases b : i=0
  · subst i; simp [hk]
  have a := Nat.mul_le_mul_left i (show 1 ≤ k-i by omega)
  have c := Nat.mul_le_mul_right (k-i) (show 1 ≤ i by omega)
  rw [one_mul] at c
  have z : i*(k-i) ≥ k-1 := by
    have t : 1 ≤ i := by omega
    have u : 1 ≤ k-i := by omega
    have w := Nat.mul_le_mul_left (i-1) u
    rw [Nat.mul_one,Nat.sub_mul,one_mul] at w
    omega
  omega


theorem convTail {x : F} {v s : ℕ} (h : Strong x v s) :
    Strong ((convolution tau Mult.unit).op x) v s := by
  intro k
  change ‖(convolution tau Mult.unit).run x k‖ ≤ _
  apply sumBound _ _ _ (dypos _).le
  intro i hi
  unfold loss
  by_cases l : rad k ≤ rad i ∨ rad k ≤ 3
  · have b := h i
    unfold loss at b
    exact term (a:=0) (by simpa [dy] using (convolution tau Mult.unit).unit k i) b (by split_ifs at b ⊢ <;> omega)
  change ‖convEntry tau k i * x i‖ ≤ _
  rw [convEntry]
  split
  · have t : ‖tau (k-i)‖ ≤ dy (loss (k-i).1 + loss (k-i).2) := Sharp.decays _
    have b : ‖(2:K)^cross k i‖ ≤ dy (cross k i) := by rw [norm_pow,normTwo]; exact le_rfl
    have e : ‖tau (k-i)*2^cross k i‖ ≤ dy (rad k-2) := by
      apply term t b
      simp only [Prod.fst_sub,Prod.snd_sub,cross,rad] at *
      rcases le_total k.1 k.2 with a|a
      · have := crossPay k.2 i.2 (by omega) (by omega)
        omega
      · have := crossPay k.1 i.1 (by omega) (by omega)
        omega
    exact term e (h i) (by split <;> omega)
  · rw [zero_mul,norm_zero]; exact (dypos _).le

theorem plus {x y : F} {v s : ℕ} (a : Strong x v s) (b : Strong y v s) :
    Strong (x+y) v s := fun k => (Padic.nonarchimedean (x k) (y k)).trans (max_le (a k) (b k))
theorem push (e f : Bool) {x : F} {v s : ℕ} (h : Tail x v s) :
    Strong (op e f x) v s :=
  Sharp.plus (Sharp.plus (tensorTail (dj e) (dj f) h) (tensorTail (dp e) (dp f) h))
    (convTail (tensorTail (dj e) (dp f) h))

theorem entry (e f : Bool) (i k : Grid) (hk : 4 ≤ rad k) (t : ℕ)
    (h : ‖op e f (Sprint.unitAt i) k‖ = dy t) : rad k-3+1 ≤ (rad i-3)+t := by
  have a : Tail (Sprint.unitAt i) 0 (rad i-3) := by
    intro j
    change ‖if j=i then (1:K) else 0‖ ≤ _
    split
    · subst j; simp [dy]
    · rw [norm_zero]; exact (dypos _).le
  have b := push e f a k
  rw [h,loss,ite_eq_left hk] at b
  by_contra! z
  exact (strictDy t).not_ge (b.trans (down (by omega)))

theorem drift (u : Address) (d : Digit) :
    pot (u++[d]) ≤ pot u + (val (u++[d])-val u) - 1 := by
  have a := valMono u [d]
  apply smallPot
  intro k
  have b := push d.1 d.2 (minimal u) k
  rw [← R18.move] at b
  by_cases g : rad k-3 ≤ pot u + (val (u++[d])-val u) - 1
  · rw [Nat.sub_eq_zero_of_le g,Nat.add_zero]
    exact (coord _ _).trans (value _).le
  rw [loss,ite_eq_left (by omega)] at b
  exact b.trans (down (by omega))

theorem zeroPot (u : Address)
    (h : ∀ w d z, u = w ++ [d] ++ z → val (w++[d]) ≤ val w + 1) : pot u = 0 := by
  induction u using List.reverseRecOn with
  | nil => exact initialPot
  | append_singleton u d ih =>
    have a := h u d [] (by simp)
    have b := ih (fun w e z eq => h w e (z++[d]) (by rw [eq,List.append_assoc (w++[e])]))
    have := Sharp.drift u d
    omega
#print axioms Sharp.entry
#print axioms Sharp.zeroPot
