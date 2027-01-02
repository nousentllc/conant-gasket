import UnequalRule
/- Mixed-radix version of ConantGasket/Transfer.lean and the low-order
   identities of ConantGasket/Order2.lean, based on 902da03. -/
open Finset hiding ext
open Conant hiding step st_step R_step P_step
namespace Unequal
variable {A : Type*} [CommRing A]

noncomputable def child (b d e f : ℕ) (v : St A) : St A where
  r a c := ∑ i ∈ range (c + 2), (kap d f i c : A) * v.t b e a i
  p a c := ∑ i ∈ range (c + 2), ((kap d f i c : A) * ∑ l ∈ range (a + 2), (kap b e l a : A) * v.p l i
    + (jap d f i c : A) * v.t b e a i)

theorem st_step {b d e f : ℕ} (he : e < b) (hf : f < d) (s : Pic A) (p q : ℕ) :
    st (step b d s) (b * p + e) (d * q + f) = child b d e f (st s p q) := by
  have hb : 0 < b := by omega
  have hd : 0 < d := by omega
  -- the new `R`, as a function of the fine column and the old row
  let U : ℕ → ℕ → A := fun x k => s.R (x / b) k
    + (((b : A) - 1) * S (fun l => s.P l k) (x / b) + ((x % b : ℕ) : A) * s.P (x / b) k)
  have hU : ∀ x k, T b s (x % b) (x / b) k = U x k := by
    intro x k; simp only [T, U, X, S]; ring
  have hR : ∀ x y, (step b d s).R x y = ext d (U x) y := by
    intro x y
    conv_lhs => rw [← digits_eq b x, ← digits_eq d y]
    rw [R_step (Nat.mod_lt _ hb) (Nat.mod_lt _ hd), hU]; rfl
  have hP : ∀ x y, (step b d s).P x y = ext d (s.P (x / b)) y
      + (((d : A) - 1) * S (U x) (y / d) + ((y % d : ℕ) : A) * U x (y / d)) := by
    intro x y
    conv_lhs => rw [← digits_eq b x, ← digits_eq d y]
    rw [P_step (Nat.mod_lt _ hb) (Nat.mod_lt _ hd), hU]
    simp only [ext, Y, S, hU]; ring
  have ht : ∀ a c, S^[a] (fun x => S^[c] (U x) q) (b * p + e) = (st s p q).t b e a c := by
    intro a c
    have h1 : (fun x => S^[c] (U x) q) = fun x => ext b (fun l => S^[c] (s.R l) q) x
        + (((b : A) - 1) * S (fun l => S^[c] (s.P l) q) (x / b)
          + ((x % b : ℕ) : A) * (fun l => S^[c] (s.P l) q) (x / b)) := by
      funext x
      simp only [U, S_iter_add', S_iter_mul, ext]
      congr 3
      exact (S_swap s.P 1 c (x / b) q).symm
    rw [h1, S_iter_add', S_iter_ext he, S_iter_dig he, sum_kap_ext, St.t, Finset.sum_add_distrib]
    rfl
  ext a c
  · change S^[a] (fun x => S^[c] ((step b d s).P x) (d * q + f)) (b * p + e) = _
    have h1 : (fun x => S^[c] ((step b d s).P x) (d * q + f)) = fun x =>
        (∑ i ∈ range (c + 2), (kap d f i c : A) * ext b (fun l => S^[i] (s.P l) q) x)
          + ∑ i ∈ range (c + 2), (jap d f i c : A) * S^[i] (U x) q := by
      funext x
      rw [show (step b d s).P x = fun y => ext d (s.P (x / b)) y
        + (((d : A) - 1) * S (U x) (y / d) + ((y % d : ℕ) : A) * U x (y / d)) from funext (hP x),
        S_iter_add', S_iter_ext hf, S_iter_dig hf, sum_kap_ext]
      rfl
    rw [h1, S_iter_add', S_iter_sum, S_iter_sum]
    simp only [S_iter_mul, S_iter_ext he, ht, child, Finset.sum_add_distrib, sum_kap_ext]
    rfl
  · change S^[a] (fun x => S^[c] ((step b d s).R x) (d * q + f)) (b * p + e) = _
    have h1 : (fun x => S^[c] ((step b d s).R x) (d * q + f)) = fun x =>
        ∑ i ∈ range (c + 2), (kap d f i c : A) * S^[i] (U x) q := by
      funext x
      rw [show (step b d s).R x = ext d (U x) from funext (hR x), S_iter_ext hf, sum_kap_ext]
    rw [h1, S_iter_sum]
    simp only [S_iter_mul, ht, child]

theorem kap_rec (b e i j : ℕ) : kap b e (i + 1) j
    = ∑ x ∈ HasAntidiagonal.antidiagonal j, kap b e i x.1 * (Qp b).coeff x.2 := by
  rw [kap, pow_succ, ← mul_assoc, Polynomial.coeff_mul]; rfl

theorem kap_zero_left (b e j : ℕ) : kap b e 0 j = e.choose j := by
  rw [kap, pow_zero, mul_one, Polynomial.coeff_one_add_X_pow]

section values
variable (b e : ℕ)
theorem k00 : kap b e 0 0 = 1 := by rw [kap_zero_left]; simp
theorem k01 : kap b e 0 1 = e := by rw [kap_zero_left]; simp
theorem k02 : kap b e 0 2 = e.choose 2 := kap_zero_left b e 2
theorem k11 : kap b e 1 1 = b := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k00]
theorem k12 : kap b e 1 2 = b.choose 2 + b * e := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k00, k01]; ring
theorem k22 : kap b e 2 2 = b ^ 2 := by
  rw [kap_rec]; simp [Finset.Nat.antidiagonal_succ, coeff_Qp, k11, kap_eq_zero]; ring
theorem j00 : jap b e 0 0 = e := by simp [jap, k01]
theorem j01 : jap b e 0 1 = e.choose 2 := by simp [jap, k02]
theorem j10 : jap b e 1 0 = b - 1 := by simp [jap, k11, k00]
theorem j11 : jap b e 1 1 = b.choose 2 + b * e - e := by simp [jap, k12, k01]
theorem j21 : jap b e 2 1 = b ^ 2 - b := by simp [jap, k22, k11]

end values

variable (b d e f : ℕ) (v : St A)

noncomputable def u (b e : ℕ) (v : St A) (a i : ℕ) : A := ∑ l ∈ range (a + 2), (kap b e l a : A) * v.p l i

theorem t0 (c : ℕ) : v.t b e 0 c = v.r 0 c + e * v.p 0 c + (b - 1) * v.p 1 c := by
  simp [St.t, Finset.sum_range_succ, k00, j00, j10, kap_eq_zero]
theorem t1 (c : ℕ) : v.t b e 1 c = e * v.r 0 c + b * v.r 1 c + (e.choose 2 : ℕ) * v.p 0 c
    + ((b.choose 2 : ℕ) + b * e - e) * v.p 1 c + (b ^ 2 - b) * v.p 2 c := by
  simp [St.t, Finset.sum_range_succ, k01, k11, j01, j11, j21, kap_eq_zero]; ring
theorem u0 (i : ℕ) : u b e v 0 i = v.p 0 i := by simp [u, Finset.sum_range_succ, k00, kap_eq_zero]
theorem u1 (i : ℕ) : u b e v 1 i = e * v.p 0 i + b * v.p 1 i := by
  simp [u, Finset.sum_range_succ, k01, k11, kap_eq_zero]
theorem cr0 (a : ℕ) : (child b d e f v).r a 0 = v.t b e a 0 := by
  simp [child, Finset.sum_range_succ, k00, kap_eq_zero]
theorem cr1 (a : ℕ) : (child b d e f v).r a 1 = f * v.t b e a 0 + d * v.t b e a 1 := by
  simp [child, Finset.sum_range_succ, k01, k11, kap_eq_zero]
theorem cr2 (a : ℕ) : (child b d e f v).r a 2 = (f.choose 2 : ℕ) * v.t b e a 0
    + ((d.choose 2 : ℕ) + d * f) * v.t b e a 1 + d ^ 2 * v.t b e a 2 := by
  simp [child, Finset.sum_range_succ, k02, k12, k22, kap_eq_zero]
theorem cp (a c : ℕ) : (child b d e f v).p a c = ∑ i ∈ range (c + 2),
    ((kap d f i c : A) * u b e v a i + (jap d f i c : A) * v.t b e a i) := rfl
theorem cp0 (a : ℕ) : (child b d e f v).p a 0 = u b e v a 0 + f * v.t b e a 0 + (d - 1) * v.t b e a 1 := by
  simp [cp, Finset.sum_range_succ, k00, j00, j10, kap_eq_zero]
theorem cp1 (a : ℕ) : (child b d e f v).p a 1 = f * u b e v a 0 + d * u b e v a 1
    + (f.choose 2 : ℕ) * v.t b e a 0 + ((d.choose 2 : ℕ) + d * f - f) * v.t b e a 1
    + (d ^ 2 - d) * v.t b e a 2 := by
  simp [cp, Finset.sum_range_succ, k01, k11, j01, j11, j21, kap_eq_zero]; ring

end Unequal
