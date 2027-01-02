import OddCheck

/-! # From the tables to the cell: the facts modulo 8, for every `b = 2 mod 4` -/

open Finset Conant OddGasket

namespace OddTab
noncomputable section

instance : Fact (0 < 8) := ⟨by decide⟩

/-- Binomials of `b = 4q+2` modulo 8 as polynomials in `q`. -/
def ch (q : ZMod 8) : ℕ → ZMod 8
  | 0 => 0
  | 1 => 4 * q + 2
  | 2 => (2 * q + 1) * (4 * q + 1)
  | 3 => 3 * (4 * q * ((2 * q + 1) * (4 * q + 1)))
  | 4 => 3 * (q * (4 * q - 1) * ((2 * q + 1) * (4 * q + 1)))
  | _ => 0

theorem ch_eq (q : ℕ) : ∀ k ≤ 4, k ≠ 0 → (((4 * q + 2).choose k : ℕ) : ZMod 8) = ch q k := by
  have h2 : (4 * q + 2).choose 2 = (2 * q + 1) * (4 * q + 1) := by
    have := Nat.choose_succ_right_eq (4 * q + 2) 1
    rw [Nat.choose_one_right, show 4 * q + 2 - 1 = 4 * q + 1 by omega] at this
    have e : (4 * q + 2) * (4 * q + 1) = ((2 * q + 1) * (4 * q + 1)) * 2 := by ring
    rw [e] at this; exact Nat.eq_of_mul_eq_mul_right two_pos this
  have h3 : (4 * q + 2).choose 3 * 3 = (2 * q + 1) * (4 * q + 1) * (4 * q) := by
    have := Nat.choose_succ_right_eq (4 * q + 2) 2
    rwa [h2, show 4 * q + 2 - 2 = 4 * q by omega] at this
  have h4 : ((4 * q + 2).choose 4 : ℤ) * 3 = q * (4 * q - 1) * ((2 * q + 1) * (4 * q + 1)) := by
    have := Nat.choose_succ_right_eq (4 * q + 2) 3
    rcases Nat.eq_zero_or_pos q with rfl | hq
    · simp [Nat.choose]
    have e : ((4 * q + 2 - 3 : ℕ) : ℤ) = 4 * q - 1 := by omega
    have t : (((4 * q + 2).choose 4 : ℕ) : ℤ) * 4 = (4 * q + 2).choose 3 * (4 * q - 1) := by
      rw [← e]; exact_mod_cast this
    have h3' : (((4 * q + 2).choose 3 : ℕ) : ℤ) * 3 = (2 * q + 1) * (4 * q + 1) * (4 * q) := by exact_mod_cast h3
    have : (((4 * q + 2).choose 4 : ℕ) : ℤ) * 3 * 4 = q * (4 * q - 1) * ((2 * q + 1) * (4 * q + 1)) * 4 := by
      linear_combination 3 * t + (4 * (q : ℤ) - 1) * h3'
    linarith
  have nine : (3 : ZMod 8) * 3 = 1 := by decide
  intro k hk h0
  interval_cases k
  · exact absurd rfl h0
  · simp [ch]
  · rw [h2]; simp [ch]
  · have : (((4 * q + 2).choose 3 : ℕ) : ZMod 8) * 3 = (2 * q + 1) * (4 * q + 1) * (4 * q) := by exact_mod_cast congrArg (Nat.cast : ℕ → ZMod 8) h3
    simp only [ch]; linear_combination 3 * this - (((4 * q + 2).choose 3 : ℕ) : ZMod 8) * nine
  · have := congrArg (Int.cast : ℤ → ZMod 8) h4
    push_cast at this
    simp only [ch]; linear_combination 3 * this - (((4 * q + 2).choose 4 : ℕ) : ZMod 8) * nine

def kq (q : ZMod 8) (e : ℕ) : ℕ → ℕ → ZMod 8
  | 0, j => (e.choose j : ℕ)
  | i + 1, j => ∑ x ∈ HasAntidiagonal.antidiagonal j, kq q e i x.1 * ch q x.2

theorem kq_eq (q e i : ℕ) : ∀ j ≤ 4, (kap (4 * q + 2) e i j : ZMod 8) = kq q e i j := by
  induction i with
  | zero => intro j _; rw [kap_zero_left]; simp [kq]
  | succ i ih =>
    intro j hj
    rw [kap_rec, kq]; push_cast
    refine Finset.sum_congr rfl fun x hx => ?_
    rw [HasAntidiagonal.mem_antidiagonal] at hx
    rw [ih _ (by omega), coeff_Qp]
    congr 1
    split_ifs with h
    · rw [h]; simp [ch]
    · rw [← ch_eq q _ (by omega) h]; simp

theorem table : ∀ (q : Fin 8) (e : Fin 2) (i j : Fin 5), kq (q.val : ℕ) e i j = (K q e i j : ℕ) := by decide +kernel

variable {q : ℕ}

attribute [local irreducible] K J lit

theorem K_eq {e i j : ℕ} (he : e < 2) (hi : i < 5) (hj : j < 5) :
    (kap (4 * q + 2) e i j : ZMod 8) = (K (q % 8) e i j : ℕ) := by
  rw [kq_eq q e i j (by omega), ← table ⟨q % 8, Nat.mod_lt _ (by decide)⟩ ⟨e, he⟩ ⟨i, hi⟩ ⟨j, hj⟩]
  congr 1
  exact (ZMod.natCast_mod q 8).symm

theorem J_eq {e i j : ℕ} (he : e < 2) (hi : i < 4) (hj : j < 4) :
    (jap (4 * q + 2) e i j : ZMod 8) = (J (q % 8) e i j : ℕ) := by
  have seven : (7 : ZMod 8) = -1 := by decide
  rcases i with _ | i
  · rw [jap, ite_eq_left rfl, sub_zero, K_eq he (by omega) (by omega), show J (q % 8) e 0 j = K (q % 8) e 0 (j + 1) by unfold J; rfl]
  · rw [jap, ite_eq_right (by omega)]; push_cast
    rw [K_eq he (by omega) (by omega), K_eq he (by omega) (by omega)]
    rw [show J (q % 8) e (i + 1) j = (K (q % 8) e (i + 1) (j + 1) + 7 * K (q % 8) e i j) % 8 by unfold J; rfl, ZMod.natCast_mod]; push_cast; rw [seven]; ring

def rowOf (r : R) : Row 4 (ZMod 8) := fun a c => ((r 0 a c : ℕ), (r 1 a c : ℕ))

theorem cast_s4 (f : ℕ → ℕ) : ((s4 f : ℕ) : ZMod 8) = ∑ a : Fin 4, (f a : ZMod 8) := by
  rw [s4, ZMod.natCast_mod, Fin.sum_univ_four]; push_cast; rfl

theorem st1_zero (Q e f : ℕ) (r : R) (l i : ℕ) : ((st1 Q e f r 0 l i : ℕ) : ZMod 8)
    = ∑ c : Fin 4, ((∑ a : Fin 4, (r 0 a c : ZMod 8) * K Q e l a) * K Q f i c
        + (∑ a : Fin 4, (r 0 a c : ZMod 8) * J Q e l a) * J Q f i c
        + (∑ a : Fin 4, (r 1 a c : ZMod 8) * J Q e l a) * K Q f i c) := by
  rw [st1, cast_s4]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Nat.cast_add, Nat.cast_add, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, cast_s4, cast_s4, cast_s4]
  simp only [Nat.cast_mul]

theorem st1_one (Q e f : ℕ) (r : R) (l i : ℕ) : ((st1 Q e f r 1 l i : ℕ) : ZMod 8)
    = ∑ c : Fin 4, ((∑ a : Fin 4, (r 0 a c : ZMod 8) * K Q e l a) * J Q f i c
        + (∑ a : Fin 4, (r 1 a c : ZMod 8) * K Q e l a) * K Q f i c) := by
  rw [st1, cast_s4]
  · refine Finset.sum_congr rfl fun c _ => ?_
    rw [Nat.cast_add, Nat.cast_mul, Nat.cast_mul, cast_s4, cast_s4]
    simp only [Nat.cast_mul]
  · decide

theorem act_row {e f : ℕ} (he : e < 2) (hf : f < 2) (r : R) :
    act (4 * q + 2) e f (rowOf r) = rowOf (st1 (q % 8) e f r) := by
  funext l i
  have k1 := fun c : Fin 4 => K_eq (q := q) hf (show i.val < 5 by omega) (show c.val < 5 by omega)
  have k2 := fun c : Fin 4 => J_eq (q := q) hf i.2 c.2
  have k3 := fun a : Fin 4 => K_eq (q := q) he (show l.val < 5 by omega) (show a.val < 5 by omega)
  have k4 := fun a : Fin 4 => J_eq (q := q) he l.2 a.2
  have e1 : eval (rowOf r) ((unitP l i : St (ZMod 8)).child (4 * q + 2) e f) = (st1 (q % 8) e f r 0 l i : ℕ) := by
    rw [st1_zero, eval, Finset.sum_comm]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [Finset.sum_mul, Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [(child_unitP _ _ _ _ _ _ _).1, (child_unitP _ _ _ _ _ _ _).2, k1, k2, k3, k4]
    simp only [rowOf]
    generalize (K _ _ _ _ : ℕ) = x1, (K _ _ _ _ : ℕ) = x2, (J _ _ _ _ : ℕ) = x3, (J _ _ _ _ : ℕ) = x4
    ring
  have e2 : eval (rowOf r) ((unitR l i : St (ZMod 8)).child (4 * q + 2) e f) = (st1 (q % 8) e f r 1 l i : ℕ) := by
    rw [st1_one, eval, Finset.sum_comm]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [(child_unitR _ _ _ _ _ _ _).1, (child_unitR _ _ _ _ _ _ _).2, k1, k2, k3]
    simp only [rowOf]
    generalize (K _ _ _ _ : ℕ) = x1, (K _ _ _ _ : ℕ) = x2, (J _ _ _ _ : ℕ) = x3
    ring
  exact Prod.ext e1 e2

theorem row_same {r s : R} (h : same r s = true) : rowOf r = rowOf s := by
  have h' : ∀ k < 2, ∀ l < 4, ∀ i < 4, r k l i = s k l i := by
    simpa [same, List.all_eq_true, List.mem_range] using h
  funext a c
  simp only [rowOf, h' 0 (by decide) a a.2 c c.2, h' 1 (by decide) a a.2 c c.2]

theorem pull_cons {A : Type} [CommRing A] {n b : ℕ} (d : ℕ × ℕ) (ds : List (ℕ × ℕ)) (α : Row n A) :
    pull b (d :: ds) α = act b d.1 d.2 (pull b ds α) := rfl

theorem pull_wd (ds : List (ℕ × ℕ)) (h : ∀ d ∈ ds, d.1 < 2 ∧ d.2 < 2) (r : R) :
    pull (4 * q + 2) ds (rowOf r) = rowOf (wd (q % 8) ds r) := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    rw [pull_cons, ih fun x hx => h x (by simp [hx]), act_row (h d (by simp)).1 (h d (by simp)).2, wd]

theorem W_bits : ∀ d ∈ W, d.1 < 2 ∧ d.2 < 2 := by decide

theorem pull_append {A : Type} [CommRing A] {n b : ℕ} (x y : List (ℕ × ℕ)) (α : Row n A) :
    pull b (x ++ y) α = pull b x (pull b y α) := by
  induction x with
  | nil => rfl
  | cons d x ih => show act b d.1 d.2 (pull b (x ++ y) α) = _; rw [ih]; rfl

/-- The settled row. -/
def ρ (q : ℕ) : Row 4 (ZMod 8) := rowOf (lit r3 (q % 8))

theorem settled_rows : pull (4 * q + 2) (W ++ W ++ W) (rowOf z) = ρ q ∧ pull (4 * q + 2) W (ρ q) = ρ q := by
  have h := settle_ok (q % 8) (Nat.mod_lt _ (by decide))
  simp only [settleOK, Bool.and_eq_true] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  constructor
  · rw [pull_append, pull_append, pull_wd W W_bits, row_same h1, pull_wd W W_bits, row_same h2, pull_wd W W_bits, row_same h3]; rfl
  · rw [ρ, pull_wd W W_bits, row_same h4]

theorem test_rows {A B : List (List ℕ)} {e f m : ℕ} (he : e < 2) (hf : f < 2) (ht : ∀ q < 8, testOK A B e f m q = true) :
    pull (4 * q + 2) (W ++ W ++ W) (act (4 * q + 2) e f (ρ q)) = m • ρ q := by
  have h := ht (q % 8) (Nat.mod_lt _ (by decide))
  simp only [testOK, Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  rw [pull_append, pull_append, ρ, act_row he hf, pull_wd W W_bits, row_same h1, pull_wd W W_bits, row_same h2, pull_wd W W_bits, row_same h3]
  funext a c
  refine Prod.ext ?_ ?_ <;>
  · show ((m * _ % 8 : ℕ) : ZMod 8) = m • _
    rw [ZMod.natCast_mod, nsmul_eq_mul]; push_cast; rfl

theorem eval_nsmul {A : Type} [CommRing A] {n : ℕ} (m : ℕ) (α : Row n A) (v : St A) : eval (m • α) v = m * eval α v := by
  have h : ∀ a c, ((m • α) a c).1 = m * (α a c).1 ∧ ((m • α) a c).2 = m * (α a c).2 :=
    fun a c => ⟨nsmul_eq_mul _ _, nsmul_eq_mul _ _⟩
  simp only [eval, h, Finset.mul_sum]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ => by ring

theorem eval_z (w : St (ZMod 8)) : eval (rowOf z) w = w.p 2 2 := by
  have : rowOf z = fun a c : Fin 4 => if a = 2 ∧ c = 2 then ((1 : ZMod 8), 0) else (0, 0) := by
    funext a c; revert a c; decide
  rw [this]; simp [eval, Fin.sum_univ_four]

theorem eight0 : ((2 : ℕ) : ZMod 8) ^ 3 = 0 := by decide

def rep (T : ℕ) : List (ℕ × ℕ) := (List.replicate T W).flatten
theorem rep_add (S T : ℕ) : rep (S + T) = rep S ++ rep T := by
  rw [rep, List.replicate_add, List.flatten_append]; rfl
theorem rep_three : rep 3 = W ++ W ++ W := by simp [rep, List.replicate_succ]
theorem rep_succ (T : ℕ) : rep (T + 1) = W ++ rep T := by simp [rep, List.replicate_succ]
theorem rep_succ' (T : ℕ) : rep (T + 1) = rep T ++ W := by simp [rep, List.replicate_succ']

theorem two_b : 2 ∣ 4 * q + 2 := ⟨2 * q + 1, by ring⟩

/-- After at least three settling words `z` is the value of one fixed row. -/
theorem z_rep (T : ℕ) (w : St (ZMod 8)) : (w.go (4 * q + 2) (rep (T + 3))).p 2 2 = eval (ρ q) w := by
  induction T generalizing w with
  | zero =>
    rw [← eval_z, ← eval_pull two_b eight0 (by decide), show rep (0 + 3) = W ++ W ++ W by simp [rep, List.replicate_succ], settled_rows.1]
  | succ T ih =>
    rw [show T + 1 + 3 = (T + 3) + 1 by ring, rep_succ, St.go_append, ih, ← eval_pull two_b eight0 (by decide), settled_rows.2]

theorem ρ_rep (T : ℕ) (w : St (ZMod 8)) : eval (ρ q) (w.go (4 * q + 2) (rep T)) = eval (ρ q) w := by
  rw [← z_rep T, ← St.go_append, ← z_rep (T + T) w]
  rw [← rep_add, add_assoc]

theorem z_test {A B : List (List ℕ)} {e f m : ℕ} (he : e < 2) (hf : f < 2) (ht : ∀ q < 8, testOK A B e f m q = true)
    (T T' : ℕ) (w : St (ZMod 8)) :
    (((w.go (4 * q + 2) (rep (T + 3))).child (4 * q + 2) e f).go (4 * q + 2) (rep (T' + 3))).p 2 2
      = m * (w.go (4 * q + 2) (rep (T + 3))).p 2 2 := by
  rw [z_rep, z_rep]
  have h3 : rep (T + 3) = rep T ++ (W ++ W ++ W) := by
    rw [rep_add, rep_three]
  rw [← eval_act two_b eight0 (by decide), h3, St.go_append, ← eval_pull two_b eight0 (by decide), test_rows he hf ht,
    ← ρ_rep T w]
  rw [eval_nsmul]

end
end OddTab
