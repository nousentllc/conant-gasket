import Bands
open Conant Reach ReachBudget Six Mult Escape Page
namespace Ink
noncomputable section

theorem triPlus (i j : ℕ) : tri (i+j) = tri i + tri j + i*j := by
  induction j with
  | zero => simp [tri]
  | succ j ih =>
    rw [Nat.add_succ,tri,tri,ih,Nat.mul_succ]; omega

theorem splitWt (k i : Grid) (h : i ≤ k) :
    wt (k-i) + cross k i + wt i = wt k := by
  have h1 := triPlus i.1 (k.1-i.1)
  have h2 := triPlus i.2 (k.2-i.2)
  rw [Nat.add_sub_of_le h.1] at h1
  rw [Nat.add_sub_of_le h.2] at h2
  simp only [wt,cross,Prod.fst_sub,Prod.snd_sub]
  omega

def box (k : Grid) := Finset.range (k.1+1) ×ˢ Finset.range (k.2+1)
def mulTau (x : Series) : Series :=
  fun k => ∑ i ∈ box k, coeff (k-i) * x i
def liftPen (p : Pens) : Series := fun k => (p k : K)
def PP (e : Bool) (k i : ℕ) : K := (kap 2 e.toNat i k : K)
def JJ (e : Bool) (k i : ℕ) : K := (jap 2 e.toNat i k : K)
abbrev Mat := ℕ → ℕ → K
def two (A B : Mat) (x : Series) : Series := fun k =>
  ∑ i ∈ Finset.range (k.1+2) ×ˢ Finset.range (k.2+2), A k.1 i.1 * B k.2 i.2 * x i
def advance (e f : Bool) (x : Series) : Series :=
  two (JJ e) (JJ f) x + two (PP e) (PP f) x + mulTau (two (JJ e) (PP f) x)

theorem unscale (x : F) (k : Grid) : raw x k * 2^wt k = x k := by
  rw [raw,div_mul_cancel₀ _ (by positivity)]

theorem convScale (x : Series) (k : Grid) :
    mulTau x k * 2^wt k = ∑ i ∈ box k, convEntry tau k i * (x i * 2^wt i) := by
  rw [mulTau,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  have h : i ≤ k := by
    simpa [box,Prod.le_def] using hi
  rw [convEntry,ite_eq_left h,← rawEq,← unscale tau (k-i)]
  have v : (2:K)^wt k = 2^wt (k-i) * 2^cross k i * 2^wt i := by
    rw [← pow_add,← pow_add,splitWt _ _ h]
  rw [v]; ring

theorem penRaw (x : F) (s : St ℤ) :
    Encodes x s ↔ raw x = liftPen (pArr s) + mulTau (liftPen (rArr s)) := by
  have eq (k : Grid) :
      raw x k = (liftPen (pArr s) + mulTau (liftPen (rArr s))) k ↔
      x k = scaled (pArr s) k + ∑ i ∈ box k, convEntry tau k i * scaled (rArr s) i := by
    rw [← mul_left_inj' (by positivity : (2:K)^wt k ≠ 0),unscale,Pi.add_apply,
      add_mul,convScale]
    rfl
  rw [funext_iff]
  exact ⟨fun h k => (eq k).mpr (h k),fun h k => (eq k).mp (h k)⟩

def scales (A : Band) (a : Mat) :=
  ∀ k i, A.coeff k i * 2^tri i = a k i * 2^tri k

theorem tensorScale {A B : Band} {a b : Mat} (ha : scales A a) (hb : scales B b)
    (x : F) (k : Grid) : two a b (raw x) k * 2^wt k = (tensor A B).op x k := by
  change _ = (tensor A B).run x k
  simp only [two,Kernel.run,tensor,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [← unscale x i,wt,wt,pow_add,pow_add]
  linear_combination - b k.2 i.2 * 2^tri k.2 * raw x i * ha k.1 i.1 -
    A.coeff k.1 i.1 * 2^tri i.1 * raw x i * hb k.2 i.2

theorem transferRaw (e f : Bool) (x : F) : raw (op e f x) = advance e f (raw x) := by
  funext k
  apply mul_right_cancel₀ (by positivity : (2:K)^wt k ≠ 0)
  rw [unscale,advance,Pi.add_apply,Pi.add_apply,add_mul,add_mul,
    tensorScale (show scales (J e) (JJ e) from scaleJ e) (show scales (J f) (JJ f) from scaleJ f),
    tensorScale (show scales (P e) (PP e) from scalePull e) (show scales (P f) (PP f) from scalePull f),
    convScale]
  change _ + _ + (convolution tau unit).run ((tensor (J e) (P f)).op x) k = _
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [tensorScale (show scales (J e) (JJ e) from scaleJ e)
    (show scales (P f) (PP f) from scalePull f)]
  rfl
end
end Ink
