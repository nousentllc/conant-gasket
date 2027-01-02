import WidePower
import WideKillData

/-!
# How the coefficients of full size move

`Tail x s`: beyond index `3+s` the coefficients fall off by a factor 2 for each index.  One level lowers
`s` by one.  With `s = 0` the state is, modulo 2, an array of 4 by 4, and either its parity is odd for ever
or one word of eight digit pairs halves it.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide
noncomputable section

def Tail (x : F) (s : ℕ) := ∀ p : Grid, ‖x p‖ ≤ ‖x‖ * dy (rad p - 3 - s)
theorem down {n m : ℕ} (h : n ≤ m) : dy m ≤ dy n := pow_le_pow_of_le_one (by norm_num) (by norm_num) h

theorem smallJ (q e f : ℕ) (x : F) (s : ℕ) (h : Tail x s) (p : Grid) :
    ‖JJ q e f x p‖ ≤ ‖x‖ * dy (rad p - 3 - (s-1)) := by
  change ‖(pair (jRow q e) (jRow q f)).run x p‖ ≤ _
  apply sumBound _ _ _ (mul_nonneg (norm_nonneg _) (dypos _).le)
  rintro ⟨i,l⟩ _
  change ‖(jRow q e).ent p.1 i * (jRow q f).ent p.2 l * x (i,l)‖ ≤ _
  have u : ‖(jRow q e).ent p.1 i * (jRow q f).ent p.2 l‖ ≤ 1 := by
    rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) (jUnit _ _ _ _)).trans (jUnit _ _ _ _)
  by_cases g3 : rad p ≤ 3
  · rw [show rad p - 3 - (s-1) = 0 by omega,norm_mul]
    simpa [dy] using (mul_le_of_le_one_left (norm_nonneg _) u).trans (coord x _)
  have small (v : ‖(jRow q e).ent p.1 i * (jRow q f).ent p.2 l‖ ≤ dy (rad p - 2)) :
      ‖(jRow q e).ent p.1 i * (jRow q f).ent p.2 l * x (i,l)‖ ≤ ‖x‖ * dy (rad p - 3 - (s-1)) := by
    rw [norm_mul,mul_comm]
    exact mul_le_mul (coord x _) (v.trans (down (by omega))) (norm_nonneg _) (norm_nonneg _)
  have step (big : rad p + 1 ≤ rad (i,l)) :
      ‖(jRow q e).ent p.1 i * (jRow q f).ent p.2 l * x (i,l)‖ ≤ ‖x‖ * dy (rad p - 3 - (s-1)) := by
    rw [norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) u).trans ((h _).trans
      (mul_le_mul_of_nonneg_left (down (by omega)) (norm_nonneg _)))
  rcases le_total p.2 p.1 with g|g
  · have r : rad p = p.1 := max_eq_left g
    rcases lt_trichotomy i (p.1+1) with a|a|a
    · exact small (productSmall (jUnit _ _ _ _) (jUnit _ _ _ _) (Or.inl (CutLine.jDecay q e _ _ _ (by omega) (by omega))))
    · exact step (by rw [r]; exact (by omega : p.1+1 ≤ i).trans (le_max_left _ _))
    · rw [jStop _ _ _ _ a,zero_mul,zero_mul,norm_zero]; exact mul_nonneg (norm_nonneg _) (dypos _).le
  · have r : rad p = p.2 := max_eq_right g
    rcases lt_trichotomy l (p.2+1) with a|a|a
    · exact small (productSmall (jUnit _ _ _ _) (jUnit _ _ _ _) (Or.inr (CutLine.jDecay q f _ _ _ (by omega) (by omega))))
    · exact step (by rw [r]; exact (by omega : p.2+1 ≤ l).trans (le_max_right _ _))
    · rw [jStop _ _ _ _ a,mul_zero,zero_mul,norm_zero]; exact mul_nonneg (norm_nonneg _) (dypos _).le

theorem smallS (q e f : ℕ) (x : F) (p : Grid) : ‖SS q e f x p‖ ≤ ‖x‖ * dy (rad p - 3) := by
  by_cases g : rad p ≤ 3
  · rw [show rad p - 3 = 0 by omega]
    rw [show dy 0 = 1 from pow_zero _,mul_one]
    exact (coord _ p).trans ((pair (sRow q e) (sRow q f)).contraction x)
  · rw [mul_comm]; exact CutLine.ssSmall q e f x p _ (by omega)

theorem smallC (q e f : ℕ) (x : F) (p : Grid) : ‖C q (JS q e f x) p‖ ≤ ‖x‖ * dy (rad p - 3) := by
  let y := JS q e f x
  have yn : ‖y‖ ≤ ‖x‖ := (pair (jRow q e) (sRow q f)).contraction x
  by_cases g : rad p ≤ 3
  · rw [show rad p - 3 = 0 by omega]
    rw [show dy 0 = 1 from pow_zero _,mul_one]
    exact (coord _ p).trans (((convolution (Cut.tau q) (Cut.unit q)).contraction y).trans yn)
  change ‖(convolution (Cut.tau q) (Cut.unit q)).run y p‖ ≤ _
  apply sumBound _ _ _ (mul_nonneg (norm_nonneg _) (dypos _).le)
  rintro ⟨i,j⟩ _
  change ‖convEntry (Cut.tau q) p (i,j) * y (i,j)‖ ≤ _
  have w (h : ‖convEntry (Cut.tau q) p (i,j)‖ ≤ dy (rad p - 3)) :
      ‖convEntry (Cut.tau q) p (i,j) * y (i,j)‖ ≤ ‖x‖ * dy (rad p - 3) := by
    rw [norm_mul,mul_comm]
    exact mul_le_mul ((coord y _).trans yn) h (norm_nonneg _) (norm_nonneg _)
  by_cases le : (i,j) ≤ p
  swap
  · exact w (by rw [convEntry,ite_eq_right le,norm_zero]; exact (dypos _).le)
  have le1 : i ≤ p.1 := le.1
  have le2 : j ≤ p.2 := le.2
  have tb : ‖Cut.tau q (p.1-i,p.2-j)‖ ≤ dy (max (p.1-i) (p.2-j) - 3) := Cut.boundT q _ _
  have crossed (h : rad p - 3 ≤ cross p (i,j)) : ‖convEntry (Cut.tau q) p (i,j)‖ ≤ dy (rad p - 3) := by
    rw [convEntry,ite_eq_left le,norm_mul,norm_pow,normTwo]
    exact (mul_le_of_le_one_left (by positivity) ((coord _ _).trans (Cut.unit q))).trans (down h)
  have taud (h : rad p ≤ max (p.1-i) (p.2-j)) : ‖convEntry (Cut.tau q) p (i,j)‖ ≤ dy (rad p - 3) := by
    refine (convLe _ _ _).trans (tb.trans (down (by omega)))
  by_cases a : i = p.1
  · apply w
    have : p - (i,j) = (0,p.2-j) := Prod.ext (by change p.1-i = 0; omega) rfl
    rw [convEntry,ite_eq_left le,this,Cut.divX,zero_mul,norm_zero]; exact (dypos _).le
  rcases le_total p.2 p.1 with g|g
  · have r : rad p = p.1 := max_eq_left g
    by_cases i0 : i = 0
    · exact w (taud (by rw [r,i0]; exact le_max_left _ _))
    · refine w (crossed ?_)
      have : p.1 - 1 ≤ i*(p.1-i) := by
        obtain ⟨d,hd⟩ : ∃ d, p.1 = i+d := ⟨p.1-i,by omega⟩
        rw [hd,Nat.add_sub_cancel_left]; nlinarith [show 1 ≤ i by omega,show 1 ≤ d by omega,Nat.sub_le (i+d) 1,Nat.mul_le_mul (show 1 ≤ i by omega) (show 1 ≤ d by omega),mul_nonneg (Nat.zero_le (i-1)) (Nat.zero_le (d-1)),(show (i-1)*(d-1) + (i+d-1) = i*d by
          obtain ⟨i,rfl⟩ : ∃ t, i = t+1 := ⟨i-1,by omega⟩
          obtain ⟨d,rfl⟩ : ∃ t, d = t+1 := ⟨d-1,by omega⟩
          simp only [Nat.add_sub_cancel]; rw [show i+1+(d+1)-1 = i+d+1 by omega]; ring)]
      have : i*(p.1-i) ≤ cross p (i,j) := Nat.le_add_right _ _
      omega
  · have r : rad p = p.2 := max_eq_right g
    by_cases j0 : j = 0
    · exact w (taud (by rw [r,j0]; exact le_max_right _ _))
    by_cases jt : j = p.2
    · have : ‖y (i,j)‖ ≤ dy (rad p - 2) * ‖x‖ := CutLine.jsSmall q e f x (i,j) _ (by change _ ≤ j; omega)
      rw [norm_mul]
      refine (mul_le_of_le_one_left (norm_nonneg _) ((convolution (Cut.tau q) (Cut.unit q)).unit _ _)).trans (this.trans ?_)
      rw [mul_comm]; exact mul_le_mul_of_nonneg_left (down (by omega)) (norm_nonneg _)
    · refine w (crossed ?_)
      have : p.2 - 1 ≤ j*(p.2-j) := by
        have e : (j-1)*(p.2-j-1) + (p.2-1) = j*(p.2-j) := by
          obtain ⟨d,hd⟩ : ∃ d, p.2 = j+(d+1) := ⟨p.2-j-1,by omega⟩
          obtain ⟨k,rfl⟩ : ∃ t, j = t+1 := ⟨j-1,by omega⟩
          rw [hd,show k+1+(d+1)-(k+1) = d+1 by omega,show k+1+(d+1)-1 = k+d+1 by omega]
          simp only [Nat.add_sub_cancel]; ring
        omega
      have : j*(p.2-j) ≤ cross p (i,j) := Nat.le_add_left _ _
      omega

theorem moveTail (q e f : ℕ) (x : F) (s : ℕ) (h : Tail x s) (p : Grid) :
    ‖T q e f x p‖ ≤ ‖x‖ * dy (rad p - 3 - (s-1)) := by
  rw [split]
  have m : ‖x‖ * dy (rad p - 3) ≤ ‖x‖ * dy (rad p - 3 - (s-1)) :=
    mul_le_mul_of_nonneg_left (down (by omega)) (norm_nonneg _)
  exact addB (addB (smallJ q e f x s h p) ((smallS q e f x p).trans m)) ((smallC q e f x p).trans m)

/-! ### Modulo 2 -/
def j2 (e a k : ℕ) : ZMod 8 :=
  if k = a+1 then 1 else if a = 0 ∧ k = 0 then (e%2 : ℕ) else if a = 1 ∧ k = 1 then ((e+1)%2 : ℕ) else if a = 2 ∧ k = 2 then 1 else 0
def s2 (e a k : ℕ) : ZMod 8 := if a = 0 ∧ k = 0 then 1 else if a = 1 ∧ k = 0 then (e%2 : ℕ) else 0
def t2 (a c i j : ℕ) : ZMod 8 :=
  if i ≤ a ∧ j ≤ c ∧ i*(a-i)+j*(c-j) = 0 ∧ c-j = 0 ∧ 1 ≤ a-i ∧ a-i ≤ 3 then 1 else 0
theorem low2 : ∀ q : Fin 8, ∀ e a : Fin 2, ∀ k : Fin 5, 4*j8 (q.val:ℕ) e a k = 4*j2 e a k ∧ 4*s8 (q.val:ℕ) e a k = 4*s2 e a k := by
  decide +kernel
theorem j2Eq (q e a k : ℕ) (he : e < 2) : 4*Jm q e a k = 4*j2 e a k := by
  by_cases ha : 2 ≤ a
  · rw [jPar q e a k ha,j2]
    by_cases h1 : k = a+1
    · rw [ite_eq_left (Or.inl h1),ite_eq_left h1]; decide
    by_cases h2 : a = 2 ∧ k = 2
    · rw [ite_eq_left (Or.inr h2),ite_eq_right h1,ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_left h2]; decide
    · rw [ite_eq_right (by omega),ite_eq_right h1,ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right h2]; decide
  · by_cases hk : k < 5
    · rw [jForm q e a k (by omega) (by omega) hk,← castMod q]
      exact (low2 ⟨q%8,Nat.mod_lt _ (by decide)⟩ ⟨e,he⟩ ⟨a,by omega⟩ ⟨k,hk⟩).1
    · rw [jBand _ _ _ _ (by omega),j2,ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega)]
theorem s2Eq (q e a k : ℕ) (he : e < 2) : 4*Sm q e a k = 4*s2 e a k := by
  by_cases ha : 2 ≤ a
  · rw [sPar q e a k ha,s2,ite_eq_right (by omega),ite_eq_right (by omega),mul_zero]
  · by_cases hk : k < 5
    · rw [sForm q e a k he (by omega) hk,← castMod q]
      exact (low2 ⟨q%8,Nat.mod_lt _ (by decide)⟩ ⟨e,he⟩ ⟨a,by omega⟩ ⟨k,hk⟩).2
    · rw [sBand _ _ _ _ (by omega),s2,ite_eq_right (by omega),ite_eq_right (by omega)]
theorem tauOdd : ∀ c : Fin 4, ∀ i j : Fin 6, tauN c i j % 2 = if j.val = 0 ∧ 1 ≤ i.val ∧ i.val ≤ 3 then 1 else 0 := by decide +kernel
theorem t2Eq (q a c i j : ℕ) : 4*cw q a c i j = 4*t2 a c i j := by
  unfold cw t2
  by_cases h : i ≤ a ∧ j ≤ c
  swap
  · rw [ite_eq_right h,ite_eq_right (by tauto)]
  rw [ite_eq_left h]
  by_cases z : i*(a-i)+j*(c-j) = 0
  swap
  · rw [mul_left_comm,fourPow (by omega),mul_zero,ite_eq_right (by tauto),mul_zero]
  rw [z,pow_zero,mul_one,four]
  have par : tauT q (a-i) (c-j) % 2 = if c-j = 0 ∧ 1 ≤ a-i ∧ a-i ≤ 3 then 1 else 0 := by
    unfold tauT; split
    · rename_i g; exact tauOdd ⟨q%4,Nat.mod_lt _ (by decide)⟩ ⟨a-i,g.1⟩ ⟨c-j,g.2⟩
    · rw [ite_eq_right (by omega)]
  rw [par]
  by_cases g : c-j = 0 ∧ 1 ≤ a-i ∧ a-i ≤ 3
  · rw [ite_eq_left g,ite_eq_left rfl,ite_eq_left ⟨h.1,h.2,rfl,g⟩,mul_one]
  · rw [ite_eq_right g,ite_eq_right (by decide),ite_eq_right (fun h => g h.2.2.2),mul_zero]

def n2 (e f : ℕ) (V : Arr) : Arr := fun a c =>
  (∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, (j2 e a i*j2 f c j + s2 e a i*s2 f c j)*V i j) +
  ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, t2 a c i j * ∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, j2 e i u*s2 f j v*V u v

/-- `4X` lives on the first 4 by 4 places. -/
def Core (X : Arr) := ∀ i j, 4 ≤ i ∨ 4 ≤ j → 4*X i j = 0

theorem cutTo4 (M : ℕ) (hM : 5 ≤ M) (f : ℕ → ℕ → ZMod 8) (h : ∀ i j, 4 ≤ i ∨ 4 ≤ j → f i j = 0) :
    ∑ i ∈ Finset.range M, ∑ j ∈ Finset.range M, f i j = ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, f i j := by
  have sub : Finset.range 4 ⊆ Finset.range M := Finset.range_mono (by omega)
  rw [← Finset.sum_subset sub fun i _ hi => Finset.sum_eq_zero fun j _ => h i j (Or.inl (by simpa using hi))]
  exact Finset.sum_congr rfl fun i _ => (Finset.sum_subset sub fun j _ hj => h i j (Or.inr (by simpa using hj))).symm

theorem nextCore (q e f M : ℕ) (hM : 5 ≤ M) (he : e < 2) (hf : f < 2) (X : Arr) (h : Core X) :
    (∀ a c, 4*next q e f M X a c = n2 e f (fun i j => 4*X i j) a c) ∧ Core (next q e f M X) := by
  have pull (A B : Arr) (a c : ℕ) : 4*mm M A B X a c = ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, A a i*B c j*(4*X i j) := by
    unfold mm
    rw [Finset.mul_sum,Finset.sum_congr rfl fun i _ => Finset.mul_sum _ _ _]
    rw [Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => show 4*(A a i*B c j*X i j) = A a i*B c j*(4*X i j) by ring]
    exact cutTo4 M hM _ fun i j g => by rw [h i j g,mul_zero]
  have sw : ∀ x x' y y' z : ZMod 8, 4*x = 4*x' → 4*y = 4*y' → x*y*(4*z) = x'*y'*(4*z) := by
    intro x x' y y' z h1 h2
    calc x*y*(4*z) = (4*x)*y*z := by ring
      _ = x'*(4*y)*z := by rw [h1]; ring
      _ = _ := by rw [h2]; ring
  have a1 : ∀ a c, 4*next q e f M X a c = n2 e f (fun i j => 4*X i j) a c := by
    intro a c
    unfold next tt n2
    rw [mul_add,mul_add,pull,pull,← Finset.sum_add_distrib]
    congr 1
    · refine Finset.sum_congr rfl fun i _ => ?_
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [sw _ _ _ _ _ (j2Eq q e a i he) (j2Eq q f c j hf),sw _ _ _ _ _ (s2Eq q e a i he) (s2Eq q f c j hf)]; ring
    · have inner (i j : ℕ) : 4*mm M (Jm q e) (Sm q f) X i j = ∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, j2 e i u*s2 f j v*(4*X u v) := by
        rw [pull]
        exact Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => sw _ _ _ _ _ (j2Eq q e i u he) (s2Eq q f j v hf)
      have out (i j : ℕ) (g : 4 ≤ i ∨ 4 ≤ j) : 4*mm M (Jm q e) (Sm q f) X i j = 0 := by
        rw [inner]
        refine Finset.sum_eq_zero fun u hu => Finset.sum_eq_zero fun v hv => ?_
        have := Finset.mem_range.mp hu; have := Finset.mem_range.mp hv
        rcases g with g|g
        · rw [j2,ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega)]; ring
        · rw [s2,ite_eq_right (by omega),ite_eq_right (by omega)]; ring
      unfold cv
      rw [Finset.mul_sum,Finset.sum_congr rfl fun i _ => Finset.mul_sum _ _ _]
      rw [Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
        show 4*(cw q a c i j*mm M (Jm q e) (Sm q f) X i j) = cw q a c i j*(4*mm M (Jm q e) (Sm q f) X i j) by ring]
      rw [cutTo4 M hM _ fun i j g => by rw [out i j g,mul_zero]]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      rw [← inner,show cw q a c i j*(4*mm M (Jm q e) (Sm q f) X i j) = (4*cw q a c i j)*mm M (Jm q e) (Sm q f) X i j by ring,t2Eq]; ring
  refine ⟨a1,fun a c g => ?_⟩
  rw [a1]
  unfold n2
  have z1 : ∀ i < 4, ∀ j < 4, j2 e a i*j2 f c j + s2 e a i*s2 f c j = 0 := by
    intro i hi j hj
    rcases g with g|g
    · rw [show j2 e a i = 0 by unfold j2; rw [ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega)],
        show s2 e a i = 0 by unfold s2; rw [ite_eq_right (by omega),ite_eq_right (by omega)]]; ring
    · rw [show j2 f c j = 0 by unfold j2; rw [ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega)],
        show s2 f c j = 0 by unfold s2; rw [ite_eq_right (by omega),ite_eq_right (by omega)]]; ring
  have z2 : ∀ i < 4, ∀ j < 4, t2 a c i j = 0 := by
    intro i hi j hj
    unfold t2
    refine ite_eq_right ?_
    rintro ⟨x1,x2,x3,x4,x5,x6⟩
    rcases g with g|g
    · have : i ≠ 0 := by omega
      have : 0 < i*(a-i) := Nat.mul_pos (by omega) (by omega)
      omega
    · omega
  rw [Finset.sum_eq_zero fun i hi => Finset.sum_eq_zero fun j hj => by
      rw [z1 i (Finset.mem_range.mp hi) j (Finset.mem_range.mp hj),zero_mul],
    Finset.sum_eq_zero fun i hi => Finset.sum_eq_zero fun j hj => by
      rw [z2 i (Finset.mem_range.mp hi) j (Finset.mem_range.mp hj),zero_mul],add_zero]

/-! ### The killing word -/
def killer : Word := [(0,0),(0,0),(1,0),(0,1),(0,1),(1,1),(0,0),(1,0)]
def kt (i j n : ℕ) : Arr := fun a c => ((((killT.getD (4*i+j) []).getD n []).getD (4*a+c) 0 : ℕ) : ZMod 8)
theorem killStep : ∀ i j : Fin 4, ∀ n : Fin 8, ∀ a c : Fin 4,
    4*n2 (killer.getD n (0,0)).1 (killer.getD n (0,0)).2 (kt i j n) a c = 4*kt i j (n+1) a c := by decide +kernel
theorem killStart : ∀ i j a c : Fin 4, kt i j 0 a c = if a = i ∧ c = j then 1 else 0 := by decide +kernel
theorem killEnd : ∀ i j a c : Fin 4, 4*kt i j 8 a c = if 2 ≤ i.val ∧ 2 ≤ j.val then 4*kt 2 2 8 a c else 0 := by decide +kernel

def run (q M : ℕ) (X : Arr) : Word → Arr
  | [] => X
  | d::w => run q M (next q d.1 d.2 M X) w
theorem runRel {q M : ℕ} (hM : 5 ≤ M) (w : Word) {x : F} {X : Arr} (h : Rel M x X) : Rel M (walk q x w) (run q M X w) := by
  induction w generalizing x X with
  | nil => exact h
  | cons d w ih => exact ih (nextRel hM d.1 d.2 h)
theorem runAppend (q M : ℕ) (X : Arr) (u v : Word) : run q M X (u++v) = run q M (run q M X u) v := by
  induction u generalizing X with
  | nil => rfl
  | cons d w ih => exact ih _

theorem n2Lin (e f : ℕ) (X : Arr) (B : ℕ → ℕ → Arr) (V : Arr)
    (h : ∀ a < 4, ∀ c < 4, V a c = ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, X i j*B i j a c) (a c : ℕ) :
    n2 e f V a c = ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, X i j*n2 e f (B i j) a c := by
  have lin (A : ℕ → ℕ → ZMod 8) : ∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, A u v*V u v =
      ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, X i j*∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, A u v*B i j u v := by
    have e1 : ∀ u ∈ Finset.range 4, ∀ v ∈ Finset.range 4, A u v*V u v =
        ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, X i j*(A u v*B i j u v) := by
      intro u hu v hv
      rw [h u (Finset.mem_range.mp hu) v (Finset.mem_range.mp hv),Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    rw [Finset.sum_congr rfl fun u hu => Finset.sum_congr rfl fun v hv => e1 u hu v hv,swap4]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun u _ => ?_
    rw [Finset.mul_sum]
  unfold n2
  rw [lin fun i j => j2 e a i*j2 f c j + s2 e a i*s2 f c j]
  have second : ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, t2 a c i j * ∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, j2 e i u*s2 f j v*V u v =
      ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, X i j*∑ p ∈ Finset.range 4, ∑ r ∈ Finset.range 4, t2 a c p r *
        ∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, j2 e p u*s2 f r v*B i j u v := by
    have e1 : ∀ p ∈ Finset.range 4, ∀ r ∈ Finset.range 4, t2 a c p r * ∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, j2 e p u*s2 f r v*V u v =
        ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, X i j*(t2 a c p r*∑ u ∈ Finset.range 4, ∑ v ∈ Finset.range 4, j2 e p u*s2 f r v*B i j u v) := by
      intro p _ r _
      rw [lin fun u v => j2 e p u*s2 f r v,Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    rw [Finset.sum_congr rfl fun u hu => Finset.sum_congr rfl fun v hv => e1 u hu v hv,swap4]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun u _ => ?_
    rw [Finset.mul_sum]
  rw [second,← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by rw [mul_add]

theorem n2Four (e f : ℕ) (V : Arr) (a c : ℕ) : n2 e f (fun i j => 4*V i j) a c = 4*n2 e f V a c := by
  have := n2Lin e f (fun i j => if i = 0 ∧ j = 0 then 4 else 0) (fun _ _ => V) (fun i j => 4*V i j) (fun a _ c _ => by
    rw [Finset.sum_eq_single_of_mem 0 (by simp) fun i _ hi => Finset.sum_eq_zero fun j _ => by simp [hi],
      Finset.sum_eq_single_of_mem 0 (by simp) fun j _ hj => by simp [hj]]; simp) a c
  rw [this,Finset.sum_eq_single_of_mem 0 (by simp) fun i _ hi => Finset.sum_eq_zero fun j _ => by simp [hi],
    Finset.sum_eq_single_of_mem 0 (by simp) fun j _ hj => by simp [hj]]; simp

theorem kill {q M : ℕ} (hM : 5 ≤ M) {x : F} {X : Arr} (h : Rel M x X) (co : Core X) (ev : 4*Φ M X = 0) :
    ‖walk q x killer‖ ≤ 1/2 := by
  have stage : ∀ n ≤ 8, Core (run q M X (killer.take n)) ∧ ∀ a < 4, ∀ c < 4, 4*run q M X (killer.take n) a c =
      ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, X i j*(4*kt i j n a c) := by
    intro n hn
    induction n with
    | zero =>
      refine ⟨co,fun a ha c hc => ?_⟩
      change 4*X a c = _
      rw [Finset.sum_eq_single_of_mem a (Finset.mem_range.mpr ha) fun i hi ne => Finset.sum_eq_zero fun j hj => by
          have := killStart ⟨i,Finset.mem_range.mp hi⟩ ⟨j,Finset.mem_range.mp hj⟩ ⟨a,ha⟩ ⟨c,hc⟩
          simp only [Fin.mk.injEq] at this
          rw [this,ite_eq_right (fun g => ne g.1.symm)]; ring,
        Finset.sum_eq_single_of_mem c (Finset.mem_range.mpr hc) fun j hj ne => by
          have := killStart ⟨a,ha⟩ ⟨j,Finset.mem_range.mp hj⟩ ⟨a,ha⟩ ⟨c,hc⟩
          simp only [Fin.mk.injEq] at this
          rw [this,ite_eq_right (fun g => ne g.2.symm)]; ring]
      have := killStart ⟨a,ha⟩ ⟨c,hc⟩ ⟨a,ha⟩ ⟨c,hc⟩
      simp only [and_self,ite_true] at this
      rw [this]; ring
    | succ n ih =>
      obtain ⟨c1,v1⟩ := ih (by omega)
      have len : killer.length = 8 := rfl
      have e : killer.take (n+1) = killer.take n ++ [killer.getD n (0,0)] := by
        rw [List.take_add_one,List.getElem?_eq_getElem (by omega),List.getD_eq_getElem _ _ (by omega)]; rfl
      have b : (killer.getD n (0,0)).1 < 2 ∧ (killer.getD n (0,0)).2 < 2 := by
        have : ∀ d ∈ killer, d.1 < 2 ∧ d.2 < 2 := by decide
        exact this _ (by rw [List.getD_eq_getElem _ _ (by omega)]; exact List.getElem_mem _)
      rw [e,runAppend]
      have nc := nextCore q _ _ M hM b.1 b.2 _ c1
      refine ⟨nc.2,fun a ha c hc => ?_⟩
      change 4*next q _ _ M _ a c = _
      rw [nc.1,n2Lin _ _ X (fun i j a c => 4*kt i j n a c) _ v1]
      refine Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj => ?_
      have := killStep ⟨i,Finset.mem_range.mp hi⟩ ⟨j,Finset.mem_range.mp hj⟩ ⟨n,by omega⟩ ⟨a,ha⟩ ⟨c,hc⟩
      simp only at this
      rw [n2Four,this]
  obtain ⟨c8,v8⟩ := stage 8 le_rfl
  rw [show killer.take 8 = killer from rfl] at c8 v8
  have r := runRel (q:=q) hM killer h
  refine (bound _ _ (by norm_num)).mpr fun p => (r.rel p.1 p.2).four.mp ?_
  by_cases g : p.1 < 4 ∧ p.2 < 4
  swap
  · exact c8 _ _ (by omega)
  rw [v8 _ g.1 _ g.2]
  have par : ∑ i ∈ Finset.range 4, ∑ j ∈ Finset.range 4, (if 2 ≤ i ∧ 2 ≤ j then 4*X i j else 0) = 0 := by
    refine Eq.trans ?_ ev
    rw [Φ,Finset.mul_sum,Finset.sum_congr rfl fun i _ => Finset.mul_sum _ _ _]
    have sub : Finset.Ico 2 M ⊆ Finset.range M := fun x hx => Finset.mem_range.mpr (Finset.mem_Ico.mp hx).2
    rw [← cutTo4 M hM (fun i j => if 2 ≤ i ∧ 2 ≤ j then 4*X i j else 0) fun i j g => by split; exact co i j g; rfl]
    rw [← Finset.sum_subset sub fun i hi no => Finset.sum_eq_zero fun j _ => ite_eq_right fun g =>
      no (Finset.mem_Ico.mpr ⟨g.1,Finset.mem_range.mp hi⟩)]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [← Finset.sum_subset sub fun j hj no => ite_eq_right fun g => no (Finset.mem_Ico.mpr ⟨g.2,Finset.mem_range.mp hj⟩)]
    exact Finset.sum_congr rfl fun j hj => ite_eq_left ⟨(Finset.mem_Ico.mp hi).1,(Finset.mem_Ico.mp hj).1⟩
  rw [Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj => show X i j*(4*kt i j 8 p.1 p.2) =
      kt 2 2 8 p.1 p.2*(if 2 ≤ i ∧ 2 ≤ j then 4*X i j else 0) by
    have := killEnd ⟨i,Finset.mem_range.mp hi⟩ ⟨j,Finset.mem_range.mp hj⟩ ⟨p.1,g.1⟩ ⟨p.2,g.2⟩
    simp only at this
    rw [this]; split <;> ring]
  rw [← Finset.sum_congr rfl fun i _ => Finset.mul_sum _ _ _,← Finset.mul_sum,par,mul_zero]

/-! ### Odd parity -/
def OddPar (x : F) := ∃ M X, 5 ≤ M ∧ Rel M x X ∧ 4*Φ M X ≠ 0
theorem OddPar.step {x : F} (h : OddPar x) (q e f : ℕ) : OddPar (T q e f x) := by
  obtain ⟨M,X,hM,r,p⟩ := h
  refine ⟨M,_,hM,nextRel hM e f r,?_⟩
  have c := (conserve q e f M (fun i j => 4*X i j) (fun i j => by
    have : ∀ x : ZMod 8, 2*(4*x) = 0 := by decide
    exact this _)).2
  have lin : next q e f M (fun i j => 4*X i j) = fun a c => 4*next q e f M X a c := by
    have l (A B : Arr) : mm M A B (fun i j => 4*X i j) = fun a c => 4*mm M A B X a c := by
      funext a c; unfold mm
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    have l' (Y : Arr) (a c : ℕ) : cv q M (fun i j => 4*Y i j) a c = 4*cv q M Y a c := by
      unfold cv
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    funext a c; unfold next tt
    rw [l,l,l,l']; ring
  have φl (Y : Arr) : Φ M (fun i j => 4*Y i j) = 4*Φ M Y := by
    unfold Φ; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => (Finset.mul_sum _ _ _).symm
  rw [lin,φl,φl] at c
  rw [c]; exact p
theorem OddPar.walk {x : F} (h : OddPar x) (q : ℕ) (w : Word) : OddPar (walk q x w) := by
  induction w generalizing x with
  | nil => exact h
  | cons d w ih => exact ih (h.step q d.1 d.2)
theorem OddPar.full {x : F} (h : OddPar x) : 1/2 < ‖x‖ := by
  obtain ⟨M,X,_,r,p⟩ := h
  by_contra! no
  refine p ?_
  unfold Φ; rw [Finset.mul_sum]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_eq_zero fun j _ => (r.rel i j).four.mpr ((coord x _).trans no)
end
end Wide
