import CutTransfer
open Six Reach Mult
namespace Precision
noncomputable section
structure Near (j n : ℕ) (x y : K) : Prop where
  left : ‖x‖ ≤ (2:ℝ)^n
  right : ‖y‖ ≤ (2:ℝ)^n
  diff : ‖x-y‖ ≤ dy j * 2^n
variable {x y u v : K} {j m n k : ℕ}

theorem Near.sym (h : Near j n x y) : Near j n y x :=
  ⟨h.right,h.left,by rw [norm_sub_rev]; exact h.diff⟩
theorem Near.zero : Near j n 0 0 :=
  ⟨by simp,by simp, by simp [dy]⟩
theorem Near.one : Near j 0 1 1 := by
  constructor <;> simp [dy]
theorem Near.neg (h : Near j n x y) : Near j n (-x) (-y) :=
  ⟨by simpa using h.left,by simpa using h.right,by rw [← neg_sub', norm_neg]; exact h.diff⟩
theorem Near.weaken (h : Near j n x y) (l : n ≤ m) : Near j m x y := by
  have hh := pow_le_pow_right₀ (a:=(2:ℝ)) (by norm_num) l
  exact ⟨h.left.trans hh,h.right.trans hh,h.diff.trans (mul_le_mul_of_nonneg_left hh (dypos j).le)⟩
theorem Near.mul (h : Near j m x y) (g : Near j n u v) (l : m+n ≤ k) :
    Near j k (x*u) (y*v) := by
  refine ⟨mb h.left g.left l, mb h.right g.right l, ?_⟩
  apply le_trans _ (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (a:=(2:ℝ)) (by norm_num) l) (dypos j).le)
  rw [show x*u-y*v = (x-y)*u+y*(u-v) by ring,pow_add]
  apply (Padic.nonarchimedean _ _).trans
  rw [norm_mul,norm_mul]
  apply max_le
  · rw [← mul_assoc]; exact mul_le_mul h.diff g.left (norm_nonneg _) (by unfold dy; positivity)
  · rw [mul_left_comm]; exact mul_le_mul h.right g.diff (norm_nonneg _) (by positivity)

theorem Near.add (h : Near j n x y) (g : Near j n u v) :
    Near j n (x+u) (y+v) := by
  refine ⟨(Padic.nonarchimedean _ _).trans (max_le h.left g.left),
    (Padic.nonarchimedean _ _).trans (max_le h.right g.right),?_⟩
  rw [show x+u-(y+v) = (x-y)+(u-v) by ring]
  exact (Padic.nonarchimedean _ _).trans (max_le h.diff g.diff)

theorem nearSum {α : Type} (s : Finset α) (f g : α → K)
    (h : ∀ i ∈ s, Near j n (f i) (g i)) :
    Near j n (∑ i ∈ s, f i) (∑ i ∈ s, g i) := by
  refine ⟨sumBound _ _ _ (by positivity) (fun i hi => (h i hi).left),
    sumBound _ _ _ (by positivity) (fun i hi => (h i hi).right),?_⟩
  rw [← Finset.sum_sub_distrib]
  exact sumBound _ _ _ (by unfold dy; positivity) (fun i hi => (h i hi).diff)

theorem nearD (l : ℕ) (f g : ℕ → ℕ → K)
    (h : ∀ a c, a+c=l → Near j n (f a c) (g a c)) :
    Near j n (D l f) (D l g) := by
  apply nearSum
  intro i hi
  have := Finset.mem_range.mp hi
  exact h _ _ (by omega)

theorem natNorm (a : ℕ) : ‖(a:K)‖ ≤ 1 := by simpa using Padic.norm_int_le_one (p:=2) a
theorem lowerNorm (r : ℕ) (hr : 0 < r) : 1 ≤ ‖(r:K)‖ * (2:ℝ)^(r-1) := by
  induction r using Nat.strong_induction_on with
  | ind r ih =>
    by_cases h : 2 ∣ r
    · obtain ⟨a,rfl⟩ := h
      have ha := ih a (by omega) (by omega)
      rw [Nat.cast_mul,Nat.cast_ofNat,norm_mul,normTwo]
      apply ha.trans
      have z := pow_le_pow_right₀ (a:=(2:ℝ)) (by norm_num)
        (show a-1+1 ≤ 2*a-1 by omega)
      rw [pow_succ] at z
      nlinarith [mul_le_mul_of_nonneg_left z (norm_nonneg (a:K))]
    · rw [Padic.norm_natCast_eq_one_iff.mpr (Nat.prime_two.coprime_iff_not_dvd.mpr h),one_mul]
      exact one_le_pow₀ (by norm_num)

theorem distNat {a b : ℕ} (h : a ≡ b [MOD 2^j]) : ‖(a:K) - (b:K)‖ ≤ dy j := by
  obtain ⟨d,hd⟩ := h.symm.dvd
  have he := congrArg (fun z : ℤ => (z : K)) hd
  simp only [Int.cast_pow,Int.cast_ofNat,Int.cast_sub,Int.cast_natCast,Int.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at he
  rw [he,norm_mul,norm_pow,normTwo]
  exact mul_le_of_le_one_right (by positivity) (Padic.norm_int_le_one d)

theorem chooseSmall (d r i : ℕ) (hd : 2^(j+1) ∣ d) (hr : 1 ≤ r) (hi : r ≤ i+2) :
    ‖(d.choose r:K)‖ ≤ dy j * 2^i := by
  have h := Nat.choose_mul (n:=d) (k:=r) (s:=1) hr
  rw [Nat.choose_one_right,Nat.choose_one_right] at h
  have eq : (d.choose r:K) * (r:K) = d * ((d-1).choose (r-1) : K) := by exact_mod_cast h
  have hn : ‖(d:K)‖ ≤ dy (j+1) := by
    obtain ⟨l,rfl⟩ := hd
    rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,norm_mul,norm_pow,normTwo]
    exact mul_le_of_le_one_right (by positivity) (natNorm l)
  have t := mul_le_mul_of_nonneg_left (lowerNorm r hr) (norm_nonneg (d.choose r : K))
  rw [mul_one,← mul_assoc,← norm_mul,eq,norm_mul] at t
  apply t.trans
  have u := (mul_le_of_le_one_right (norm_nonneg (d:K)) (natNorm ((d-1).choose (r-1)))).trans hn
  apply (mul_le_mul u (pow_le_pow_right₀ (a:=(2:ℝ)) (by norm_num)
    (show r-1 ≤ i+1 by omega)) (by positivity) (dypos _).le).trans
  unfold dy
  rw [pow_succ,pow_succ]; exact le_of_eq (by ring)

theorem chooseAux (a d i : ℕ) (hd : 2^(j+1) ∣ d) :
    Near j i ((d+a).choose (i+2)) (a.choose (i+2)) := by
  have le (l : ℕ) := (natNorm l).trans (one_le_pow₀ (n:=i) (by norm_num : (1:ℝ) ≤ 2))
  refine ⟨le _,le _,?_⟩
  rw [Nat.add_choose_eq,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun k m => d.choose k * a.choose m),Finset.sum_range_succ']
  simp only [Nat.sub_zero,Nat.choose_zero_right,one_mul,Nat.cast_add,add_sub_cancel_right,Nat.cast_sum]
  apply sumBound _ _ _ (by unfold dy; positivity)
  intro k hk
  have := Finset.mem_range.mp hk
  rw [Nat.cast_mul,norm_mul]
  exact (mul_le_of_le_one_right (norm_nonneg _) (natNorm _)).trans
    (chooseSmall d (k+1) i hd (by omega) (by omega))

theorem chooseNear {a b : ℕ} (h : a ≡ b [MOD 2^(j+1)]) (i : ℕ) :
    Near j i (a.choose (i+2)) (b.choose (i+2)) := by
  have aux (u v : ℕ) (l : v ≤ u) (g : u ≡ v [MOD 2^(j+1)]) :
      Near j i (u.choose (i+2)) (v.choose (i+2)) := by
    have hd : 2^(j+1) ∣ u-v := by
      have e := g.symm.dvd
      rw [← Int.ofNat_sub l] at e
      exact_mod_cast e
    simpa [Nat.sub_add_cancel l] using chooseAux v (u-v) i hd
  rcases le_total b a with l|l
  · exact aux _ _ l h
  · exact (aux _ _ l h.symm).sym
end
end Precision
