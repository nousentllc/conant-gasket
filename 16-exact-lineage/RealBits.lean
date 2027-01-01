import Station
open Real Filter Topology
noncomputable section
namespace Atlas
open Lineage.Entropy Lineage.Reverse

def hist (w : List ℕ) (N : ℝ) :=
  (w.map (fun (x : ℕ) => negMulLog ((x:ℝ)/N))).sum / log 2

theorem prodPos (w : List ℕ) : 0 < prod w := by
  induction w with
  | nil => exact Nat.zero_lt_one
  | cons a w ih =>
    change 0 < a^a * prod w
    cases a
    · simpa
    · exact Nat.mul_pos (Nat.pow_pos (Nat.succ_pos _)) ih

theorem information (w : List ℕ) (N : ℝ) (p : 0 < N) :
    hist w N = ((w.sum:ℝ)*log N - log (prod w)) / N / log 2 := by
  unfold hist
  congr 1
  induction w with
  | nil => simp [prod]
  | cons a w ih =>
    rw [List.map_cons,List.sum_cons,ih,List.sum_cons,Nat.cast_add,
      show prod (a::w) = a^a * prod w from rfl,Nat.cast_mul,Nat.cast_pow]
    by_cases z : a = 0
    · subst a; simp
    have ha : (a:ℝ) ≠ 0 := by exact_mod_cast z
    have hp := Nat.cast_pos (α:=ℝ) |>.mpr (prodPos w)
    rw [log_mul (pow_ne_zero _ ha) hp.ne', log_pow]
    simp only [negMulLog_def,log_div ha p.ne']
    ring

theorem higherBits (x y : List ℕ) (h : higher x y) (p : 0 < x.sum) :
    hist y y.sum < hist x x.sum := by
  have a : (0:ℝ) < x.sum := Nat.cast_pos.mpr p
  rw [← h.1,information _ _ a,information _ _ a,← h.1]
  have t := log_lt_log (Nat.cast_pos.mpr (prodPos x) : (0:ℝ) < _) (Nat.cast_lt.mpr h.2)
  exact div_lt_div_of_pos_right (div_lt_div_of_pos_right (sub_lt_sub_left t _) a)
    (log_pos (by norm_num))

theorem reverseBits (s : Bool) :
    shannon D2.spec s (limitLaw D2.spec s) = hist (if s then grouped else weights) 28 := by
  let w := if s then grouped else weights
  have u : bins D2.spec s = w.length := by cases s <;> rfl
  unfold shannon
  have h : ∀ i ∈ Finset.range (bins D2.spec s), negMulLog (limitLaw D2.spec s i) =
      negMulLog ((w[i]!:ℝ)/28) := by
    intro i hi
    rw [reverseLaw s i (Finset.mem_range.mp hi)]; rfl
  rw [Finset.sum_congr rfl h,u]
  have k : (List.range w.length).map (fun i => w[i]!) = w := by
    cases s <;> decide +kernel
  change _ = hist w 28
  unfold hist
  conv => rhs; rw [← k,List.map_map]
  rfl

theorem twoBitGap :
    shannon D2.spec false (limitLaw D2.spec false) -
    shannon D2.spec true (limitLaw D2.spec true) = 2 := by
  rw [reverseBits,reverseBits]
  change hist weights 28 - hist grouped 28 = 2
  have p : (0:ℝ) < 28 := by norm_num
  rw [information _ _ p,information _ _ p,stationary.1,projectionLaw.1,twoBits,
    Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
    log_mul (by norm_num) ((Nat.cast_pos.mpr (prodPos weights) : (0:ℝ) < _).ne'),log_pow]
  have n := (log_pos (by norm_num : (1:ℝ) < 2)).ne'
  push_cast
  field_simp
  ring

theorem allLive (n : ℕ) : fraction D2.spec n = 1 := by
  have h : ∀ i < D2.spec.types.width, live D2.spec i = 1 := by
    intro i hi
    have e : i ≠ D2.spec.sink := Nat.ne_of_lt hi
    simp [live,e]
  have e : M D2.spec n = flow D2.spec (fun _ => 1) n 0 :=
    le_antisymm (mono D2.fit (fun i hi => (h i hi).le) n 0 (originOK D2.fit).1.1)
      (mono D2.fit (fun i hi => (h i hi).ge) n 0 (originOK D2.fit).1.1)
  rw [fraction,e,totalFlow,div_self (by positivity)]

theorem reverseAsymptotic :
    Tendsto (fun n => entropy D2.spec false n - entropy D2.spec true n) atTop (𝓝 2) := by
  have h := (conditionalLimit reverseReady false).sub (conditionalLimit reverseReady true)
  rw [twoBitGap] at h
  apply h.congr'
  filter_upwards with n
  simp [chain B,allLive]
end Atlas
