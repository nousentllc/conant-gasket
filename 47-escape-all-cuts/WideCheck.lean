import WideBar

/-! # The entries modulo 8, for every `b = 4q+2` -/

open Reach CutNorm
open Six hiding pair digit
namespace Wide

/-! ### Entries modulo 8 -/
def Jm (q e : ℕ) : Arr := fun a k => (jn q e a k : ZMod 8)
def Sm (q e : ℕ) : Arr := fun a k => (sn q e a k : ZMod 8)

theorem zero8 {n : ℕ} {r : ℕ} (h : 2^r ∣ n) (hr : 3 ≤ r) : (n : ZMod 8) = 0 :=
  (ZMod.natCast_eq_zero_iff _ _).mpr ((pow_dvd_pow 2 hr).trans h)
theorem jHigh (q e a k : ℕ) (ha : 5 ≤ a) (hk : k ≤ a) : Jm q e a k = 0 := by
  rcases hk.eq_or_lt with h|h
  · subst h; exact zero8 (AllCuts.diagonal _ _ _ _ _) (by omega)
  · exact zero8 (AllCuts.lower _ _ _ _ _ _ h) (by omega)
theorem sHigh (q e a k : ℕ) (ha : 3 ≤ a) (hk : k ≤ a) : Sm q e a k = 0 :=
  zero8 (AllCuts.substitution _ _ _ _ _ _ ha hk) ha
theorem jBand (q e a k : ℕ) (h : a+1 < k) : Jm q e a k = 0 := by
  rw [Jm,jn,AllCuts.band _ _ _ _ _ _ h,Nat.cast_zero]
theorem sBand (q e a k : ℕ) (h : a < k) : Sm q e a k = 0 := by
  rw [Sm,sn,AllCuts.S,ite_eq_right (by omega),Nat.cast_zero]
theorem jEntries (q e : ℕ) : Ent (jRow q e) (Jm q e) 5 :=
  ⟨fun a k => by rw [jEnt]; exact R.nat _,jBand q e,jHigh q e⟩
theorem sEntries (q e : ℕ) : Ent (sRow q e) (Sm q e) 3 :=
  ⟨fun a k => by rw [sEnt]; exact R.nat _,fun a k h => sBand q e a k (by omega),sHigh q e⟩
theorem djEntries (q e : ℕ) : Ent (dJ q e) (fun a k => Jm q e a k - Jm q 0 a k) 5 :=
  ⟨fun a k => ((jEntries q e).rel a k).sub ((jEntries q 0).rel a k),
   fun a k h => by rw [jBand _ _ _ _ h,jBand _ _ _ _ h,sub_self],
   fun a k h g => by rw [jHigh _ _ _ _ h g,jHigh _ _ _ _ h g,sub_self]⟩
theorem dsEntries (q e : ℕ) : Ent (dS q e) (fun a k => Sm q e a k - Sm q 0 a k) 3 :=
  ⟨fun a k => ((sEntries q e).rel a k).sub ((sEntries q 0).rel a k),
   fun a k h => by rw [sBand _ _ _ _ (by omega),sBand _ _ _ _ (by omega),sub_self],
   fun a k h g => by rw [sHigh _ _ _ _ h g,sHigh _ _ _ _ h g,sub_self]⟩

/-- The entries as polynomials in `q`. -/
def j8 (q : ZMod 8) (e a k : ℕ) : ZMod 8 :=
  let β := 4*q+1; let h := (2*q+1)*(4*q+1); let b := 4*q+2
  match a,k with
  | 0,0 => e
  | 1,0 => (e.choose 2 : ℕ)
  | 1,1 => β*e+h
  | 2,0 => 2*(e.choose 3 : ℕ)
  | 2,1 => 2*(β*(e.choose 2 : ℕ)+h*e)
  | 2,2 => β*(b*e+h)+h*b
  | 3,2 => 4*(e+1)
  | 3,3 => β*(b*b*e+2*h*b)+h*b*b
  | 4,4 => 4
  | a,k => if k = a+1 then β*(2*q+1)^a else 0
def s8 (q : ZMod 8) (e a k : ℕ) : ZMod 8 :=
  let h := (2*q+1)*(4*q+1); let b := 4*q+2
  match a,k with
  | 0,0 => 1
  | 1,0 => e
  | 1,1 => b
  | 2,0 => 2*(e.choose 2 : ℕ)
  | 2,1 => 2*(b*e+h)
  | 2,2 => b*b
  | _,_ => 0

theorem third (q : ℕ) : 2*(CutOps.ht q 0 : ZMod 8) = 0 := by
  have h : (4*q+2).choose 3 * 3 = (2*q+1)*(4*q+1)*(4*q) := by
    have h2 : (4*q+2).choose 2 = (2*q+1)*(4*q+1) := by
      rw [Nat.choose_two_right,show 4*q+2-1 = 4*q+1 by omega,show (4*q+2)*(4*q+1) = 2*((2*q+1)*(4*q+1)) by ring]
      exact Nat.mul_div_cancel_left _ two_pos
    have := Nat.choose_succ_right_eq (4*q+2) 2
    rwa [h2,show 4*q+2-2 = 4*q by omega] at this
  have h' := congrArg (Nat.cast : ℕ → ZMod 8) h
  change 2*(((4*q+2).choose 3 : ℕ) : ZMod 8) = 0
  push_cast at h'
  have e : ∀ x : ZMod 8, 2*x = 6*(x*3) := by decide
  rw [e,h']
  have : ∀ q : ZMod 8, 6*((2*q+1)*(4*q+1)*(4*q)) = 0 := by decide
  exact this _

theorem wtZero (a k x : ℕ) (h : 3 ≤ AllCuts.wt a - AllCuts.wt k) : ((2^(AllCuts.wt a-AllCuts.wt k)*x : ℕ) : ZMod 8) = 0 :=
  zero8 (Nat.dvd_mul_right _ _) h

theorem jForm (q e a k : ℕ) (he : e < 4) (ha : a < 5) (hk : k < 5) : Jm q e a k = j8 q e a k := by
  rcases lt_trichotomy k (a+1) with h|h|h
  · by_cases w : 3 ≤ AllCuts.wt a - AllCuts.wt k
    · rw [Jm,jn,AllCuts.J,ite_eq_left (by omega),wtZero _ _ _ w]
      interval_cases a <;> interval_cases k <;> first | (exfalso; revert w; decide) | rfl
    · have t := third q
      interval_cases a <;> interval_cases k <;> first | (exfalso; exact w (by decide)) |
        (interval_cases e <;>
         simp [Jm,jn,AllCuts.J,AllCuts.raw,AllCuts.prod,AllCuts.powE,AllCuts.betaH,AllCuts.H,AllCuts.E,AllCuts.wt,
           AllCuts.width,CutOps.et,List.range_succ,Nat.choose,j8] <;>
         (try generalize (CutOps.ht q 0 : ZMod 8) = x at *) <;> (generalize (q : ZMod 8) = r at *) <;>
         (try revert x) <;> revert r <;> decide)
  · subst h
    rw [Jm,jn,AllCuts.superdiag]
    interval_cases a <;> simp [j8]
  · rw [jBand _ _ _ _ h]
    interval_cases a <;> interval_cases k <;> first | omega | rfl
theorem sForm (q e a k : ℕ) (he : e < 2) (ha : a < 5) (hk : k < 5) : Sm q e a k = s8 q e a k := by
  by_cases h3 : 3 ≤ a
  · by_cases h : k ≤ a
    · rw [sHigh _ _ _ _ h3 h]; interval_cases a <;> interval_cases k <;> rfl
    · rw [sBand _ _ _ _ (by omega)]; interval_cases a <;> interval_cases k <;> rfl
  by_cases h : a < k
  · rw [sBand _ _ _ _ h]; interval_cases a <;> interval_cases k <;> first | omega | rfl
  interval_cases a <;> interval_cases k <;> first | omega |
    (interval_cases e <;>
      simp [Sm,sn,AllCuts.S,AllCuts.prod,AllCuts.powE,AllCuts.H,AllCuts.E,AllCuts.wt,
        AllCuts.width,CutOps.et,List.range_succ,s8])
end Wide
