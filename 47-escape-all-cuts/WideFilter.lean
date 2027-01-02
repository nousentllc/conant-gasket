import WideCorner

/-!
# The filter

`D` is the double difference of the digits 0 and 1 in both directions, `X` and `Y` use the digit 2 as
well.  `X (Y x)` keeps of `x` only its constant term, moved to the coefficient `(1,1)`; `D` then halves
everything else.  The digit 2 exists because `b ≥ 6`.  With it no power of two that depends on `b` is lost.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide
noncomputable section

def diff {a b : Ink.Mat} (A : Rows a) (B : Rows b) : Rows (fun n i => a n i - b n i) where
  ent n i := A.ent n i - B.ent n i
  unit n i := subB (A.unit n i) (B.unit n i)
  scale n i := by rw [sub_mul,A.scale,B.scale,sub_mul]
  cap i := max (A.cap i) (B.cap i)
  stop n i h := by rw [A.stop n i (by omega),B.stop n i (by omega),sub_zero]

def dJ (q e : ℕ) := diff (jRow q e) (jRow q 0)
def dS (q e : ℕ) := diff (sRow q e) (sRow q 0)

theorem expansion {a a' b b' : Ink.Mat} (A : Rows a) (A' : Rows a') (B : Rows b) (B' : Rows b') (x : F) :
    (pair (diff A A') (diff B B')).op x =
      (pair A B).op x - (pair A B').op x - (pair A' B).op x + (pair A' B').op x := by
  apply ZeroAtInftyContinuousMap.ext
  intro k
  change (pair (diff A A') (diff B B')).run x k =
      (pair A B).run x k - (pair A B').run x k - (pair A' B).run x k + (pair A' B').run x k
  simp only [Kernel.run,pair,diff,← Finset.sum_sub_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

/-- The double difference `T(e,f) - T(e,0) - T(0,f) + T(0,0)`. -/
def dd (q e f : ℕ) : F →L[K] F := T q e f - T q e 0 - T q 0 f + T q 0 0

theorem ddFormula (q e f : ℕ) (x : F) : dd q e f x =
    (pair (dJ q e) (dJ q f)).op x + (pair (dS q e) (dS q f)).op x + C q ((pair (dJ q e) (dS q f)).op x) := by
  unfold dJ dS
  rw [expansion,expansion,expansion,map_add,map_sub,map_sub]
  change T q e f x - T q e 0 x - T q 0 f x + T q 0 0 x = _
  simp only [split,JJ,SS,JS]
  abel

theorem dj00 (q e : ℕ) : (dJ q e).ent 0 0 = e := by
  change (jRow q e).ent 0 0 - (jRow q 0).ent 0 0 = _
  rw [jFirst,jFirst]; simp
theorem djTop (q e a : ℕ) : (dJ q e).ent a (a+1) = 0 := by
  change (jRow q e).ent a (a+1) - (jRow q 0).ent a (a+1) = _
  rw [jEnt,jEnt,jn,jn,AllCuts.superdiag,AllCuts.superdiag,sub_self]
theorem dj10 (q e : ℕ) : (dJ q e).ent 1 0 = (e.choose 2 : ℕ) := by
  change (jRow q e).ent 1 0 - (jRow q 0).ent 1 0 = _
  rw [jEnt,jEnt]
  have h (e : ℕ) : jn q e 1 0 = e.choose 2 := by
    simp [jn,AllCuts.J,AllCuts.raw,AllCuts.E,AllCuts.wt,CutOps.et]
  rw [h,h]; simp
theorem dj11 (q e : ℕ) : (dJ q e).ent 1 1 = (4*q+1)*e := by
  change (jRow q e).ent 1 1 - (jRow q 0).ent 1 1 = _
  rw [jEnt,jEnt]
  have h (e : ℕ) : jn q e 1 1 = (4*q+1)*e + (2*q+1)*(4*q+1) := by
    simp [jn,AllCuts.J,AllCuts.raw,AllCuts.prod,AllCuts.powE,AllCuts.betaH,AllCuts.H,AllCuts.E,List.range_succ]
  rw [h,h]; push_cast; ring
theorem ds0 (q e k : ℕ) : (dS q e).ent 0 k = 0 := by
  change (sRow q e).ent 0 k - (sRow q 0).ent 0 k = _
  cases k with
  | zero => rw [sFirst,sFirst,sub_self]
  | succ k => rw [sStop _ _ _ _ (by omega),sStop _ _ _ _ (by omega),sub_self]
theorem ds10 (q e : ℕ) : (dS q e).ent 1 0 = e := by
  change (sRow q e).ent 1 0 - (sRow q 0).ent 1 0 = _
  rw [sEnt,sEnt]
  have h (e : ℕ) : sn q e 1 0 = e := by simp [sn,AllCuts.S,AllCuts.powE,AllCuts.E,AllCuts.wt]
  rw [h,h]; simp
theorem dsDiag (q e a : ℕ) : (dS q e).ent a a = 0 := by
  change (sRow q e).ent a a - (sRow q 0).ent a a = _
  rw [sEnt,sEnt]
  have h (e : ℕ) : sn q e a a = AllCuts.width q ^ a := by
    rw [sn,AllCuts.S,ite_eq_left le_rfl,Nat.sub_self,Nat.sub_self,AllCuts.zeroCoeff]; simp
  rw [h,h,sub_self]
theorem dsStop (q e a k : ℕ) (h : a < k) : (dS q e).ent a k = 0 := by
  change (sRow q e).ent a k - (sRow q 0).ent a k = _
  rw [sStop _ _ _ _ h,sStop _ _ _ _ h,sub_self]
theorem djStop (q e a k : ℕ) (h : a+1 < k) : (dJ q e).ent a k = 0 := by
  change (jRow q e).ent a k - (jRow q 0).ent a k = _
  rw [jStop _ _ _ _ h,jStop _ _ _ _ h,sub_self]

theorem run_op (A : Kernel Grid) (x : F) (k : Grid) : A.op x k = A.run x k := rfl
theorem tau11 (q : ℕ) : Cut.tau q (1,1) = 0 := by
  change Cut.coeff q (1,1)*2^wt (1,1) = (0:K)
  rw [Cut.linearX q 0,zero_mul]
/-- `b-1`. -/
def β (q : ℕ) : K := 4*q+1

theorem dd00 (q e f : ℕ) (x : F) : dd q e f x (0,0) = e*f*x (0,0) := by
  rw [ddFormula]
  change (pair (dJ q e) (dJ q f)).run x (0,0) + (pair (dS q e) (dS q f)).run x (0,0) + C q _ (0,0) = _
  rw [colZero]
  have h1 := djTop q e 0; have h2 := djTop q f 0
  simp only [zero_add] at h1 h2
  simp [Kernel.run,pair,Finset.sum_product,Finset.sum_range_succ,dj00,h1,h2,ds0]
theorem dd01 (q e f : ℕ) (x : F) : dd q e f x (0,1) = e*((f.choose 2 : ℕ)*x (0,0) + f*β q*x (0,1)) := by
  rw [ddFormula]
  change (pair (dJ q e) (dJ q f)).run x (0,1) + (pair (dS q e) (dS q f)).run x (0,1) + C q _ (0,1) = _
  rw [colZero]
  have h1 := djTop q e 0; have h2 := djTop q f 1
  simp only [zero_add] at h1 h2
  simp only [Kernel.run,pair,Finset.sum_product,Finset.sum_range_succ,Finset.sum_range_zero,dj00,h1,h2,ds0,dj10,dj11]
  simp only [β]; ring
theorem convLow (q : ℕ) (y : F) (k : ℕ) (hk : k ≤ 1) : C q y (1,k) = Cut.tau q (1,0) * y (0,k) := by
  change (convolution (Cut.tau q) (Cut.unit q)).run y (1,k) = _
  interval_cases k <;>
  simp [Kernel.run,convolution,convEntry,cross,Finset.sum_product,Finset.sum_range_succ,Cut.divX,tau11,
    Prod.mk_le_mk,Prod.mk_sub_mk]
theorem dd10 (q e f : ℕ) (x : F) : dd q e f x (1,0) = f*((e.choose 2 : ℕ)*x (0,0) + e*β q*x (1,0)) := by
  rw [ddFormula]
  change (pair (dJ q e) (dJ q f)).run x (1,0) + (pair (dS q e) (dS q f)).run x (1,0) + C q _ (1,0) = _
  rw [convLow _ _ _ (by omega),run_op]
  have h1 := djTop q e 1; have h2 := djTop q f 0
  simp only [zero_add] at h1 h2
  simp only [Kernel.run,pair,Finset.sum_product,Finset.sum_range_succ,Finset.sum_range_zero,dj00,h1,h2,ds0,dj10,dj11]
  simp only [β]; ring
theorem dd11 (q e f : ℕ) (x : F) : dd q e f x (1,1) =
    (e.choose 2 : ℕ)*((f.choose 2 : ℕ)*x (0,0) + f*β q*x (0,1)) +
    e*β q*((f.choose 2 : ℕ)*x (1,0) + f*β q*x (1,1)) + (1+Cut.tau q (1,0))*(e*f*x (0,0)) := by
  rw [ddFormula]
  change (pair (dJ q e) (dJ q f)).run x (1,1) + (pair (dS q e) (dS q f)).run x (1,1) + C q _ (1,1) = _
  rw [convLow _ _ _ le_rfl,run_op]
  have h1 := djTop q e 1; have h2 := djTop q f 1; have h3 := djTop q e 0
  have s1 := dsStop q e 1 2 (by decide); have s2 := dsStop q f 1 2 (by decide)
  simp only [zero_add] at h1 h2 h3
  simp only [Kernel.run,pair,Finset.sum_product,Finset.sum_range_succ,Finset.sum_range_zero,dj00,h1,h2,h3,ds0,dj10,dj11,
    ds10,dsDiag,s1,s2]
  simp only [β]; ring

/-! ### Halving -/
def High (x : F) := ∀ i : Grid, i.1 ≤ 1 → i.2 ≤ 1 → x i = 0

theorem djSmall (q k i : ℕ) (hi : 2 ≤ i) : ‖(dJ q 1).ent k i‖ ≤ 1/2 := by
  rcases lt_trichotomy i (k+1) with a|a|a
  · by_cases h : 3 ≤ k
    · exact subB (by simpa [dy] using CutLine.jDecay q 1 k i 1 h (by omega))
        (by simpa [dy] using CutLine.jDecay q 0 k i 1 h (by omega))
    have hk : k=2 := by omega
    have hi' : i=2 := by omega
    subst k i
    change ‖(jRow q 1).ent 2 2 - (jRow q 0).ent 2 2‖ ≤ _
    rw [jEnt,jEnt]
    have h1 := AllCuts.rowTwo q 1 (CutOps.ht q) (CutOps.et 1) 2
    have h0 := AllCuts.rowTwo q 0 (CutOps.ht q) (CutOps.et 0) 2
    have := Precision.distNat (j:=1) (a:=jn q 1 2 2) (b:=jn q 0 2 2) (by
      change jn q 1 2 2 % 2^1 = jn q 0 2 2 % 2^1
      exact h1.trans h0.symm)
    simpa [dy] using this
  · rw [a,djTop,norm_zero]; norm_num
  · rw [djStop _ _ _ _ a,norm_zero]; norm_num
theorem dsSmall (q k i : ℕ) (hi : 2 ≤ i) : ‖(dS q 1).ent k i‖ ≤ 1/2 := by
  by_cases h : 3 ≤ k
  · exact subB (by simpa [dy] using CutLine.sDecay q 1 k i 1 h)
      (by simpa [dy] using CutLine.sDecay q 0 k i 1 h)
  by_cases H : k < i
  · rw [dsStop _ _ _ _ H,norm_zero]; norm_num
  have hk : k=i := by omega
  rw [hk,dsDiag,norm_zero]; norm_num

theorem contractPart {a b : Ink.Mat} (A : Rows a) (B : Rows b)
    (ha : ∀ k i, 2 ≤ i → ‖A.ent k i‖ ≤ 1/2) (hb : ∀ k i, 2 ≤ i → ‖B.ent k i‖ ≤ 1/2)
    (x : F) (h : High x) : ‖(pair A B).op x‖ ≤ ‖x‖/2 := by
  apply (bound _ _ (by positivity)).mpr
  intro k
  change ‖(pair A B).run x k‖ ≤ _
  apply sumBound _ _ _ (by positivity)
  intro i _
  change ‖A.ent k.1 i.1 * B.ent k.2 i.2 * x i‖ ≤ _
  by_cases hi : i.1 ≤ 1 ∧ i.2 ≤ 1
  · rw [h i hi.1 hi.2,mul_zero,norm_zero]; positivity
  have u : ‖A.ent k.1 i.1 * B.ent k.2 i.2‖ ≤ dy 1 :=
    productSmall (A.unit _ _) (B.unit _ _) (by
      by_cases v : 2 ≤ i.1
      · exact Or.inl (by simpa [dy] using ha k.1 i.1 v)
      · exact Or.inr (by simpa [dy] using hb k.2 i.2 (by omega)))
  rw [norm_mul]
  have H := mul_le_mul u (coord x i) (norm_nonneg _) (dypos 1).le
  simp only [dy,pow_one] at H
  linarith

abbrev D (q : ℕ) := dd q 1 1
theorem contracts (q : ℕ) (x : F) (h : High x) : ‖D q x‖ ≤ ‖x‖/2 := by
  rw [D,ddFormula]
  exact addBound _ _ _ (addBound _ _ _
    (contractPart _ _ (djSmall q) (djSmall q) x h) (contractPart _ _ (dsSmall q) (dsSmall q) x h))
    (((convolution (Cut.tau q) (Cut.unit q)).contraction _).trans (contractPart _ _ (djSmall q) (dsSmall q) x h))
theorem keepHigh (q : ℕ) (x : F) (h : High x) : High (D q x) := by
  have h00 := h (0,0) (by decide) (by decide); have h01 := h (0,1) (by decide) (by decide)
  have h10 := h (1,0) (by decide) (by decide); have h11 := h (1,1) (by decide) (by decide)
  rintro ⟨i,j⟩ hi hj
  change i ≤ 1 at hi; change j ≤ 1 at hj
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;> rcases (show j=0 ∨ j=1 by omega) with rfl|rfl
  · rw [dd00,h00]; ring
  · rw [dd01,h00,h01]; ring
  · rw [dd10,h00,h10]; ring
  · rw [dd11,h00,h01,h10,h11]; ring

/-- `m` filters. -/
def pow (q : ℕ) (x : F) : ℕ → F
  | 0 => x
  | n+1 => D q (pow q x n)
theorem powHigh (q : ℕ) (x : F) (h : High x) (n : ℕ) : High (pow q x n) ∧ ‖pow q x n‖ ≤ ‖x‖ * dy n := by
  induction n with
  | zero => exact ⟨h,by simp [pow,dy]⟩
  | succ n ih =>
    refine ⟨keepHigh q _ ih.1,(contracts q _ ih.1).trans ?_⟩
    have H := ih.2
    unfold dy at *
    rw [pow_succ]; linarith
theorem powSub (q : ℕ) (x y : F) (c : K) (n : ℕ) : pow q (x - c • y) n = pow q x n - c • pow q y n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow,ih,map_sub,map_smul]; rfl

def spike : F := ⟨⟨fun p => if p=(1,1) then 1 else 0, continuous_of_discreteTopology⟩,by
  apply Filter.EventuallyEq.tendsto
  rw [Filter.cocompact_eq_cofinite]
  filter_upwards [show ∀ᶠ k : Grid in Filter.cofinite, k ≠ (1,1) from
    Filter.eventually_cofinite.mpr (by simp)] with k hk
  simp [hk]⟩
theorem spikeAt (p : Grid) : spike p = if p=(1,1) then 1 else 0 := rfl

/-- The combinations with the digit 2. -/
def opX (q : ℕ) : F →L[K] F := dd q 2 1 - (2:K) • dd q 1 1
def opY (q : ℕ) : F →L[K] F := dd q 1 2 - (2:K) • dd q 1 1

theorem isolate (q : ℕ) (x : F) : High (opX q (opY q x) - (β q * x (0,0)) • spike) := by
  let y := opY q x
  have at' (A B : F →L[K] F) (u : F) (p : Grid) : (A - (2:K) • B) u p = A u p - 2 * B u p := rfl
  have y00 : y (0,0) = 0 := by
    change (dd q 1 2 - (2:K) • dd q 1 1) x _ = _
    rw [at',dd00,dd00]; push_cast; ring
  have y01 : y (0,1) = x (0,0) := by
    change (dd q 1 2 - (2:K) • dd q 1 1) x _ = _
    rw [at',dd01,dd01]; norm_num [Nat.choose]; ring
  have y10 : y (1,0) = 0 := by
    change (dd q 1 2 - (2:K) • dd q 1 1) x _ = _
    rw [at',dd10,dd10]; norm_num [Nat.choose]
  rintro ⟨i,j⟩ hi hj
  change i ≤ 1 at hi; change j ≤ 1 at hj
  change opX q y (i,j) - β q * x (0,0) * spike (i,j) = 0
  change (dd q 2 1 - (2:K) • dd q 1 1) y (i,j) - _ = _
  rw [at',spikeAt]
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;> rcases (show j=0 ∨ j=1 by omega) with rfl|rfl
  · rw [dd00,dd00,y00]; simp
  · rw [dd01,dd01,y00]; norm_num [Nat.choose]
  · rw [dd10,dd10,y00,y10]; norm_num [Nat.choose]
  · rw [dd11,dd11,y00,y01,y10]; norm_num [Nat.choose]; ring
end
end Wide
