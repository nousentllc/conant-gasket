import Multiplier
import Mathlib.Tactic.Ring
open Six Reach Mult
namespace Escape
noncomputable section

theorem subB {a b : K} {c : ℝ} (ha : ‖a‖ ≤ c) (hb : ‖b‖ ≤ c) : ‖a-b‖ ≤ c := by
  rw [sub_eq_add_neg]
  exact (Padic.nonarchimedean _ _).trans (max_le ha (by simpa))

def delta (A : Bool → Band) : Band where
  coeff k i := (A true).coeff k i - (A false).coeff k i
  unit k i := subB ((A true).unit k i) ((A false).unit k i)
  stop k i h := by rw [(A true).stop _ _ h,(A false).stop _ _ h,sub_zero]

theorem localJ (e : Bool) (k i : ℕ) (hi : k+1 < i) : j e k i = 0 := by
  have z : poly (1+e.toNat) (i-1) k = 0 := by
    apply Finset.sum_eq_zero
    intro a _
    simp [show ¬i-1+a ≤ k by omega]
  simp [j,show i ≠ k+1 by omega,show i ≠ 0 by omega,z]

theorem localP (e : Bool) (k i : ℕ) (hi : k < i) : pull e k i = 0 := by
  have z : poly e.toNat i k = 0 := by
    apply Finset.sum_eq_zero
    intro a _
    simp [show ¬i+a ≤ k by omega]
  simp [pull,z]

theorem jSmall (k i : ℕ) (hi : 2 ≤ i) : ‖(delta J).coeff k i‖ ≤ 1/2 := by
  change ‖j true k i - j false k i‖ ≤ _
  rcases lt_trichotomy i (k+1) with a|a|a
  · by_cases h : 3 ≤ k
    · exact subB (by simpa [dy] using jdec true k i 1 h (by omega))
        (by simpa [dy] using jdec false k i 1 h (by omega))
    have hk : k=2 := by omega
    have hi' : i=2 := by omega
    subst k i
    have eq : j true 2 2 - j false 2 2 = 2 := by norm_num [j,poly,Finset.sum_range_succ,Nat.choose]
    rw [eq,normTwo]
  · rw [a,jshift,jshift,sub_self,norm_zero]; norm_num
  · rw [localJ _ _ _ a,localJ _ _ _ a,sub_self,norm_zero]; norm_num

theorem pSmall (k i : ℕ) (hi : 2 ≤ i) : ‖(delta P).coeff k i‖ ≤ 1/2 := by
  change ‖pull true k i - pull false k i‖ ≤ _
  by_cases h : 3 ≤ k
  · exact subB (by simpa [dy] using pdec true k i 1 h)
      (by simpa [dy] using pdec false k i 1 h)
  by_cases H : k < i
  · rw [localP _ _ _ H,localP _ _ _ H,sub_self,norm_zero]; norm_num
  have hk : k=2 := by omega
  have hi' : i=2 := by omega
  subst k i
  norm_num [pull,poly,Finset.sum_range_succ,Nat.choose]

def op (e f : Bool) := T tau unit e f
def mix (x : F) : F := op true true x - op true false x - op false true x + op false false x

theorem expansion (A B : Bool → Band) (x : F) :
    (tensor (delta A) (delta B)).op x =
      (tensor (A true) (B true)).op x - (tensor (A true) (B false)).op x -
      (tensor (A false) (B true)).op x + (tensor (A false) (B false)).op x := by
  apply ZeroAtInftyContinuousMap.ext
  intro k
  change (tensor (delta A) (delta B)).run x k =
      (tensor (A true) (B true)).run x k - (tensor (A true) (B false)).run x k -
      (tensor (A false) (B true)).run x k + (tensor (A false) (B false)).run x k
  simp only [Kernel.run,tensor,delta,← Finset.sum_sub_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem formula (x : F) : mix x =
    (tensor (delta J) (delta J)).op x + (tensor (delta P) (delta P)).op x +
    (convolution tau unit).op ((tensor (delta J) (delta P)).op x) := by
  rw [expansion,expansion,expansion,map_add,map_sub,map_sub]
  have Tapply (e f : Bool) : op e f x =
      (tensor (J e) (J f)).op x + (tensor (P e) (P f)).op x +
      (convolution tau unit).op ((tensor (J e) (P f)).op x) := rfl
  simp only [mix,Tapply]
  abel

def High (x : F) := ∀ i : Grid, i.1 ≤ 1 → i.2 ≤ 1 → x i = 0

theorem contractPart (A B : Band)
    (a : ∀ k i, 2 ≤ i → ‖A.coeff k i‖ ≤ 1/2)
    (b : ∀ k i, 2 ≤ i → ‖B.coeff k i‖ ≤ 1/2)
    (x : F) (h : High x) : ‖(tensor A B).op x‖ ≤ ‖x‖/2 := by
  apply (bound _ _ (by positivity)).mpr
  intro k
  change ‖(tensor A B).run x k‖ ≤ _
  apply sumBound _ _ _ (by positivity)
  intro i _
  change ‖A.coeff k.1 i.1 * B.coeff k.2 i.2 * x i‖ ≤ _
  by_cases hi : i.1 ≤ 1 ∧ i.2 ≤ 1
  · rw [h i hi.1 hi.2,mul_zero,norm_zero]; positivity
  have u : ‖A.coeff k.1 i.1 * B.coeff k.2 i.2‖ ≤ dy 1 :=
    productSmall (A.unit _ _) (B.unit _ _) (by
      by_cases v : 2 ≤ i.1
      · exact Or.inl (by simpa [dy] using a k.1 i.1 v)
      · exact Or.inr (by simpa [dy] using b k.2 i.2 (by omega)))
  rw [norm_mul]
  have H := mul_le_mul u (coord x i) (norm_nonneg _) (dypos 1).le
  simp only [dy,pow_one] at H
  linarith

theorem contracts (x : F) (h : High x) : ‖mix x‖ ≤ ‖x‖/2 := by
  rw [formula]
  exact addBound _ _ _ (addBound _ _ _
    (contractPart _ _ jSmall jSmall x h) (contractPart _ _ pSmall pSmall x h))
    (((convolution tau unit).contraction _).trans (contractPart _ _ jSmall pSmall x h))
end
end Escape
