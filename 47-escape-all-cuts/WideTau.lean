import WideTauData
import CutLine
import CutDependence

/-!
# The seed series modulo 8

Its first 36 coefficients for `q = 4, 1, 2, 3`, as exact fractions checked against the defining recursion;
`Cut.dependence` carries them, modulo 8, to every `q`, and `Cut.boundT` gives the rest.
-/

open Reach Mult
open Six hiding pair digit
namespace Wide

def lsum (n : ℕ) (f : ℕ → ℚ) : ℚ := ((List.range n).map f).sum
def DQ (n : ℕ) (f : ℕ → ℕ → ℚ) : ℚ := lsum (n+1) fun i => f i (n-i)
def powersQ (t : ℕ → ℚ) : ℕ → ℕ → ℚ
  | 0,k => if k = 0 then 1 else 0
  | _i+1,0 => 0
  | i+1,k+1 => DQ k fun a c => t (a+1) * powersQ t i c
def tailQ (q : ℕ) (t : ℕ → ℚ) (n : ℕ) : ℚ :=
  lsum (4*q+1) fun i => ((4*q+2).choose (i+2) : ℚ)*powersQ t (i+1) (n+1)
def rootQ (c n : ℕ) : ℚ := (rootL.getD c []).getD n 0
def epsQ (c n : ℕ) : ℚ := (epsL.getD c []).getD n 0
def coefQ (c i j : ℕ) : ℚ := ((coefL.getD c []).getD i []).getD j 0
def tauN (c i j : ℕ) : ℕ := ((tauL.getD c []).getD i []).getD j 0
def subQ (c k m : ℕ) : ℚ := lsum (k+1) fun i => lsum (m+1) fun j =>
  coefQ c i j * powersQ (rootQ c) i k * powersQ (rootQ c) j m

theorem rootCheck : ∀ c : Fin 4, ∀ n : Fin 4, rootQ c (n.val+2) =
    -(DQ n fun i j => rootQ c (i+1)*tailQ (rep c) (rootQ c) j)/((4*rep c+2 : ℕ) : ℚ) := by decide +kernel
theorem rootFirst : ∀ c : Fin 4, rootQ c 0 = 0 ∧ rootQ c 1 = 1/((4*rep c+2 : ℕ) : ℚ) := by decide +kernel
theorem epsCheck : ∀ c : Fin 4, ∀ n : Fin 4, epsQ c (n.val+2) =
    -(DQ n fun i j => epsQ c (i+1)*tailQ (rep c) (rootQ c) j)/((4*rep c+1 : ℕ) : ℚ) := by decide +kernel
theorem epsFirst : ∀ c : Fin 4, epsQ c 0 = 0 ∧ epsQ c 1 = 1/((4*rep c+1 : ℕ) : ℚ) := by decide +kernel
theorem coefFirst : ∀ c : Fin 4, ∀ x y : Fin 6, x.val = 0 ∨ y.val = 0 →
    coefQ c x y = if x.val = 0 then 0 else epsQ c x := by decide +kernel
theorem coefCheck : ∀ c : Fin 4, ∀ x : Fin 5, ∀ y : Fin 5, coefQ c (x.val+1) (y.val+1) =
    -(DQ y fun j z => (DQ (x.val+1) fun i p => epsQ c (j+1) * epsQ c i * coefQ c p z) +
      (DQ (x.val+1) fun p k => DQ z fun s m => epsQ c (j+1) *
        (if 2 ≤ p ∧ 1 ≤ s then coefQ c p s * subQ c k m else 0))) := by decide +kernel
theorem tauCheck : ∀ c : Fin 4, ∀ x y : Fin 6,
    ((coefQ c x y * 2^(ReachBudget.tri x + ReachBudget.tri y) - tauN c x y)/8).den % 2 = 1 := by decide +kernel

noncomputable section
theorem castSum (n : ℕ) (f : ℕ → ℚ) : ((lsum n f : ℚ) : K) = ∑ i ∈ Finset.range n, (f i : K) := by
  rw [lsum,← Rat.cast_sum]
  rfl
theorem castD (n : ℕ) (f : ℕ → ℕ → ℚ) : ((DQ n f : ℚ) : K) = D n fun i j => (f i j : K) := castSum _ _

theorem castP (t : ℕ → ℚ) (u : ℕ → K) (i k : ℕ) (h : ∀ j ≤ k, u j = t j) :
    Cut.powers u i k = (powersQ t i k : K) := by
  induction i generalizing k with
  | zero => rw [Cut.powers,powersQ]; split <;> simp
  | succ i ih =>
    cases k with
    | zero => rw [Cut.powers,powersQ]; simp
    | succ k =>
      rw [Cut.powers,powersQ,castD]
      apply dc
      intro a c hac
      rw [h (a+1) (by omega),ih c (fun j hj => h j (by omega)),Rat.cast_mul]
theorem castT (q : ℕ) (t : ℕ → ℚ) (u : ℕ → K) (n : ℕ) (h : ∀ j ≤ n+1, u j = t j) :
    Cut.tail q u n = (tailQ q t n : K) := by
  rw [Cut.tail,tailQ,castSum]
  apply Finset.sum_congr rfl
  intro i _
  rw [castP t u _ _ h,Rat.cast_mul,Rat.cast_natCast]; rfl

variable (c : Fin 4)
theorem rootIs (n : ℕ) (h : n < 6) : Cut.root (rep c) n = (rootQ c n : K) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [Cut.rootEq]
    match n with
    | 0 => rw [(rootFirst c).1]; simp [Cut.rtStep]
    | 1 => rw [(rootFirst c).2]; simp [Cut.rtStep,Cut.b]
    | n+2 =>
      rw [rootCheck c ⟨n,by omega⟩,Cut.rtStep,Rat.cast_div,Rat.cast_neg,castD,Rat.cast_natCast]
      congr 2
      apply dc
      intro i j hij
      change i+j = n at hij
      rw [ih (i+1) (by omega) (by omega),castT _ (rootQ c) _ _ (fun k hk => ih k (by omega) (by omega)),Rat.cast_mul]
theorem epsIs (n : ℕ) (h : n < 6) : Cut.eps (rep c) n = (epsQ c n : K) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [Cut.epsEq]
    match n with
    | 0 => rw [(epsFirst c).1]; simp [Cut.epStep]
    | 1 => rw [(epsFirst c).2]; simp [Cut.epStep,Cut.beta]
    | n+2 =>
      rw [epsCheck c ⟨n,by omega⟩,Cut.epStep,Rat.cast_div,Rat.cast_neg,castD,Rat.cast_natCast]
      congr 2
      apply dc
      intro i j hij
      change i+j = n at hij
      rw [ih (i+1) (by omega) (by omega),castT _ (rootQ c) _ _ (fun k hk => rootIs c k (by omega)),Rat.cast_mul]
theorem coefIs (y x : ℕ) (hy : y < 6) (hx : x < 6) : Cut.coeff (rep c) (x,y) = (coefQ c x y : K) := by
  induction y using Nat.strong_induction_on generalizing x with
  | ind y ih =>
    rw [Cut.fixed]
    by_cases h0 : x = 0
    · rw [coefFirst c ⟨x,hx⟩ ⟨y,hy⟩ (Or.inl h0)]; simp [Cut.step,h0]
    cases y with
    | zero => rw [coefFirst c ⟨x,hx⟩ ⟨0,hy⟩ (Or.inr rfl)]; simp [Cut.step,h0,epsIs c x hx]
    | succ y =>
      obtain ⟨x,rfl⟩ : ∃ t, x = t+1 := ⟨x-1,by omega⟩
      rw [coefCheck c ⟨x,by omega⟩ ⟨y,by omega⟩]
      simp only [Cut.step,Nat.succ_ne_zero,↓reduceIte,Rat.cast_neg]
      congr 1
      rw [castD]
      apply dc
      intro j z hj
      change j+z = y at hj
      rw [Rat.cast_add,castD,castD]
      congr 1
      · apply dc
        intro i p hp
        rw [epsIs c (j+1) (by omega),epsIs c i (by omega),ih z (by omega) p (by omega) (by omega)]
        push_cast; rfl
      · apply dc
        intro p k hp
        rw [castD]
        apply dc
        intro s m hs
        change s+m = z at hs
        rw [epsIs c (j+1) (by omega),Rat.cast_mul]
        congr 1
        unfold Cut.corr
        split
        · rw [ih s (by omega) p (by omega) (by omega),Rat.cast_mul]
          congr 1
          rw [Cut.sub,subQ,castSum]
          apply Finset.sum_congr rfl
          intro a ha
          rw [castSum]
          apply Finset.sum_congr rfl
          intro l hl
          have := Finset.mem_range.mp ha
          have := Finset.mem_range.mp hl
          rw [ih l (by omega) a (by omega) (by omega),castP (rootQ c) _ _ _ (fun r hr => rootIs c r (by omega)),
            castP (rootQ c) _ _ _ (fun r hr => rootIs c r (by omega))]
          push_cast; rfl
        · simp

/-- The table: zero outside the first 36 places. -/
def tauT (q i j : ℕ) : ℕ := if i < 6 ∧ j < 6 then tauN (q%4) i j else 0

theorem tauIs (q i j : ℕ) : ‖Cut.tau q (i,j) - (tauT q i j : K)‖ ≤ dy 3 := by
  unfold tauT
  split
  · rename_i h
    let c : Fin 4 := ⟨q%4,Nat.mod_lt _ (by decide)⟩
    have near : ‖Cut.sc q (i,j) - Cut.sc (rep c) (i,j)‖ ≤ dy 3 := by
      apply Cut.dependence
      change (4*q+2)%16 = (4*rep c+2)%16
      unfold rep; simp only [c]; split <;> omega
    have val : ‖Cut.sc (rep c) (i,j) - (tauN c i j : K)‖ ≤ dy 3 := by
      let r : ℚ := (coefQ c i j * 2^(ReachBudget.tri i + ReachBudget.tri j) - tauN c i j)/8
      have e : Cut.sc (rep c) (i,j) - (tauN c i j : K) = 2^3 * (r : K) := by
        rw [Cut.sc,coefIs c j i h.2 h.1]
        simp only [r,wt]; push_cast; ring
      have hr : ‖(r:K)‖ ≤ 1 := Padic.norm_rat_le_one (by
        have := tauCheck c ⟨i,h.1⟩ ⟨j,h.2⟩
        change r.den % 2 = 1 at this
        omega)
      rw [e,norm_mul,norm_pow,normTwo]
      exact mul_le_of_le_one_right (by positivity) hr
    have := addSame near val
    exact this
  · rw [Nat.cast_zero,sub_zero]
    by_cases h : i < 6
    · exact (Cut.decays q (i,j)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by simp only; omega))
    · exact (Cut.decays q (i,j)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by simp only; omega))
where
  addSame {a b c : K} {r : ℝ} (h : ‖a-b‖ ≤ r) (g : ‖b-c‖ ≤ r) : ‖a-c‖ ≤ r := by
    rw [← sub_add_sub_cancel a b c]; exact (Padic.nonarchimedean _ _).trans (max_le h g)
end
end Wide
