import UnequalSums
/- Unequal version of 36-exact-statements/TwoLevels.lean at 902da03.
   Every cell is an actual cell of the mixed-radix picture. -/
open Conant hiding Inside Bubble levels levels_succ st_step bubble_iff_quiet
namespace Unequal
set_option maxHeartbeats 1200000
variable {A : Type*} [CommRing A] {b d : ℕ} {s : Pic A} {p q : ℕ} {Q Q' : St A → Prop}

/-- `Q` holds at all cells at least `k` levels inside `(p,q)`. -/
def At (b d : ℕ) (s : Pic A) (p q k : ℕ) (Q : St A → Prop) : Prop := ∀ n ≥ k, ∀ x y, Inside b d n p q x y → Q (st (levels b d s n) x y)

theorem At.mono {k : ℕ} (h : At b d s p q k Q) (hQ : ∀ v, Q v → Q' v) : At b d s p q k Q' := fun n hn x y hi => hQ _ (h n hn x y hi)
theorem At.and {k : ℕ} (h : At b d s p q k Q) (h' : At b d s p q k Q') : At b d s p q k fun v => Q v ∧ Q' v :=
  fun n hn x y hi => ⟨h n hn x y hi, h' n hn x y hi⟩
theorem At.later {k : ℕ} (h : At b d s p q k Q) : At b d s p q (k + 1) Q := fun n hn x y hi => h n (by omega) x y hi
theorem At.child {k : ℕ} (h : At b d s p q k Q) : At b d s p q k fun v => ∀ e < b, ∀ f < d, Q (Unequal.child b d e f v) := by
  intro n hn x y hin e he f hf
  have := h (n + 1) (by omega) _ _ (hin.child he hf)
  rwa [levels_succ, st_step he hf] at this
theorem At.down {k : ℕ} (hb : 0 < b) (hd : 0 < d) (h : At b d s p q k Q) (hQ : ∀ v, Q v → ∀ e < b, ∀ f < d, Q' (Unequal.child b d e f v)) :
    At b d s p q (k + 1) Q' := by
  intro n hn x y hin
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have := hQ _ (h n (by omega) _ _ hin.parent) _ (Nat.mod_lt x hb) _ (Nat.mod_lt y hd)
  rwa [← st_step (Nat.mod_lt x hb) (Nat.mod_lt y hd), digits_eq, digits_eq, ← levels_succ] at this

/-- Lemma 8.1 for separate column and row cuts. Two levels inside a
    geometric bubble the product of the two cuts annihilates z. -/
theorem lemma81 (hb : 2 ≤ b) (hd : 2 ≤ d) (hu : IsUnit ((b : A) - 1)) (hv : IsUnit ((d : A) - 1))
    (h : Bubble b d s p q) : At b d s p q 2 fun v => (b : A) * d * v.p 2 2 = 0 := by
  have hb0 : 0 < b := by omega
  have h01 : (0 : ℕ) < b ∧ 1 < b := ⟨by omega, by omega⟩
  have cancel : ∀ x : A, ((b : A) - 1) * x = 0 → x = 0 := fun x hx => (hu.mul_right_eq_zero).1 hx
  have hd0 : 0 < d := by omega
  have h02 : (0 : ℕ) < d ∧ 1 < d := ⟨by omega, by omega⟩
  have cancelD : ∀ x : A, ((d : A) - 1) * x = 0 → x = 0 := fun x hx => (hv.mul_right_eq_zero).1 hx
  have H0 : At b d s p q 0 fun v => v.p 0 0 = 0 ∧ v.r 0 0 + ((b : A) - 1) * v.p 1 0 = 0 := by
    intro n _ x y hin
    obtain ⟨h1, h2⟩ := (bubble_iff_quiet hb hd s p q).1 h n x y hin
    have := h2 0 hb0
    unfold T at this
    exact ⟨h1, by simpa [st, Conant.X, S] using this⟩
  have G0 : At b d s p q 0 fun v => v.p 0 1 = 0 ∧ v.r 0 1 + ((b : A) - 1) * v.p 1 1 = 0 := by
    refine (H0.and H0.child).mono fun v ⟨⟨h1, h2⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h02.1).1
    have a' := (hc 1 h01.2 0 h02.1).1
    rw [cp0, u0, t0, t0, h1] at a a'
    push_cast at a a'
    have c := cancelD _ (by linear_combination a : ((d : A) - 1) * (v.r 0 1 + (b - 1) * v.p 1 1) = 0)
    have c' := cancelD _ (by linear_combination a' : ((d : A) - 1) * (v.r 0 1 + v.p 0 1 + (b - 1) * v.p 1 1) = 0)
    exact ⟨by linear_combination c' - c, c⟩
  have K0 : At b d s p q 0 fun v => (d : A) * v.p 0 2 = 0 ∧ (d : A) * (v.r 0 2 + (b - 1) * v.p 1 2) = 0 := by
    refine ((H0.and G0).and G0.child).mono fun v ⟨⟨⟨h1, h2⟩, h4, h5⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h02.1).1
    have a' := (hc 1 h01.2 0 h02.1).1
    rw [cp1, u0, u0, t0, t0, t0, h1, h4, show Nat.choose 0 2 = 0 from rfl] at a a'
    push_cast at a a'
    have c := cancelD _ (by linear_combination a - ((d.choose 2 : ℕ) : A) * h5 :
      ((d : A) - 1) * ((d : A) * (v.r 0 2 + (b - 1) * v.p 1 2)) = 0)
    have c' := cancelD _ (by linear_combination a' - ((d.choose 2 : ℕ) : A) * h5 :
      ((d : A) - 1) * ((d : A) * (v.r 0 2 + v.p 0 2 + (b - 1) * v.p 1 2)) = 0)
    exact ⟨by linear_combination c' - c, c⟩
  -- one level inside
  have H1 : At b d s p q 1 fun v => v.p 0 0 = 0 ∧ v.r 0 0 = 0 ∧ v.p 1 0 = 0 := by
    have a : At b d s p q 1 fun v => v.r 0 0 = 0 := H0.down hb0 hd0 fun v ⟨h1, h2⟩ e _ f _ => by
      rw [cr0, t0, h1]; linear_combination h2
    exact (H0.later.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h3, cancel _ (by linear_combination h2 - h3)⟩
  have H2 : At b d s p q 1 fun v => v.p 0 1 = 0 ∧ v.r 0 1 = 0 ∧ v.p 1 1 = 0 := by
    have a : At b d s p q 1 fun v => v.r 0 1 = 0 := (H0.and G0).down hb0 hd0 fun v ⟨⟨h1, h2⟩, h4, h5⟩ e _ f _ => by
      rw [cr1, t0, t0, h1, h4]; linear_combination (d : A) * h5 + (f : A) * h2
    exact (G0.later.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h3, cancel _ (by linear_combination h2 - h3)⟩
  have H4 : At b d s p q 1 fun v => (d : A) * v.p 0 2 = 0 ∧ (d : A) * v.p 1 2 = 0 := by
    have a : At b d s p q 1 fun v => v.r 0 2 = 0 := ((H0.and G0).and K0).down hb0 hd0
      fun v ⟨⟨⟨h1, h2⟩, h4, h5⟩, h7, h8⟩ e _ f _ => by
        rw [cr2, t0, t0, t0, h1, h4]
        linear_combination (d : A) * h8 + (d : A) * e * h7 + ((f.choose 2 : ℕ) : A) * h2 + ((d.choose 2 : ℕ) + (d : A) * f) * h5
    exact (K0.later.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, cancel _ (by linear_combination h2 - (d : A) * h3)⟩
  have H3 : At b d s p q 1 fun v => (b : A) * (v.r 1 0 + (b - 1) * v.p 2 0) = 0 ∧ (b : A) * (v.r 1 1 + (b - 1) * v.p 2 1) = 0 := by
    refine ((H1.and H2).and H1.child).mono fun v ⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h02.1).2.2
    have a' := (hc 0 h01.1 1 h02.2).2.2
    rw [cp0, u1, t1, t1, h1, h2, h3, h4, h5, h6] at a a'
    push_cast at a a'
    have c := cancelD _ (by linear_combination a : ((d : A) - 1) * ((b : A) * (v.r 1 1 + (b - 1) * v.p 2 1)) = 0)
    exact ⟨by linear_combination a' - a, c⟩
  have H5 : At b d s p q 1 fun v => (b : A) * d * (v.r 1 2 + (b - 1) * v.p 2 2) = 0 := by
    refine (((H1.and H2).and (H3.and H4)).and H2.child).mono
      fun v ⟨⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, ⟨h7, h8⟩, h9, h11⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h02.1).2.2
    rw [cp1, u1, u1, t1, t1, t1, h1, h2, h3, h4, h5, h6, show Nat.choose 0 2 = 0 from rfl] at a
    push_cast at a
    refine cancelD _ ?_
    linear_combination a - ((d.choose 2 : ℕ) : A) * h8 - ((d : A) - 1) * (b.choose 2 : ℕ) * h11
  -- two levels inside
  have H6 : At b d s p q 2 fun v => v.r 1 2 = 0 := by
    have a2 : At b d s p q 1 fun v => v.r 0 2 = 0 := ((H0.and G0).and K0).down hb0 hd0
      fun v ⟨⟨⟨h1, h2⟩, h4, h5⟩, h7, h8⟩ e _ f _ => by
        rw [cr2, t0, t0, t0, h1, h4]
        linear_combination (d : A) * h8 + (d : A) * e * h7 + ((f.choose 2 : ℕ) : A) * h2 + ((d.choose 2 : ℕ) + (d : A) * f) * h5
    exact ((((H1.and H2).and (H3.and H4)).and a2).and H5).down hb0 hd0
      fun v ⟨⟨⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, ⟨h7, h8⟩, h9, h11⟩, h10⟩, h12⟩ e _ f _ => by
        rw [cr2, t1, t1, t1, h1, h2, h3, h4, h5, h6, h10]
        linear_combination ((f.choose 2 : ℕ) : A) * h7 + ((d.choose 2 : ℕ) + (d : A) * f) * h8
          + (d : A) * h12 + (d : A) * (e.choose 2 : ℕ) * h9 + (d : A) * ((b.choose 2 : ℕ) + (b : A) * e - e) * h11
  exact (H5.later.and H6).mono fun v ⟨h1, h2⟩ => cancel _ (by linear_combination h1 - (b : A) * d * h2)

end Unequal
