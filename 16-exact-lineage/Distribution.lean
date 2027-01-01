import Population
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample}

structure Verified (c : Sample) extends Ready c where
  checked : ∃ d, valid d c.graph = true ∧ good c.graph false c.types = true ∧ good c.graph true c.free = true
theorem F : Verified D1.spec :=
  ⟨forwardReady,1,D1.closed,D1.orderedOK,D1.freeOK⟩
theorem B : Verified D2.spec :=
  ⟨reverseReady,2,D2.closed,D2.orderedOK,D2.freeOK⟩

def bins (c : Sample) (s : Bool) := if s then c.free.width else c.types.width
theorem within (v : Verified c) (s : Bool) {i : ℕ} (hi : i < c.types.width) :
    readout c s i < bins c s := by
  cases s
  · exact hi
  · obtain ⟨d,p,q,r⟩ := v.checked
    obtain ⟨j,h,t,rfl⟩ := (realized p q i).mp hi
    exact (realized p r _).mpr ⟨j,h,t,tagProjection v.ok h t⟩

theorem linearSum (c : Sample) (n i : ℕ) (f : ℕ → ℕ → ℝ) (k : ℕ) :
    (∑ j ∈ Finset.range k, flow c (f j) n i) =
      flow c (fun r => ∑ j ∈ Finset.range k, f j r) n i := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    simp only [flow,act]
    induction outputs c.types i with
    | nil => simp
    | cons a l e =>
      simp only [List.map_cons,List.sum_cons,Finset.sum_add_distrib,e,ih]

theorem massSum (v : Verified c) (s : Bool) (n : ℕ) :
    (∑ j ∈ Finset.range (bins c s), qty c s n j) = M c n := by
  unfold qty M
  rw [linearSum]
  have e (i : ℕ) (hi : i < c.types.width) :
      (∑ j ∈ Finset.range (bins c s), cell c s j i) = live c i := by
    simp [cell,Finset.mem_range.mpr (within v s hi)]
  exact le_antisymm (mono v.ok (fun i hi => (e i hi).le) n 0 (originOK v.ok).1.1)
    (mono v.ok (fun i hi => (e i hi).ge) n 0 (originOK v.ok).1.1)

theorem lawSum (v : Verified c) (s : Bool) (n : ℕ) :
    (∑ j ∈ Finset.range (bins c s), law c s n j) = 1 := by
  simp only [law,div_eq_mul_inv,← Finset.sum_mul,massSum v,mul_inv_cancel₀ (Mpos v.toReady n).ne']

def shannon (c : Sample) (s : Bool) (p : ℕ → ℝ) :=
  (∑ j ∈ Finset.range (bins c s), negMulLog (p j)) / log 2
def conditional (c : Sample) (s : Bool) (n : ℕ) := shannon c s (law c s n)
def entropy (c : Sample) (s : Bool) (n : ℕ) :=
  (negMulLog (1-fraction c n) + ∑ j ∈ Finset.range (bins c s), negMulLog (qty c s n j / 8^n)) / log 2

theorem conditionalLimit (p : Ready c) (s : Bool) :
    Tendsto (conditional c s) atTop (𝓝 (shannon c s (limitLaw c s))) := by
  apply Tendsto.div_const
  apply tendsto_finsetSum
  intro j _
  exact (continuous_negMulLog.tendsto _).comp (limiting p s j)

theorem chain (v : Verified c) (s : Bool) (n : ℕ) :
    entropy c s n = (negMulLog (1-fraction c n) + negMulLog (fraction c n)) / log 2 +
      fraction c n * conditional c s n := by
  have e (j : ℕ) : qty c s n j / 8^n = fraction c n * law c s n j := by
    rw [fraction,law,mul_comm,div_mul_div_cancel₀ (Mpos v.toReady n).ne']
  unfold entropy conditional shannon
  simp only [e,negMulLog_mul,Finset.sum_add_distrib,← Finset.sum_mul,← Finset.mul_sum,lawSum v]
  ring

theorem entropyZero (v : Verified c) (small : R c < 8) (s : Bool) :
    Tendsto (entropy c s) atTop (𝓝 0) := by
  have h := fractionLimit v.toReady small
  have m := (continuous_negMulLog.tendsto _).comp (tendsto_const_nhds (x:=(1:ℝ)) |>.sub h)
  have t := ((m.add ((continuous_negMulLog.tendsto _).comp h)).div_const (log 2)).add
    (h.mul (conditionalLimit v.toReady s))
  simp only [sub_zero,negMulLog_zero,negMulLog_one,add_zero,zero_div,zero_mul] at t
  exact t.congr' (Eventually.of_forall fun n => (chain v s n).symm)
end Atlas
