import Ratio
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample} {f : ℕ → ℝ}

def live (c : Sample) (i : ℕ) : ℝ := if i = c.sink then 0 else 1
def M (c : Sample) (t : ℕ) := flow c (live c) t 0
def fraction (c : Sample) (t : ℕ) := M c t / 8^t
def readout (c : Sample) (s : Bool) (i : ℕ) :=
  if s then grouping c.graph c.types c.free i else i
def cell (c : Sample) (s : Bool) (j i : ℕ) : ℝ :=
  if readout c s i = j then live c i else 0
def qty (c : Sample) (s : Bool) (n j : ℕ) := flow c (cell c s j) n 0
def law (c : Sample) (s : Bool) (n j : ℕ) := qty c s n j / M c n
def limitLaw (c : Sample) (s : Bool) (j : ℕ) := coeff c (cell c s j) / coeff c (live c)

theorem liveGood (c : Sample) : Good c (live c) := by
  intro i _
  by_cases h : i = c.sink <;> simp [live,h]

theorem cellGood (c : Sample) (s : Bool) (j : ℕ) : Good c (cell c s j) := by
  intro i h
  unfold cell
  split
  · exact liveGood c i h
  · simp

theorem liveBox (p : Ready c) : box c (live c) 0 (1/2^256) 1 := by
  intro i hi
  change 1/(2:ℝ)^256 * (H c i : ℝ) ≤ live c i ∧ live c i ≤ 1 * (H c i : ℝ)
  by_cases u : i = c.sink
  · simp [live,u,show H c c.sink = 0 by rw [← u]; exact ((line p.ok hi).2.1 u).2.2]
  have lo := ((line p.ok hi).2.2 u).2.2.1
  have up : H c i ≤ 2^256 := Nat.le_trans Nat.and_le_right (Nat.sub_le _ _)
  rw [live,ite_eq_right u,one_mul,one_div,inv_mul_le_iff₀ (by norm_num),mul_one]
  exact ⟨by exact_mod_cast up,by exact_mod_cast lo⟩

theorem cellBox (p : Ready c) (s : Bool) (j : ℕ) : box c (cell c s j) 0 0 1 := by
  intro i hi
  rw [zero_mul,flow]
  refine ⟨(cellGood c s j i hi).1,le_trans ?_ ((liveBox p) i hi).2⟩
  change cell c s j i ≤ live c i
  unfold cell
  split
  · exact le_rfl
  · exact (liveGood c i hi).1

theorem coeffPos (p : Ready c) : 0 < coeff c (live c) :=
  lt_of_lt_of_le (by norm_num) (capture p (liveBox p)).1

theorem Mpos (p : Ready c) (n : ℕ) : 0 < M c n := by
  have t := (originOK p.ok).1
  have z := later p (liveBox p) n
  rw [zero_add] at z
  exact lt_of_lt_of_le (mul_pos (by norm_num) (upos p n t)) (z 0 t.1).1

theorem growth (p : Ready c) :
    ∃ C : ℝ, 0 < C ∧ Tendsto (fun n => M c n / rate c ^ n) atTop (𝓝 C) := by
  obtain ⟨x,h,u⟩ := amplitude p
  refine ⟨_,mul_pos (coeffPos p) h,?_⟩
  apply ((ratios p (liveBox p) (liveGood c)).mul u).congr'
  filter_upwards with n
  unfold ratio M
  rw [div_mul_div_cancel₀ (upos p n (originOK p.ok).1).ne']

theorem limiting (p : Ready c) (s : Bool) (j : ℕ) :
    Tendsto (fun n => law c s n j) atTop (𝓝 (limitLaw c s j)) := by
  have a := ratios p (cellBox p s j) (cellGood c s j)
  have b := ratios p (liveBox p) (liveGood c)
  apply (a.div b (coeffPos p).ne').congr'
  filter_upwards with n
  unfold ratio law qty M
  simp only [Pi.div_apply]
  rw [div_div_div_cancel_right₀ (upos p n (originOK p.ok).1).ne']

theorem fractionLimit (p : Ready c) (small : R c < 8) :
    Tendsto (fraction c) atTop (𝓝 0) := by
  obtain ⟨C,_,t⟩ := growth p
  have a := tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg (ratePos p).le (by norm_num : (0:ℝ) ≤ 8))
    ((div_lt_one (by norm_num)).mpr ((bounds p).2.trans_lt small))
  have z := t.mul a
  rw [mul_zero] at z
  apply z.congr'
  filter_upwards with n
  rw [div_pow,div_mul_div_cancel₀ (pow_pos (ratePos p) n).ne']
  rfl

theorem totalFlow (c : Sample) (n i : ℕ) : flow c (fun _ => 1) n i = 8^n := by
  induction n generalizing i with
  | zero => simp [flow]
  | succ n ih =>
    rw [flow,funext ih,act]
    simp only [List.map_const',outputs,List.length_map,List.length_range,List.sum_replicate,nsmul_eq_mul,pow_succ,Nat.cast_ofNat]
    ring

theorem fracRange (p : Ready c) (n : ℕ) : 0 < fraction c n ∧ fraction c n ≤ 1 := by
  have a : Below c (live c) (fun _ => 1) := fun i _ => by unfold live; split <;> simp
  have h := mono p.ok a n 0 (originOK p.ok).1.1
  rw [totalFlow] at h
  exact ⟨div_pos (Mpos p n) (by positivity),(div_le_one (by positivity)).mpr h⟩
end Atlas
