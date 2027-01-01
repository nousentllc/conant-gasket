import Census
import RealBits
open Real Filter Topology
noncomputable section
namespace Atlas

-- Count silent phase-zero rows, before taking either tree quotient.
def silentRows (c : Sample) := (List.range c.graph.width).countP fun i =>
  label c.types (col c.graph.sort.back i) == c.sink
set_option maxRecDepth 8192 in
set_option maxHeartbeats 6000000 in
theorem silentCounts : silentRows D1.spec = 21 ∧ silentRows D2.spec = 0 := by decide +kernel

theorem rowMeaning {c : Sample} {d i : ℕ} (p : Coupled d c) (h : i < c.graph.width) :
    let k := col c.graph.sort.back i
    k < c.graph.n ∧ tag c.graph k = 0 ∧
      (dark c.types (label c.types k) ↔ label c.types k = c.sink) := by
  have u := (dimensions p.v).2
  have hi := Nat.lt_of_lt_of_le h u
  have a := (node p.v hi).2.2.1.mpr h
  have b := each (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp p.v).2).1 i hi
  simp only [perm,Bool.and_eq_true,decide_eq_true_eq] at b
  exact ⟨b.1.2,a,quiet p.ok ((localRow (d:=d) p.q b.1.2).2.1.mpr a)⟩

theorem liveRatio {c : Sample} (p : Ready c) :
    Tendsto (fun n => M c (n+1) / M c n) atTop (𝓝 (rate c)) := by
  obtain ⟨C,h,t⟩ := growth p
  have u := ((t.comp (tendsto_add_atTop_nat 1)).div t h.ne').mul_const (rate c)
  rw [div_self h.ne',one_mul] at u
  apply u.congr'
  filter_upwards with n
  have r := ratePos p
  have z := Mpos p n
  simp only [Function.comp_apply,Pi.div_apply,pow_succ]
  field_simp

theorem leading (s : Bool) :
    let c := D1.spec
    ∃ A : ℝ, 0 < A ∧ Tendsto (fun n : ℕ =>
      entropy c s n / ((rate c/8)^n * n)) atTop (𝓝 A) := by
  obtain ⟨a,h,t⟩ := growth forwardReady
  have z := collapse s
  refine ⟨_,mul_pos h z.2.2,?_⟩
  apply (t.mul z.2.1).congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  have y := ratePos forwardReady
  have r := Mpos forwardReady n
  simp only [fraction,div_pow]
  field_simp

theorem combined :
    (∃ C : ℝ, 0 < C ∧ Tendsto (fun n => M D1.spec n / rate D1.spec ^ n) atTop (𝓝 C)) ∧
    (∀ s : Bool, Tendsto (entropy D1.spec s) atTop (𝓝 0) ∧
      ∃ D : ℝ, 0 < D ∧ Tendsto (conditional D1.spec s) atTop (𝓝 D)) ∧
    Tendsto (fun n => entropy D2.spec false n - entropy D2.spec true n) atTop (𝓝 2) :=
  ⟨growth forwardReady,fun s => ⟨(collapse s).1,retained s⟩,reverseAsymptotic⟩
end Atlas
