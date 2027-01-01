import Dimension
import NotAutomatic
open Finset
/-! # The count in Theorem 10.3: on the blank page the colours after `k` subdivisions span exactly `k² + k + 2` functions -/
set_option linter.all false
set_option linter.deprecated false
namespace Count
open Conant hiding X
variable {F : Type*} [Field F] {b : ℕ}

/-- The colours at a fixed position after at most `k` subdivisions, as functions of the cell. -/
def Seen (b k : ℕ) (s : Pic F) : Set (ℕ → ℕ → F) :=
  {g | ∃ n ≤ k, ∃ i < b ^ n, ∃ j < b ^ n, (g = fun p q => s.v (b ^ n * p + i) (b ^ n * q + j)) ∨
    (g = fun p q => s.h (b ^ n * p + i) (b ^ n * q + j))}

theorem address (hb : 0 < b) : ∀ n i j, i < b ^ n → j < b ^ n → ∃ ds : List (ℕ × ℕ), Digits b ds ∧ ds.length = n ∧
    ∀ p q, goX b p ds = b ^ n * p + i ∧ goY b q ds = b ^ n * q + j := by
  intro n
  induction n with
  | zero =>
    intro i j hi hj
    simp only [pow_zero, Nat.lt_one_iff] at hi hj; subst hi; subst hj
    exact ⟨[], by simp [Digits], rfl, fun p q => by simp [goX, goY]⟩
  | succ n ih =>
    intro i j hi hj
    obtain ⟨ds, h1, h2, h3⟩ := ih (i / b) (j / b) (Nat.div_lt_of_lt_mul (by rwa [pow_succ, mul_comm] at hi))
      (Nat.div_lt_of_lt_mul (by rwa [pow_succ, mul_comm] at hj))
    refine ⟨ds ++ [(i % b, j % b)], h1.append (by simp [Digits, Nat.mod_lt _ hb]), by simp [h2], fun p q => ?_⟩
    rw [goX_append, goY_append, (h3 p q).1, (h3 p q).2]
    have e : ∀ x i : ℕ, b * (b ^ n * x + i / b) + i % b = b ^ (n + 1) * x + i := by
      intro x i
      have := Nat.div_add_mod i b
      calc b * (b ^ n * x + i / b) + i % b = b * b ^ n * x + (b * (i / b) + i % b) := by ring
        _ = _ := by rw [this, pow_succ']
    exact ⟨e p i, e q j⟩

theorem goX_form (hb : 0 < b) (ds : List (ℕ × ℕ)) (hd : Digits b ds) : ∃ i < b ^ ds.length, ∃ j < b ^ ds.length,
    ∀ p q, goX b p ds = b ^ ds.length * p + i ∧ goY b q ds = b ^ ds.length * q + j := by
  induction ds using List.reverseRecOn with
  | nil => exact ⟨0, by simp, 0, by simp, fun p q => by simp [goX, goY]⟩
  | append_singleton ds d ih =>
    obtain ⟨i, hi, j, hj, h⟩ := ih fun x hx => hd x (by simp [hx])
    have h1 := hd d (by simp)
    have lt : ∀ i e, i < b ^ ds.length → e < b → b * i + e < b ^ (ds.length + 1) := by
      intro i e hi he; rw [pow_succ']
      calc b * i + e < b * i + b := by omega
        _ = b * (i + 1) := by ring
        _ ≤ _ := Nat.mul_le_mul_left _ hi
    refine ⟨b * i + d.1, by simpa using lt i d.1 hi h1.1, b * j + d.2, by simpa using lt j d.2 hj h1.2, fun p q => ?_⟩
    rw [goX_append, goY_append, (h p q).1, (h p q).2, List.length_append, List.length_singleton]
    constructor <;> simp only [goX, goY, List.foldl_cons, List.foldl_nil] <;> rw [pow_succ'] <;> ring

/-- A combination of symbols as a function on the page. -/
noncomputable def onPage (s : Pic F) : W F →ₗ[F] (ℕ → ℕ → F) := LinearMap.pi fun p => LinearMap.pi fun q => ev (val s p q)

theorem iter_st (s : Pic F) (g : ℕ → ℕ → F) (a c p q : ℕ) : (Conant.X^[a] (Y^[c] g)) p q = S^[a] (fun l => S^[c] (g l) q) p := by
  have h1 : ∀ c p q, (Y^[c] g) p q = S^[c] (g p) q := by
    intro c
    induction c with
    | zero => intro p q; rfl
    | succ c ih =>
      intro p q
      rw [Function.iterate_succ_apply', S_iter_succ, Y, S]; exact Finset.sum_congr rfl fun k _ => ih p k
  induction a generalizing p with
  | zero => exact h1 c p q
  | succ a ih =>
    rw [Function.iterate_succ_apply', S_iter_succ, Conant.X, S]; exact Finset.sum_congr rfl fun k _ => ih k

theorem onPage_inj (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) : Function.Injective (onPage (Quad.page b F)) := by
  let idx : Sym → Bool ⊕ (Bool × ℕ × ℕ)
    | .V => .inl true
    | .H => .inl false
    | .P a c => .inr (true, a, c)
    | .R a c => .inr (false, a, c)
  have hi : Function.Injective idx := by
    intro x y h; cases x <;> cases y <;> simp [idx] at h ⊢ <;> exact h
  have li := (Blank.independent (F := F) hb h0 h1).comp idx hi
  have e : onPage (Quad.page b F) = Finsupp.linearCombination F (Blank.fam (Quad.page b F) ∘ idx) := by
    refine Finsupp.lhom_ext' fun g => LinearMap.ext_ring ?_
    change onPage _ (s1 F g) = Finsupp.linearCombination F _ (Finsupp.single g 1)
    rw [Finsupp.linearCombination_single, one_smul]
    funext p q
    change ev (val _ p q) (s1 F g) = _
    rw [ev_s1]
    cases g with
    | V => rfl
    | H => rfl
    | P a c => exact (iter_st (Quad.page b F) _ a c p q).symm
    | R a c => exact (iter_st (Quad.page b F) _ a c p q).symm
  rw [e]; exact li

theorem levels_page (hb : 2 ≤ b) (n : ℕ) : levels b (Quad.page b F) n = Quad.page b F := by
  induction n with
  | zero => rfl
  | succ n ih => rw [levels_succ, ih, Quad.page_step hb]

/-- `U_k` read on the blank page is the span of the colours seen there. -/
theorem map_U (hb : 2 ≤ b) (k : ℕ) : (U F b k).map (onPage (Quad.page b F)) = Submodule.span F (Seen b k (Quad.page b F)) := by
  rw [U, Submodule.map_span]
  congr 1
  have key : ∀ ds, Digits b ds → ∀ p q w, onPage (Quad.page b F) (pullL b ds w) p q
      = ev (val (Quad.page b F) (goX b p ds) (goY b q ds)) w := by
    intro ds hd p q w
    have := ev_pullL ds hd (Quad.page b F) p q w
    rwa [levels_page hb] at this
  ext g
  constructor
  · rintro ⟨w, ⟨ds, hd, hl, h⟩, rfl⟩
    obtain ⟨i, hi, j, hj, hij⟩ := goX_form (by omega) ds hd
    refine ⟨ds.length, hl, i, hi, j, hj, ?_⟩
    rcases h with rfl | rfl
    · left; funext p q; rw [key ds hd, ev_s1, (hij p q).1, (hij p q).2]; rfl
    · right; funext p q; rw [key ds hd, ev_s1, (hij p q).1, (hij p q).2]; rfl
  · rintro ⟨n, hn, i, hi, j, hj, h⟩
    obtain ⟨ds, hd, hl, hij⟩ := address (by omega) n i j hi hj
    rcases h with rfl | rfl
    · refine ⟨_, ⟨ds, hd, by omega, Or.inl rfl⟩, ?_⟩
      funext p q; rw [key ds hd, ev_s1, (hij p q).1, (hij p q).2]; rfl
    · refine ⟨_, ⟨ds, hd, by omega, Or.inr rfl⟩, ?_⟩
      funext p q; rw [key ds hd, ev_s1, (hij p q).1, (hij p q).2]; rfl

/-- **The count in Theorem 10.3.** -/
theorem page_count {ℓ : ℕ} [Fact ℓ.Prime] (hb : 2 ≤ b) (h : ¬ ℓ ∣ b * (b - 1)) (k : ℕ) :
    Module.finrank (ZMod ℓ) (Submodule.span (ZMod ℓ) (Seen b k (Quad.page b (ZMod ℓ)))) = k ^ 2 + k + 2 := by
  have h0 : (b : ZMod ℓ) ≠ 0 := fun h' => h (((ZMod.natCast_eq_zero_iff _ _).1 h').mul_right _)
  have h1 : (b : ZMod ℓ) ≠ 1 := fun h' => h (Dvd.dvd.mul_left ((ZMod.natCast_eq_zero_iff _ _).1 (by
    rw [Nat.cast_sub (by omega), h']; simp)) _)
  rw [← map_U hb, ← theorem101 hb h k]
  exact (Submodule.equivMapOfInjective _ (onPage_inj hb h0 h1) _).finrank_eq.symm
end Count
