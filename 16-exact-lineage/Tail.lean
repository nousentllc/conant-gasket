import Early
open Real
noncomputable section
namespace Atlas
def bound17 (s : Bool) :=
  let v := if s then collect v17 else v17
  every (fun i => decide (amount v i ≤ amount v (z s))) (bins D1.spec s)
set_option maxRecDepth 8192 in
set_option maxHeartbeats 12000000 in
theorem seed17 : (∀ s : Bool, bound17 s = true) ∧
    every (fun i => i == D1.spec.sink || decide (100*amount v18 i ≤ 799*amount v17 i)) 367 = true ∧
    0 < amount v17 (z false) := by decide +kernel

def freq (s : Bool) (n j : ℕ) := qty D1.spec s n j / 8^n
def silentMass (n : ℕ) := 1-fraction D1.spec n

theorem expectation (n : ℕ) (h : n ≤ 18) (f : ℕ → ℝ) :
    flow D1.spec f n 0 = ∑ i ∈ Finset.range 367, (amount (vector n) i : ℝ)*f i := by
  let v := fun j i => (if readout D1.spec false i = j then (1:ℝ) else 0)
  have a (i : ℕ) (hi : i < D1.spec.types.width) :
      f i = ∑ j ∈ Finset.range 367, f j * v j i := by
    have u : i < 367 := hi
    simp [v,readout,u]
  rw [flowCong a,← linearSum D1.spec n 0 (fun j i => f j * v j i) 367]
  apply Finset.sum_congr rfl
  intro i hi
  rw [scaleFlow,mul_comm]
  exact congrArg (· * f i) (packCorrect false n i h (Finset.mem_range.mp hi)).symm

theorem propagates (f : ℕ → ℝ) (h : Good D1.spec f) (n : ℕ) (hn : 17 ≤ n) :
    100 * flow D1.spec f (n+1) 0 ≤ 799 * flow D1.spec f n 0 := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hn
  have u := positiveFlow D1.fit h t
  rw [show 17+t+1= t+18 by omega,show 17+t=t+17 by omega,← semigroup,← semigroup D1.spec f t 17,
    expectation 18 (by decide),expectation 17 (by decide),stage18,stage17,
    Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have j := Finset.mem_range.mp hi
  have k := each seed17.2.1 i j
  rw [Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at k
  rcases k with e|e
  · rw [(u i j).2 e]; simp
  · rw [← mul_assoc,← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (u i j).1
    exact_mod_cast e

theorem liveFall (n : ℕ) (h : 17 ≤ n) : fraction D1.spec (n+1) < fraction D1.spec n := by
  have t : 100 * M D1.spec (n+1) ≤ 799 * M D1.spec n :=
    propagates _ (liveGood D1.spec) n h
  rw [fraction,fraction,pow_succ',← div_div,div_lt_div_iff_of_pos_right (by positivity),
    div_lt_iff₀ (by norm_num)]
  linarith only [t,Mpos forwardReady n]

theorem binFall (s : Bool) (n j : ℕ) (h : 17 ≤ n) :
    freq s (n+1) j ≤ freq s n j := by
  have t : 100 * qty D1.spec s (n+1) j ≤ 799 * qty D1.spec s n j :=
    propagates _ (cellGood D1.spec s j) n h
  have a : 0 ≤ qty D1.spec s n j :=
    (positiveFlow D1.fit (cellGood D1.spec s j) n 0 (originOK D1.fit).1.1).1
  rw [freq,freq,pow_succ',← div_div,div_le_div_iff_of_pos_right (by positivity),
    div_le_iff₀ (by norm_num)]
  linarith only [a,t]

theorem sinkIdentity (s : Bool) (n : ℕ) :
    silentMass n = fullCount s n (z s)/8^n := by
  rw [(atSink s n).1,sub_div,div_self (by positivity)]
  rfl

theorem initialMass (s : Bool) :
    silentMass 17 = (amount (if s then collect v17 else v17) (z s):ℝ)/8^17 := by
  rw [sinkIdentity s,← packCorrect s 17 (z s) (by decide) (within F s (i:=D1.spec.sink) (by decide +kernel)),
      binVector,stage17]

theorem dominated (s : Bool) (n j : ℕ) (h : 17 ≤ n) (hj : j < bins D1.spec s) :
    freq s n j ≤ silentMass n := by
  induction n, h using Nat.le_induction with
  | base =>
    rw [initialMass s,freq]
    apply div_le_div_of_nonneg_right _ (by positivity)
    by_cases e : j = z s
    · rw [e,(atSink s 17).2]; positivity
    rw [← elsewhere s 17 j e,← packCorrect s 17 j (by decide) hj,binVector,stage17]
    exact Nat.cast_le.mpr (of_decide_eq_true (each (seed17.1 s) j hj))
  | succ n h ih =>
    exact (binFall s n j h).trans (ih.trans (sub_le_sub_left (liveFall n h).le 1))
end Atlas
