import WideFilter
import WideTau
import Mathlib.NumberTheory.Padics.RingHoms

/-!
# States modulo 8

`R a z`: the 2-adic integer `a` is `z` modulo 8.  One level of the gasket, modulo 8, is a finite matrix
expression on arrays that vanish outside `M × M`, for every `M ≥ 5`.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide
noncomputable section

def h8 : ℤ_[2] →+* ZMod 8 :=
  (ZMod.castHom (show 8 ∣ 2^3 by norm_num) (ZMod 8)).comp (PadicInt.toZModPow (p:=2) 3)
theorem h8_inj : ∀ u : ZMod (2^3), ZMod.castHom (show 8 ∣ 2^3 by norm_num) (ZMod 8) u = 0 → u = 0 := by decide
def mk (a : K) (h : ‖a‖ ≤ 1) : ℤ_[2] := ⟨a,h⟩
theorem h8_zero (a : K) (h : ‖a‖ ≤ 1) : h8 (mk a h) = 0 ↔ ‖a‖ ≤ dy 3 := by
  have e : h8 (mk a h) = 0 ↔ PadicInt.toZModPow (p:=2) 3 (mk a h) = 0 :=
    ⟨fun g => h8_inj _ g,fun g => by rw [h8,RingHom.comp_apply,g,map_zero]⟩
  rw [e,← RingHom.mem_ker,PadicInt.ker_toZModPow,← PadicInt.norm_le_pow_iff_mem_span_pow]
  change ‖a‖ ≤ _ ↔ _
  have : ((2:ℕ):ℝ)^(-((3:ℕ):ℤ)) = dy 3 := by norm_num [dy]
  rw [this]

def R (a : K) (z : ZMod 8) : Prop := ∃ h : ‖a‖ ≤ 1, h8 (mk a h) = z
variable {a b : K} {z w : ZMod 8}
theorem R.le (h : R a z) : ‖a‖ ≤ 1 := h.1
theorem R.add (h : R a z) (g : R b w) : R (a+b) (z+w) := by
  obtain ⟨h,rfl⟩ := h; obtain ⟨g,rfl⟩ := g
  exact ⟨addB h g,by rw [← map_add]; rfl⟩
theorem R.mul (h : R a z) (g : R b w) : R (a*b) (z*w) := by
  obtain ⟨h,rfl⟩ := h; obtain ⟨g,rfl⟩ := g
  have l : ‖a*b‖ ≤ 1 := by rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) h).trans g
  exact ⟨l,by rw [← map_mul]; rfl⟩
theorem R.nat (n : ℕ) : R (n:K) n := by
  refine ⟨Precision.natNorm n,?_⟩
  have : mk (n:K) (Precision.natNorm n) = (n : ℤ_[2]) := Subtype.ext (by simp [mk])
  rw [this,map_natCast]
theorem R.zero : R 0 0 := by simpa using R.nat 0
theorem R.sum {α : Type} (s : Finset α) (f : α → K) (g : α → ZMod 8) (h : ∀ i ∈ s, R (f i) (g i)) :
    R (∑ i ∈ s, f i) (∑ i ∈ s, g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using R.zero
  | insert i s hi ih =>
    rw [Finset.sum_insert hi,Finset.sum_insert hi]
    exact (h i (by simp)).add (ih fun j hj => h j (by simp [hj]))
theorem R.exist (h : ‖a‖ ≤ 1) : ∃ z, R a z := ⟨_,h,rfl⟩
theorem R.only (h : R a z) (g : R a w) : z = w := by
  obtain ⟨h,rfl⟩ := h; obtain ⟨g,rfl⟩ := g; rfl
theorem R.zero_iff : R a 0 ↔ ‖a‖ ≤ dy 3 := by
  constructor
  · rintro ⟨h,e⟩; exact (h8_zero a h).mp e
  · intro h
    have h1 : ‖a‖ ≤ 1 := h.trans (by norm_num [dy])
    exact ⟨h1,(h8_zero a h1).mpr h⟩
theorem R.near (h : ‖a-b‖ ≤ dy 3) (g : R b z) : R a z := by
  have := (R.zero_iff.mpr h).add g
  simpa using this
theorem R.neg (h : R a z) : R (-a) (-z) := by
  obtain ⟨y,hy⟩ := R.exist (a:=-a) (by rw [norm_neg]; exact h.le)
  have := (h.add hy).only (by rw [add_neg_cancel]; exact R.zero)
  rwa [← neg_eq_of_add_eq_zero_right this] at hy
theorem R.sub (h : R a z) (g : R b w) : R (a-b) (z-w) := by
  rw [sub_eq_add_neg,sub_eq_add_neg]; exact h.add g.neg
theorem R.four (h : R a z) : 4*z = 0 ↔ ‖a‖ ≤ 1/2 := by
  have m := (R.nat 4).mul h
  constructor
  · intro e
    rw [show ((4:ℕ):ZMod 8)*z = 0 from e,R.zero_iff,norm_mul] at m
    rw [show ((4:ℕ):K) = 2*2 by norm_num,norm_mul,normTwo] at m
    norm_num [dy] at m ⊢; linarith
  · intro e
    refine m.only (R.zero_iff.mpr ?_)
    rw [norm_mul,show ((4:ℕ):K) = 2*2 by norm_num,norm_mul,normTwo]
    norm_num [dy] at e ⊢; linarith
theorem R.two (h : R a z) : 2*z = 0 ↔ ‖a‖ ≤ 1/4 := by
  have m := (R.nat 2).mul h
  constructor
  · intro e
    rw [show ((2:ℕ):ZMod 8)*z = 0 from e,R.zero_iff,norm_mul,Nat.cast_ofNat,normTwo] at m
    norm_num [dy] at m ⊢; linarith
  · intro e
    refine m.only (R.zero_iff.mpr ?_)
    rw [norm_mul,Nat.cast_ofNat,normTwo]
    norm_num [dy] at e ⊢; linarith

/-! ### Arrays -/
abbrev Arr := ℕ → ℕ → ZMod 8
def mm (M : ℕ) (A B : Arr) (X : Arr) : Arr := fun a c =>
  ∑ i ∈ Finset.range M, ∑ j ∈ Finset.range M, A a i * B c j * X i j
/-- Product with the seed series. -/
def cw (q a c i j : ℕ) : ZMod 8 :=
  if i ≤ a ∧ j ≤ c then (tauT q (a-i) (c-j) : ZMod 8) * 2^(i*(a-i)+j*(c-j)) else 0
def cv (q M : ℕ) (Y : Arr) : Arr := fun a c =>
  ∑ i ∈ Finset.range M, ∑ j ∈ Finset.range M, cw q a c i j * Y i j
def tt (q M : ℕ) (A B A' B' : Arr) (X : Arr) : Arr := fun a c =>
  mm M A A' X a c + mm M B B' X a c + cv q M (mm M A B' X) a c

def Out (M : ℕ) (X : Arr) := ∀ i j, M ≤ i ∨ M ≤ j → X i j = 0
structure Rel (M : ℕ) (x : F) (X : Arr) : Prop where
  rel : ∀ i j, R (x (i,j)) (X i j)
  out : Out M X

structure Ent {m : Ink.Mat} (A : Rows m) (E : Arr) (s : ℕ) : Prop where
  rel : ∀ a k, R (A.ent a k) (E a k)
  band : ∀ a k, a+1 < k → E a k = 0
  high : ∀ a k, s ≤ a → k ≤ a → E a k = 0

theorem widen (M n : ℕ) (f : ℕ → ZMod 8) (h1 : ∀ i, M ≤ i → f i = 0) (h2 : ∀ i, n ≤ i → f i = 0) :
    ∑ i ∈ Finset.range n, f i = ∑ i ∈ Finset.range M, f i := by
  rcases le_total n M with h|h
  · exact Finset.sum_subset (Finset.range_mono h) fun i _ hi => h2 i (by simpa using hi)
  · exact (Finset.sum_subset (Finset.range_mono h) fun i _ hi => h1 i (by simpa using hi)).symm

theorem pairRel {m m' : Ink.Mat} {A : Rows m} {B : Rows m'} {E G : Arr} {s s' M : ℕ}
    (ha : Ent A E s) (hb : Ent B G s') {x : F} {X : Arr} (h : Rel M x X) (a c : ℕ) :
    R ((pair A B).op x (a,c)) (mm M E G X a c) := by
  have e : mm M E G X a c = ∑ i ∈ Finset.range (a+2), ∑ j ∈ Finset.range (c+2), E a i * G c j * X i j := by
    rw [mm,← widen M (a+2)]
    · apply Finset.sum_congr rfl
      intro i _
      exact (widen M (c+2) _ (fun j hj => by rw [h.out i j (Or.inr hj),mul_zero])
        (fun j hj => by rw [hb.band c j (by omega),mul_zero,zero_mul])).symm
    · intro i hi
      exact Finset.sum_eq_zero fun j _ => by rw [h.out i j (Or.inl hi),mul_zero]
    · intro i hi
      exact Finset.sum_eq_zero fun j _ => by rw [ha.band a i (by omega),zero_mul,zero_mul]
  rw [e]
  change R ((pair A B).run x (a,c)) _
  simp only [Kernel.run,pair,Finset.sum_product]
  exact R.sum _ _ _ fun i _ => R.sum _ _ _ fun j _ => ((ha.rel a i).mul (hb.rel c j)).mul (h.rel i j)

theorem mmOut {E G : Arr} {s s' M : ℕ} {A B : Ink.Mat} {U : Rows A} {V : Rows B}
    (ha : Ent U E s) (hb : Ent V G s') (hs : s ≤ M) (hs' : s' ≤ M)
    {X : Arr} : Out M (mm M E G X) := by
  intro a c h
  refine Finset.sum_eq_zero fun i hi => Finset.sum_eq_zero fun j hj => ?_
  have hi := Finset.mem_range.mp hi; have hj := Finset.mem_range.mp hj
  rcases h with h|h
  · rw [ha.high a i (by omega) (by omega)]; ring
  · rw [hb.high c j (by omega) (by omega)]; ring

theorem tauZero : ∀ c : Fin 4, ∀ i j : Fin 6, (i.val = 0 ∨ 4 ≤ j.val ∨ 5 ≤ i.val) → tauN c i j = 0 := by decide +kernel
theorem tautZero (q i j : ℕ) (h : i = 0 ∨ 4 ≤ j ∨ 5 ≤ i) : tauT q i j = 0 := by
  unfold tauT; split
  · rename_i g; exact tauZero ⟨q%4,Nat.mod_lt _ (by decide)⟩ ⟨i,g.1⟩ ⟨j,g.2⟩ h
  · rfl
theorem pow8 {n : ℕ} (h : 3 ≤ n) : (2:ZMod 8)^n = 0 := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [pow_add,show (2:ZMod 8)^3 = 0 by decide,zero_mul]
theorem cwRel (q a c i j : ℕ) : R (convEntry (Cut.tau q) (a,c) (i,j)) (cw q a c i j) := by
  unfold convEntry cw
  by_cases h : i ≤ a ∧ j ≤ c
  · rw [ite_eq_left (show ((i,j):Grid) ≤ (a,c) from h),ite_eq_left h]
    have t : R (Cut.tau q ((a,c)-(i,j))) (tauT q (a-i) (c-j) : ZMod 8) := (tauIs q (a-i) (c-j) |> R.near) (R.nat _)
    have p : R ((2:K)^cross (a,c) (i,j)) (2^(i*(a-i)+j*(c-j))) := by
      have := R.nat (2^(i*(a-i)+j*(c-j)))
      push_cast at this; exact this
    exact t.mul p
  · rw [ite_eq_right (show ¬((i,j):Grid) ≤ (a,c) from h),ite_eq_right h]; exact R.zero

theorem convRel (q M : ℕ) {y : F} {Y : Arr} (h : Rel M y Y) (a c : ℕ) :
    R (C q y (a,c)) (cv q M Y a c) := by
  have e : cv q M Y a c = ∑ i ∈ Finset.range (a+1), ∑ j ∈ Finset.range (c+1), cw q a c i j * Y i j := by
    rw [cv,← widen M (a+1)]
    · apply Finset.sum_congr rfl
      intro i _
      exact (widen M (c+1) _ (fun j hj => by rw [h.out i j (Or.inr hj),mul_zero])
        (fun j hj => by rw [cw,ite_eq_right (by omega),zero_mul])).symm
    · intro i hi
      exact Finset.sum_eq_zero fun j _ => by rw [h.out i j (Or.inl hi),mul_zero]
    · intro i hi
      exact Finset.sum_eq_zero fun j _ => by rw [cw,ite_eq_right (by omega),zero_mul]
  rw [e]
  change R ((convolution (Cut.tau q) (Cut.unit q)).run y (a,c)) _
  simp only [Kernel.run,convolution,Finset.sum_product]
  exact R.sum _ _ _ fun i _ => R.sum _ _ _ fun j _ => (cwRel q a c i j).mul (h.rel i j)

theorem cwOut (q M a c i j : ℕ) (hM : 5 ≤ M) (hi : i < M) (hj : j < 3) (h : M ≤ a ∨ M ≤ c) : cw q a c i j = 0 := by
  unfold cw; split
  · rename_i g
    rcases h with h|h
    · by_cases d : 5 ≤ a-i
      · rw [tautZero q _ _ (Or.inr (Or.inr d))]; simp
      · have : 3 ≤ i*(a-i) := by
          obtain ⟨k,hk⟩ : ∃ k, a = i+k := ⟨a-i,by omega⟩
          have : a-i = k := by omega
          rw [this]
          have : k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
          rcases this with rfl|rfl|rfl|rfl <;> omega
        rw [pow8 (by omega),mul_zero]
    · by_cases d : 4 ≤ c-j
      · rw [tautZero q _ _ (Or.inr (Or.inl d))]; simp
      · have : j = 2 ∧ c-j = 3 := by omega
        rw [this.1,show c-2 = 3 by omega,pow8 (by omega),mul_zero]
  · rfl

/-- One level modulo 8. -/
theorem levelRel {m n m' n' : Ink.Mat} {A : Rows m} {B : Rows n} {A' : Rows m'} {B' : Rows n'} {E G E' G' : Arr} {M q : ℕ}
    (hM : 5 ≤ M) (ha : Ent A E 5) (hb : Ent B G 3) (ha' : Ent A' E' 5) (hb' : Ent B' G' 3)
    (hz : ∀ a k, a < k → G' a k = 0)
    {x : F} {X : Arr} (h : Rel M x X) :
    Rel M ((pair A A').op x + (pair B B').op x + C q ((pair A B').op x)) (tt q M E G E' G' X) := by
  have inner : Rel M ((pair A B').op x) (mm M E G' X) := ⟨pairRel ha hb' h,mmOut ha hb' hM (by omega)⟩
  constructor
  · intro a c
    exact ((pairRel ha ha' h a c).add (pairRel hb hb' h a c)).add (convRel q M inner a c)
  · intro a c hh
    unfold tt
    rw [mmOut ha ha' hM hM a c hh,mmOut hb hb' (by omega) (by omega) a c hh,zero_add,zero_add]
    refine Finset.sum_eq_zero fun i hi => Finset.sum_eq_zero fun j _ => ?_
    have hi := Finset.mem_range.mp hi
    by_cases j3 : j < 3
    · rw [cwOut q M a c i j hM hi j3 hh,zero_mul]
    · rw [show mm M E G' X i j = 0 from Finset.sum_eq_zero fun u _ => Finset.sum_eq_zero fun v _ => by
        by_cases hv : v ≤ j
        · rw [hb'.high j v (by omega) hv]; ring
        · rw [hz j v (by omega)]; ring,mul_zero]
end
end Wide
