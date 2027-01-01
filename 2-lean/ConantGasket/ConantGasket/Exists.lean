import ConantGasket.Dichotomy

/-!
# Theorem 8.4: white blocks for every number of colours

Let every prime of `m` divide `b`.  Then the blank page has a bubble.  Together with Theorem 6.2 this gives
the last missing piece of Theorem 6.1: the blank page has bubbles if and only if every prime of `m` divides `b`.

The new case is `8 ∣ m`, `b ≡ 2 (mod 4)`.  In the top row, in column `p`, the sums are binomials of `p`.  One
fixed address `start ++ path` leads from there to a cell with `z = f p`, where `f p = ∑ j, p.choose j * α j`.
The numbers `α j` are highly divisible by `2` for `j ≥ 2`, and `α 1` is odd, so `f (p + 2 ^ t)` and
`f p + 2 ^ t` agree modulo `2 ^ (t + 1)`.  Hence `f` takes a value divisible by `2 ^ r`, and there the
dichotomy of Theorem 8.2 leaves only the bubble.
-/

open Finset

namespace Conant

namespace Exc

/-! ### The top row of the blank page -/

section Top

variable {A : Type*} [CommRing A]

theorem S_congr {F G : ℕ → A} (a : ℕ) : ∀ p, (∀ l < p + 1, F l = G l) → S^[a] F p = S^[a] G p := by
  induction a with
  | zero => intro p h; exact h p (by omega)
  | succ a ih =>
    intro p h
    rw [S_iter_succ, S_iter_succ]
    exact Finset.sum_congr rfl fun k hk => ih k fun l hl => h l (by
      have := Finset.mem_range.1 hk; omega)

theorem S_zero (a : ℕ) : S^[a] (fun _ => (0 : A)) = fun _ => 0 := by
  induction a with
  | zero => rfl
  | succ a ih => rw [S_iter_succ, ih]; funext p; simp [S]

theorem S_one (a p : ℕ) : S^[a] (fun _ => (1 : A)) p = (p.choose a : A) := by
  induction a generalizing p with
  | zero => simp
  | succ a ih =>
    rw [S_iter_succ, S]
    induction p with
    | zero => simp
    | succ p ihp => rw [Finset.sum_range_succ, ihp, ih, Nat.choose_succ_succ]; push_cast; ring

theorem S_lin (a p : ℕ) : S^[a] (fun l => (l : A) + 1) p = (p.choose a : A) + (p.choose (a + 1) : A) := by
  have h : (fun l : ℕ => (l : A) + 1) = (fun _ => (1 : A)) + S (fun _ => (1 : A)) := by
    funext l; simp [S, add_comm]
  rw [h, S_iter_add, Pi.add_apply, S_one, ← Function.iterate_succ_apply, S_one]

theorem top_v {b : ℕ} (hb : 0 < b) (n : ℕ) : ∀ x < b ^ n, (levels b (blank A) n).v x 0 = 1 := by
  induction n with
  | zero => intro x hx; simp only [pow_zero, Nat.lt_one_iff] at hx; simp [blank, hx]
  | succ n ih =>
    intro x hx
    have hx' : x / b < b ^ n := Nat.div_lt_of_lt_mul (by rwa [pow_succ, Nat.mul_comm] at hx)
    rw [levels_succ]
    simp only [step, stageV, Nat.zero_div]
    split_ifs with h
    · exact ih _ hx'
    · simp [blank_top b hb n]

theorem top_st {b : ℕ} (hb : 0 < b) (n p : ℕ) (hp : p < b ^ n) (a c : ℕ) :
    (st (levels b (blank A) n) p 0).p a c = (if c = 0 then (p.choose a : A) else 0) ∧
    (st (levels b (blank A) n) p 0).r a c =
      (if c = 0 then (p.choose a : A) + (p.choose (a + 1) : A) else 0) := by
  cases c with
  | zero =>
    constructor
    · simp only [st, ite_true]
      rw [← S_one a p]
      exact S_congr a p fun l _ => by simp [Pic.P, blank_top b hb n]
    · simp only [st, ite_true]
      rw [← S_lin a p]
      refine S_congr a p fun l hl => ?_
      simp only [Function.iterate_zero, id_eq, Pic.R]
      rw [Finset.sum_congr rfl fun k hk => top_v hb n k (by have := Finset.mem_range.1 hk; omega)]
      simp
  | succ c =>
    have h0 : ∀ F : ℕ → A, S^[c + 1] F 0 = 0 := fun F => by rw [S_iter_succ]; simp [S]
    simp only [st, h0, S_zero]; simp

end Top

/-! ### Linear combinations -/

/-- The part of the top row that goes with the binomial `p.choose j`. -/
def unit (j : ℕ) : St ℤ :=
  ⟨fun a c => if c = 0 ∧ a = j then 1 else 0,
   fun a c => (if c = 0 ∧ a = j then 1 else 0) + (if c = 0 ∧ a + 1 = j then 1 else 0)⟩

def nil : St ℤ := ⟨fun _ _ => 0, fun _ _ => 0⟩

def comb (f : ℕ → ℤ) : ℕ → St ℤ
  | 0 => nil
  | n + 1 => St.lin (f n) (unit n) (comb f n)

theorem comb_apply (f : ℕ → ℤ) (n a c : ℕ) :
    (comb f n).p a c = (if c = 0 ∧ a < n then f a else 0) ∧
    (comb f n).r a c = (if c = 0 ∧ a < n then f a else 0) + (if c = 0 ∧ a + 1 < n then f (a + 1) else 0) := by
  induction n with
  | zero => simp [comb, nil]
  | succ n ih =>
    simp only [comb, St.lin, unit, ih.1, ih.2]
    by_cases hc : c = 0
    · subst hc
      have e1 : (f n * (if (0 : ℕ) = 0 ∧ a = n then 1 else 0) + if (0 : ℕ) = 0 ∧ a < n then f a else 0)
          = if (0 : ℕ) = 0 ∧ a < n + 1 then f a else 0 := by
        rcases lt_trichotomy a n with h | h | h
        · simp [h, h.ne, Nat.lt_succ_of_lt h]
        · simp [h]
        · simp [h.ne', show ¬ a < n by omega, show ¬ a < n + 1 by omega]
      have e2 : (f n * (if (0 : ℕ) = 0 ∧ a + 1 = n then 1 else 0)
          + if (0 : ℕ) = 0 ∧ a + 1 < n then f (a + 1) else 0)
          = if (0 : ℕ) = 0 ∧ a + 1 < n + 1 then f (a + 1) else 0 := by
        rcases lt_trichotomy (a + 1) n with h | h | h
        · simp only [h, h.ne, Nat.lt_succ_of_lt h]; simp
        · simp [h]
        · simp only [h.ne', show ¬ a + 1 < n by omega, show ¬ a + 1 < n + 1 by omega]; simp
      refine ⟨e1, ?_⟩
      rw [← e1, ← e2]; ring
    · simp [hc]

theorem go_nil (b : ℕ) (ds : List (ℕ × ℕ)) : nil.go b ds = nil := by
  have h : St.lin 1 nil nil = nil := by ext <;> simp [St.lin, nil]
  have h1 := St.go_lin b ds 1 nil nil
  rw [h] at h1
  ext a c
  · have := congrArg (fun v => v.p a c) h1; simp only [St.lin] at this; change _ = (0 : ℤ); linarith
  · have := congrArg (fun v => v.r a c) h1; simp only [St.lin] at this; change _ = (0 : ℤ); linarith

/-- The sum `z = X²Y²P` at the end of an address. -/
noncomputable def zend (b : ℕ) (ds : List (ℕ × ℕ)) (v : St ℤ) : ℤ := (v.go b ds).p 2 2

theorem zend_comb (b : ℕ) (ds : List (ℕ × ℕ)) (f : ℕ → ℤ) (n : ℕ) :
    zend b ds (comb f n) = ∑ j ∈ range n, f j * zend b ds (unit j) := by
  induction n with
  | zero => rw [comb, zend, go_nil]; simp [nil]
  | succ n ih =>
    rw [Finset.sum_range_succ, ← ih]
    rw [comb, zend, St.go_lin]; simp only [St.lin, zend]; ring

/-! ### Weights (Lemma 8.3) -/

/-- The sum with indices `a, c` is divisible by `2 ^ (T - weight)`. -/
def Ready (T : ℕ) (v : St ℤ) : Prop := ∀ a c,
  (2 : ℤ) ^ (T - (a.choose 2 + c.choose 2)) ∣ v.p a c ∧
  (2 : ℤ) ^ (T - ((a + 1).choose 2 + c.choose 2)) ∣ v.r a c

theorem tri_succ (a : ℕ) : (a + 1).choose 2 = a.choose 2 + a := by
  have := Nat.choose_succ_succ' a 1
  rw [Nat.choose_one_right] at this; change (a + 1).choose 2 = a + a.choose 2 at this; omega

theorem tri_mono {a c : ℕ} (h : a ≤ c) : a.choose 2 ≤ c.choose 2 := Nat.choose_le_choose 2 h

theorem two_mul_dvd {x y z : ℕ} {m n : ℤ} (hm : (2 : ℤ) ^ x ∣ m) (hn : (2 : ℤ) ^ y ∣ n) (h : z ≤ x + y) :
    (2 : ℤ) ^ z ∣ m * n :=
  (pow_dvd_pow 2 h).trans (by rw [pow_add]; exact mul_dvd_mul hm hn)

section

variable {b : ℕ} (h2 : 2 ∣ b)
include h2

theorem dvd_kap (e i j : ℕ) : (2 : ℤ) ^ (2 * i - j) ∣ kap b e i j := by
  simpa using pow_dvd_kap h2 e i j

theorem dvd_jap (e i j : ℕ) : (2 : ℤ) ^ (2 * i - 2 - j) ∣ jap b e i j := by
  rw [jap]
  refine dvd_sub ((pow_dvd_pow 2 (by omega)).trans (dvd_kap h2 e i (j + 1))) ?_
  split_ifs with h
  · exact dvd_zero _
  · exact (pow_dvd_pow 2 (by omega)).trans (dvd_kap h2 e (i - 1) j)

theorem Ready.t {T : ℕ} {v : St ℤ} (h : Ready T v) (e a c : ℕ) :
    (2 : ℤ) ^ (T - ((a + 1).choose 2 + c.choose 2)) ∣ v.t b e a c := by
  rw [St.t]
  refine Finset.dvd_sum fun i hi => ?_
  have hi : i ≤ a + 1 := by have := Finset.mem_range.1 hi; omega
  have h3 := tri_succ a
  have h4 := tri_succ (a + 1)
  refine dvd_add ?_ ?_
  · refine two_mul_dvd (by simpa using dvd_kap h2 e i a) (h i c).2 ?_
    rcases Nat.lt_or_ge i (a + 1) with h5 | h5
    · have := tri_mono (show i + 1 ≤ a + 1 by omega); omega
    · obtain rfl : i = a + 1 := by omega
      omega
  · refine two_mul_dvd (by simpa using dvd_jap h2 e i a) (h i c).1 ?_
    have := tri_mono hi; omega

/-- The same sums seen from `X^a Y^c P`: the one term that raises the weight carries `b ^ a`. -/
theorem Ready.t' {T : ℕ} {v : St ℤ} (h : Ready T v) (e a c : ℕ) :
    (2 : ℤ) ^ (T - (a.choose 2 + c.choose 2)) ∣ v.t b e a c := by
  rw [St.t]
  refine Finset.dvd_sum fun i hi => ?_
  have hi : i ≤ a + 1 := by have := Finset.mem_range.1 hi; omega
  have h3 := tri_succ a
  refine dvd_add ?_ ?_
  · rcases Nat.lt_trichotomy i a with h5 | rfl | h5
    · refine two_mul_dvd (by simpa using dvd_kap h2 e i a) (h i c).2 ?_
      have := tri_mono (show i + 1 ≤ a by omega); omega
    · exact two_mul_dvd (by simpa using dvd_kap h2 e i i) (h i c).2 (by omega)
    · rw [kap_eq_zero b e h5]; simp
  · refine two_mul_dvd (by simpa using dvd_jap h2 e i a) (h i c).1 ?_
    rcases Nat.lt_or_ge i (a + 1) with h5 | h5
    · have := tri_mono (show i ≤ a by omega); omega
    · obtain rfl : i = a + 1 := by omega
      omega

theorem Ready.child {T : ℕ} {v : St ℤ} (h : Ready T v) (e f : ℕ) : Ready T (v.child b e f) := by
  intro a c
  have h3 := tri_succ a
  have h4 := tri_succ c
  constructor
  · simp only [St.child]
    refine Finset.dvd_sum fun i hi => ?_
    have hi : i ≤ c + 1 := by have := Finset.mem_range.1 hi; omega
    refine dvd_add ?_ ?_
    · have h5 : (2 : ℤ) ^ (T - (a.choose 2 + i.choose 2)) ∣ ∑ l ∈ range (a + 2), ((kap b e l a : ℤ) : ℤ) * v.p l i := by
        refine Finset.dvd_sum fun l hl => ?_
        have hl : l ≤ a + 1 := by have := Finset.mem_range.1 hl; omega
        refine two_mul_dvd (by simpa using dvd_kap h2 e l a) (h l i).1 ?_
        rcases Nat.lt_or_ge l (a + 1) with h5 | h5
        · have := tri_mono (show l ≤ a by omega); omega
        · obtain rfl : l = a + 1 := by omega
          omega
      refine two_mul_dvd (by simpa using dvd_kap h2 f i c) (by simpa using h5) ?_
      rcases Nat.lt_or_ge i (c + 1) with h5 | h5
      · have := tri_mono (show i ≤ c by omega); omega
      · obtain rfl : i = c + 1 := by omega
        omega
    · refine two_mul_dvd (by simpa using dvd_jap h2 f i c) (h.t' h2 e a i) ?_
      rcases Nat.lt_or_ge i (c + 1) with h5 | h5
      · have := tri_mono (show i ≤ c by omega); omega
      · obtain rfl : i = c + 1 := by omega
        omega
  · simp only [St.child]
    refine Finset.dvd_sum fun i hi => ?_
    have hi : i ≤ c + 1 := by have := Finset.mem_range.1 hi; omega
    refine two_mul_dvd (by simpa using dvd_kap h2 f i c) (h.t h2 e a i) ?_
    rcases Nat.lt_or_ge i (c + 1) with h5 | h5
    · have := tri_mono (show i ≤ c by omega); omega
    · obtain rfl : i = c + 1 := by omega
      omega

theorem Ready.go {T : ℕ} (ds : List (ℕ × ℕ)) {v : St ℤ} (h : Ready T v) : Ready T (v.go b ds) := by
  induction ds generalizing v with
  | nil => exact h
  | cons d ds ih => exact ih (h.child h2 d.1 d.2)

theorem zend_unit_dvd (ds : List (ℕ × ℕ)) (j : ℕ) : (2 : ℤ) ^ (j.choose 2 - 2) ∣ zend b ds (unit j) := by
  have h : Ready (j.choose 2) (unit j) := by
    intro a c
    simp only [unit]
    constructor
    · split_ifs with h
      · simp [h.1, h.2]
      · exact dvd_zero _
    · have h3 := tri_succ a
      refine dvd_add ?_ ?_
      · split_ifs with h
        · rw [show j.choose 2 - ((a + 1).choose 2 + c.choose 2) = 0 by rw [h3, h.2]; omega]; simp
        · exact dvd_zero _
      · split_ifs with h
        · simp [h.1, h.2]
        · exact dvd_zero _
  exact ((h.go h2 ds) 2 2).1

end

theorem L_go_append {A : Type*} [CommRing A] (x y w : A) (d₁ d₂ : List (ℕ × ℕ)) (v : L A) :
    v.go x y w (d₁ ++ d₂) = (v.go x y w d₁).go x y w d₂ := List.foldl_append ..

/-! ### The first three coefficients: one finite check modulo `4` -/

/-- The address before the rounds of Theorem 8.2. -/
def start : List (ℕ × ℕ) := (0, 1) :: (Eight.settle ++ Eight.settle)

theorem start_check : ∀ b2 : ZMod 4, b2 = 1 ∨ b2 = 3 →
    (⟨0,0,0,0,0,0,1,0,0, 0,0,0,1,0,0,1,0,0⟩ : L (ZMod 4)).go 2 b2 0 start = ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ ∧
    (⟨0,0,0,0,0,0,0,0,0, 0,0,0,0,0,0,1,0,0⟩ : L (ZMod 4)).go 2 b2 0 start = ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ := by
  decide +kernel

theorem start_odd : (⟨0,0,0,1,0,0,0,0,0, 1,0,0,1,0,0,0,0,0⟩ : L (ZMod 2)).go 0 1 0 start = settled := by
  decide +kernel

theorem settled_go (ds : List (ℕ × ℕ)) : settled.go 0 1 0 ds = settled := by
  induction ds with
  | nil => rfl
  | cons d ds ih => rw [L.go, List.foldl_cons, settled_child]; exact ih

section

variable {b : ℕ} (hb : b % 4 = 2)
include hb

theorem zend_one (ds : List (ℕ × ℕ)) : ¬ 2 ∣ zend b (start ++ ds) (unit 1) := by
  intro h
  let φ := Int.castRingHom (ZMod 2)
  have h1 : low ((unit 1).map φ) = ⟨0,0,0,1,0,0,0,0,0, 1,0,0,1,0,0,0,0,0⟩ := by
    ext <;> simp [low, St.map, unit, φ]
  have h3 : low (((unit 1).map φ).go b (start ++ ds)) = settled := by
    rw [low_go2 hb, h1, L_go_append, start_odd]; exact settled_go ds
  rw [St.go_map] at h3
  have h4 : ((zend b (start ++ ds) (unit 1) : ℤ) : ZMod 2) = 1 := congrArg L.p22 h3
  rw [(ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).2 (by exact_mod_cast h)] at h4
  exact absurd h4 (by decide)

theorem zend_two_three (ds : List (ℕ × ℕ)) {j : ℕ} (hj : j = 2 ∨ j = 3) : 4 ∣ zend b (start ++ ds) (unit j) := by
  let φ := Int.castRingHom (ZMod 4)
  obtain ⟨e1, e2, e3⟩ := binom_mod_four hb
  have h3 : low (((unit j).map φ).go b (start ++ ds)) = ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ := by
    rw [low_go (by rw [e1]; decide), e1, e3, L_go_append]
    have h1 : (low ((unit j).map φ)).go 2 ((b.choose 2 : ℕ) : ZMod 4) 0 start = ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ := by
      rcases hj with rfl | rfl
      · rw [show low ((unit 2).map φ) = ⟨0,0,0,0,0,0,1,0,0, 0,0,0,1,0,0,1,0,0⟩ by
          ext <;> simp [low, St.map, unit, φ]]
        exact (start_check _ e2).1
      · rw [show low ((unit 3).map φ) = ⟨0,0,0,0,0,0,0,0,0, 0,0,0,0,0,0,1,0,0⟩ by
          ext <;> simp [low, St.map, unit, φ]]
        exact (start_check _ e2).2
    rw [h1]; exact L.go_zero _ _ _ ds
  rw [St.go_map] at h3
  have h4 : ((zend b (start ++ ds) (unit j) : ℤ) : ZMod 4) = 0 := congrArg L.p22 h3
  exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ 4).1 h4

end

/-! ### The value `z` runs through all residues -/

theorem exp_bound : ∀ {e j : ℕ}, 4 ≤ j → 2 ^ e ≤ j → e + 1 ≤ j.choose 2 - 2 := by
  intro e j h4 h
  have h1 : e < j := lt_of_lt_of_le Nat.lt_two_pow_self h
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 4 := ⟨j - 4, by omega⟩
  have h2 : i + 6 ≤ (i + 4).choose 2 := by
    induction i with
    | zero => decide
    | succ i _ =>
      have h5 : ∀ n, n + 6 ≤ (n + 4).choose 2 := by
        intro n
        induction n with
        | zero => decide
        | succ n ih => have := tri_succ (n + 4); rw [show n + 1 + 4 = n + 4 + 1 by omega]; omega
      exact h5 (i + 1)
  omega

/-- `2 ^ t` divides `2 ^ e * (2 ^ t).choose i` if `2 ^ e` is the power of two in `i`. -/
theorem choose_pow {t i : ℕ} (hi : i ≠ 0) : ∃ e, 2 ^ e ≤ i ∧ 2 ^ t ∣ 2 ^ e * (2 ^ t).choose i := by
  obtain ⟨e, o, ho, rfl⟩ := Nat.exists_eq_two_pow_mul_odd hi
  have ho0 : 0 < o := Nat.pos_of_ne_zero fun h => hi (by simp [h])
  refine ⟨e, Nat.le_mul_of_pos_right _ ho0, ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, 2 ^ t = n + 1 := Nat.exists_eq_succ_of_ne_zero (by positivity)
  obtain ⟨i', hi'⟩ : ∃ i', 2 ^ e * o = i' + 1 := ⟨2 ^ e * o - 1, by omega⟩
  have h := Nat.add_one_mul_choose_eq n i'
  rw [← hn, ← hi'] at h
  have h1 : 2 ^ t ∣ o * (2 ^ e * (2 ^ t).choose (2 ^ e * o)) := ⟨n.choose i', by rw [h]; ring⟩
  exact (Nat.Coprime.pow_left t ((Nat.coprime_two_left).2 ho)).dvd_of_dvd_mul_left h1

/-- If `α 1` is odd and the later `α j` are divisible enough, `∑ α j * p.choose j` moves by `2 ^ t` when `p`
does, modulo `2 ^ (t + 1)`. -/
theorem shift {α : ℕ → ℤ} (h1 : ¬ 2 ∣ α 1) (h23 : ∀ j, j = 2 ∨ j = 3 → 4 ∣ α j)
    (h4 : ∀ j, (2 : ℤ) ^ (j.choose 2 - 2) ∣ α j) (N p t : ℕ) (hN : 2 ≤ N) :
    (2 : ℤ) ^ (t + 1) ∣ (∑ j ∈ range N, ((p + 2 ^ t).choose j : ℤ) * α j)
      - (∑ j ∈ range N, (p.choose j : ℤ) * α j) - 2 ^ t := by
  have key : ∀ j, 2 ≤ j → (2 : ℤ) ^ (t + 1) ∣ (((p + 2 ^ t).choose j : ℤ) - p.choose j) * α j := by
    intro j hj
    have hα : ∀ e, 2 ^ e ≤ j → (2 : ℤ) ^ (e + 1) ∣ α j := by
      intro e he
      rcases Nat.lt_or_ge j 4 with h | h
      · have h5 : e ≤ 1 := by
          by_contra h6
          have := Nat.pow_le_pow_right (show 0 < 2 by omega) (show 2 ≤ e by omega)
          omega
        exact (pow_dvd_pow 2 (show e + 1 ≤ 2 by omega)).trans (by simpa using h23 j (by omega))
      · exact (pow_dvd_pow 2 (exp_bound h he)).trans (h4 j)
    rw [Nat.add_choose_eq, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, ← Finset.sum_range_reflect,
      Finset.sum_range_succ']
    push_cast
    simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, Nat.sub_zero, Nat.sub_self, Nat.choose_zero_right,
      Nat.cast_one, mul_one, add_sub_cancel_right, Finset.sum_mul]
    refine Finset.dvd_sum fun i hi => ?_
    have hi := Finset.mem_range.1 hi
    rw [show j - (j - (i + 1)) = i + 1 by omega]
    obtain ⟨e, he, hd⟩ := choose_pow (t := t) (i := i + 1) (by omega)
    obtain ⟨β, hβ⟩ := hα e (by omega)
    obtain ⟨c, hc⟩ := hd
    have hc' : (2 : ℤ) ^ e * ((2 ^ t).choose (i + 1) : ℕ) = 2 ^ t * c := by exact_mod_cast hc
    refine ⟨(p.choose (j - (i + 1)) : ℤ) * c * β, ?_⟩
    rw [hβ]
    calc _ = (p.choose (j - (i + 1)) : ℤ) * (2 ^ e * ((2 ^ t).choose (i + 1) : ℕ)) * 2 * β := by
          rw [pow_succ]; push_cast; ring
      _ = _ := by rw [hc', pow_succ]; ring
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 2 := ⟨N - 2, by omega⟩
  rw [← Finset.sum_sub_distrib, Finset.sum_range_succ', Finset.sum_range_succ']
  obtain ⟨γ, hγ⟩ : ∃ γ, α 1 = 2 * γ + 1 := by
    exact ⟨α 1 / 2, by omega⟩
  have e : ∀ x : ℤ, x + (((p + 2 ^ t).choose (0 + 1) : ℕ) * α (0 + 1) - ((p.choose (0 + 1) : ℕ) : ℤ) * α (0 + 1))
      + (((p + 2 ^ t).choose 0 : ℕ) * α 0 - ((p.choose 0 : ℕ) : ℤ) * α 0) - 2 ^ t = x + 2 ^ (t + 1) * γ := by
    intro x; simp only [zero_add, Nat.choose_one_right, Nat.choose_zero_right, hγ]; push_cast; ring
  rw [e]
  refine dvd_add (Finset.dvd_sum fun j _ => ?_) (dvd_mul_right _ _)
  rw [← sub_mul]; exact key (j + 1 + 1) (by omega)

theorem exists_zero {α : ℕ → ℤ} (h1 : ¬ 2 ∣ α 1) (h23 : ∀ j, j = 2 ∨ j = 3 → 4 ∣ α j)
    (h4 : ∀ j, (2 : ℤ) ^ (j.choose 2 - 2) ∣ α j) (t : ℕ) :
    ∃ p, (2 : ℤ) ^ t ∣ ∑ j ∈ range (p + 1), (p.choose j : ℤ) * α j := by
  have ext : ∀ p N, p + 1 ≤ N → ∑ j ∈ range N, (p.choose j : ℤ) * α j
      = ∑ j ∈ range (p + 1), (p.choose j : ℤ) * α j := by
    intro p N h
    refine (Finset.sum_subset (Finset.range_mono h) fun j _ hj => ?_).symm
    rw [Nat.choose_eq_zero_of_lt (by simpa using hj)]; simp
  induction t with
  | zero => exact ⟨0, by simp⟩
  | succ t ih =>
    obtain ⟨p, c, hc⟩ := ih
    by_cases h : 2 ∣ c
    · obtain ⟨d, rfl⟩ := h
      exact ⟨p, d, by rw [hc, pow_succ]; ring⟩
    · refine ⟨p + 2 ^ t, ?_⟩
      obtain ⟨d, hd⟩ : ∃ d, c = 2 * d + 1 := ⟨c / 2, by omega⟩
      have h5 := shift h1 h23 h4 (p + 2 ^ t + 2) p t (Nat.le_add_left _ _)
      rw [ext (p + 2 ^ t) _ (by linarith), ext p _ (by linarith [Nat.zero_le (2 ^ t)]), hc, hd] at h5
      have h6 := dvd_add h5 (show (2 : ℤ) ^ (t + 1) ∣ 2 ^ (t + 1) * (d + 1) from dvd_mul_right _ _)
      refine h6.trans (dvd_of_eq ?_)
      rw [pow_succ]; ring

/-! ### The bubble -/

theorem exists_bubble_two {b k : ℕ} (hb : b % 4 = 2) (hk : 2 ≤ k) :
    ∃ n x y, x < b ^ n ∧ y < b ^ n ∧ Bubble b (levels b (blank (ZMod (2 ^ k))) n) x y := by
  obtain ⟨r, hr⟩ : ∃ r, k = r + 2 := ⟨k - 2, by omega⟩
  have hb0 : 0 < b := by omega
  have h2b : 2 ∣ b := by omega
  have := NeZero.mk (pow_ne_zero k two_ne_zero)
  set ds := start ++ path k r with hds
  obtain ⟨p, hp⟩ := exists_zero (zend_one hb (path k r)) (fun j hj => zend_two_three hb (path k r) hj)
    (fun j => zend_unit_dvd h2b (start ++ path k r) j) r
  rw [← zend_comb b ds (fun j => (p.choose j : ℤ))] at hp
  have hpb : p < b ^ p := Nat.lt_pow_self (by omega)
  let φ := Int.castRingHom (ZMod (2 ^ k))
  have htop : st (levels b (blank (ZMod (2 ^ k))) p) p 0 = (comb (fun j => (p.choose j : ℤ)) (p + 1)).map φ := by
    ext a c
    · rw [(top_st hb0 p p hpb a c).1]
      simp only [St.map, (comb_apply _ _ a c).1, φ]
      by_cases hc : c = 0
      · by_cases ha : a < p + 1
        · simp [hc, ha]
        · simp [hc, ha, Nat.choose_eq_zero_of_lt (show p < a by omega)]
      · simp [hc]
    · rw [(top_st hb0 p p hpb a c).2]
      simp only [St.map, (comb_apply _ _ a c).2, φ]
      by_cases hc : c = 0
      · by_cases ha : a < p + 1
        · by_cases ha' : a + 1 < p + 1
          · simp [hc, ha, ha']
          · simp only [hc, ha, ha']; simp [Nat.choose_eq_zero_of_lt (show p < a + 1 by omega)]
        · simp only [hc, ha, show ¬ a + 1 < p + 1 by omega]
          simp [Nat.choose_eq_zero_of_lt (show p < a by omega), Nat.choose_eq_zero_of_lt (show p < a + 1 by omega)]
      · simp [hc]
  have hdig : Digits b ds := by
    refine Digits.append ?_ (digits_path hb)
    intro d hd
    have := (by decide : ∀ d ∈ start, d.1 < 2 ∧ d.2 < 2) d hd
    omega
  have hst := st_go ds hdig (levels b (blank (ZMod (2 ^ k))) p) p 0
  have hin := inside_go ds hdig p 0
  refine ⟨p + ds.length, goX b p ds, goY b 0 ds, ?_, ?_, ?_⟩
  · have := hin.1
    rw [pow_add]; exact (Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [this]; exact hpb)
  · have := hin.2
    rw [pow_add]; exact (Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [this]; exact pow_pos hb0 _)
  · rw [levels_add]
    refine dead_bubble hb hk hr ?_
    rw [hst]
    have hz : ((st (levels b (blank (ZMod (2 ^ k))) p) p 0).go b ds).p 2 2
        = ((zend b ds (comb (fun j => (p.choose j : ℤ)) (p + 1)) : ℤ) : ZMod (2 ^ k)) := by
      rw [htop, St.go_map]; rfl
    rw [hds, St.go_append] at hz ⊢
    rcases path_final hb (r := r) hk ((st (levels b (blank (ZMod (2 ^ k))) p) p 0).go b start) with h | h
    · exfalso
      obtain ⟨i, hi, u, w, he, hw, hs⟩ := h
      rw [he] at hz
      change 2 ^ i * u.p 2 2 + w.p 2 2 = _ at hz
      rw [(hw 2 (by omega) 2 (by omega)).1, add_zero] at hz
      have h22 : to2 (by omega : 1 ≤ k) (u.p 2 2) = 1 := congrArg L.p22 hs
      generalize u.p 2 2 = y at hz h22
      rw [← ZMod.natCast_zmod_val y] at hz h22
      rw [map_natCast] at h22
      have hodd : ¬ 2 ∣ y.val := by
        intro h; rw [(ZMod.natCast_eq_zero_iff _ _).2 h] at h22; exact absurd h22 (by decide)
      generalize zend b (start ++ path k r) (comb (fun j => (p.choose j : ℤ)) (p + 1)) = Z at hz hp
      have h5 : (((2 ^ i * y.val : ℤ) - Z : ℤ) : ZMod (2 ^ k)) = 0 := by
        push_cast; rw [hz, sub_self]
      have h6 : (2 : ℤ) ^ k ∣ (2 ^ i * y.val : ℤ) - Z := by
        have := (ZMod.intCast_zmod_eq_zero_iff_dvd _ (2 ^ k)).1 h5; exact_mod_cast this
      have h7 : (2 : ℤ) ^ (i + 1) ∣ 2 ^ i * y.val := by
        have := dvd_add ((pow_dvd_pow 2 (show i + 1 ≤ k by omega)).trans h6)
          ((pow_dvd_pow 2 (show i + 1 ≤ r by omega)).trans hp)
        simpa using this
      rw [pow_succ] at h7
      have h8 := Int.dvd_of_mul_dvd_mul_left (by positivity) h7
      exact hodd (by exact_mod_cast h8)
    · exact h

end Exc

/-- **Theorem 8.4.**  If every prime of `m` divides `b`, the blank page has a bubble. -/
theorem exists_bubble {b m : ℕ} (hb : 2 ≤ b) (hm : m ≠ 0) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b) :
    ∃ n x y, x < b ^ n ∧ y < b ^ n ∧ Bubble b (levels b (blank (ZMod m)) n) x y := by
  have hb0 : 0 < b := by omega
  have page : ∀ {ds : List (ℕ × ℕ)} {n x y : ℕ}, Digits b ds → x < b ^ n → y < b ^ n →
      goX b x ds < b ^ (n + ds.length) ∧ goY b y ds < b ^ (n + ds.length) := by
    intro ds n x y h hx hy
    have hin := inside_go ds h x y
    rw [pow_add]
    exact ⟨(Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [hin.1]; exact hx),
      (Nat.div_lt_iff_lt_mul (pow_pos hb0 _)).1 (by rw [hin.2]; exact hy)⟩
  by_cases hex : 8 ∣ m ∧ b % 4 = 2
  · obtain ⟨h8, h4⟩ := hex
    obtain ⟨k, o, ho, rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm
    have hc : (2 ^ k).Coprime o := (Nat.coprime_two_left.2 ho).pow_left k
    have hk : 2 ≤ k := by
      by_contra hk
      have h1 : 8 ∣ 2 ^ k := (Nat.Coprime.dvd_of_dvd_mul_right
        (show (8 : ℕ).Coprime o from (Nat.coprime_two_left.2 ho).pow_left 3) h8)
      have := Nat.le_of_dvd (by positivity) h1
      interval_cases k <;> simp at this
    have ho0 : o ≠ 0 := fun h => hm (by simp [h])
    obtain ⟨n, x, y, hx, hy, h⟩ := Exc.exists_bubble_two h4 hk
    obtain ⟨d, hd', u⟩ := exists_universal_all hb ho0 (fun ℓ h1 h2 => hd ℓ h1 (h2.mul_left _))
      (fun h => (Nat.not_even_iff_odd.2 ho) (even_iff_two_dvd.2 ((show 2 ∣ 8 by norm_num).trans h.1)))
    have := NeZero.mk hm
    let φ₁ := ZMod.castHom (Nat.dvd_mul_right (2 ^ k) o) (ZMod (2 ^ k))
    let φ₂ := ZMod.castHom (Nat.dvd_mul_left o (2 ^ k)) (ZMod o)
    have sep : ∀ a : ZMod (2 ^ k * o), φ₁ a = 0 → φ₂ a = 0 → a = 0 := by
      intro a h1 h2
      rw [← ZMod.natCast_zmod_val a] at h1 h2 ⊢
      rw [map_natCast, ZMod.natCast_eq_zero_iff] at h1 h2
      exact (ZMod.natCast_eq_zero_iff _ _).2 (hc.mul_dvd_of_dvd_of_dvd h1 h2)
    have hbl : ∀ {B : Type} [CommRing B] (φ : ZMod (2 ^ k * o) →+* B),
        (blank (ZMod (2 ^ k * o))).map φ = blank B := by
      intro B _ φ; ext <;> simp [blank, Pic.map]
    obtain ⟨px, py⟩ := page hd' hx hy
    refine ⟨n + d.length, goX b x d, goY b y d, px, py, ?_⟩
    have a₁ := h.inside hb (inside_go d hd' x y)
    rw [← hbl φ₁, ← levels_add, levels_map] at a₁
    have a₂ := u (levels b (blank (ZMod o)) n) x y
    rw [← hbl φ₂, ← levels_add, levels_map] at a₂
    intro n' x' y' hin
    have b₁ := a₁ n' x' y' hin
    have b₂ := a₂ n' x' y' hin
    rw [levels_map] at b₁ b₂
    exact ⟨fun h => sep _ (b₁.1 h) (b₂.1 h), fun h => sep _ (b₁.2 h) (b₂.2 h)⟩
  · obtain ⟨ds, hu⟩ := exists_universal_all hb hm hd hex
    obtain ⟨px, py⟩ := page (n := 0) (x := 0) (y := 0) hu.1 (by simp) (by simp)
    exact ⟨0 + ds.length, _, _, px, py, by rw [Nat.zero_add]; exact hu.2 _ 0 0⟩

/-- **Theorem 6.1, existence.**  The blank page has a bubble if and only if every prime of `m` divides `b`. -/
theorem bubble_iff_primes {b m : ℕ} (hb : 2 ≤ b) (hm : m ≠ 0) :
    (∃ n x y, x < b ^ n ∧ y < b ^ n ∧ Bubble b (levels b (blank (ZMod m)) n) x y) ↔
      ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b := by
  refine ⟨?_, exists_bubble hb hm⟩
  rintro ⟨n, x, y, -, -, h⟩ ℓ h1 h2
  by_contra h3
  exact no_bubble_of_prime hb h1 h2 h3 n x y h

end Conant
