import Narrow
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample} {f : ℕ → ℝ} {a b : ℝ} {t : ℕ}

def lowers (c : Sample) (f : ℕ → ℝ) :=
  {x : ℝ | ∃ n, ∀ m ≥ n, x ≤ ratio c f m}
def coeff (c : Sample) (f : ℕ → ℝ) := sSup (lowers c f)

theorem capture (p : Ready c) (h : box c f t a b) :
    a ≤ coeff c f ∧ coeff c f ≤ b := by
  have lim (m : ℕ) (hm : m ≥ t) : a ≤ ratio c f m ∧ ratio c f m ≤ b := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hm
    exact inBox p (later p h k)
  have low : a ∈ lowers c f := ⟨t,fun m hm => (lim m hm).1⟩
  have high : ∀ x ∈ lowers c f, x ≤ b := by
    rintro x ⟨n,u⟩
    exact (u (max n t) (le_max_left _ _)).trans (lim _ (le_max_right _ _)).2
  exact ⟨le_csSup ⟨b,high⟩ low,csSup_le ⟨a,low⟩ high⟩

theorem errorBound (p : Ready c) (h : box c f 0 a b) (g : Good c f) (n : ℕ) :
    |ratio c f n - coeff c f| ≤ 2*(b-a)*beta^n := by
  obtain ⟨x,y,z,t⟩ := envelope p h g n
  have u := capture p z
  have v := inBox p z
  rw [abs_le]
  constructor <;> linarith only [u.1,u.2,v.1,v.2,t]

theorem ratios (p : Ready c) (h : box c f 0 a b) (g : Good c f) :
    Tendsto (ratio c f) atTop (𝓝 (coeff c f)) := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  have r := (tendsto_pow_atTop_nhds_zero_of_lt_one bpos.le bsmall).const_mul (2*(b-a))
  rw [mul_zero] at r
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds r
    (fun _ => norm_nonneg _) (fun n => by rw [Real.norm_eq_abs]; exact errorBound p h g n)

def rate (c : Sample) := coeff c (act c (test c))
theorem baseBox (p : Ready c) : box c (act c (test c)) 0 (L c) (R c) := fun _ h => ladder p 0 h
theorem bounds (p : Ready c) : L c ≤ rate c ∧ rate c ≤ R c := capture p (baseBox p)
theorem growRatio (c : Sample) (n : ℕ) :
    ratio c (act c (test c)) n = U c (n+1) 0 / U c n 0 := by
  change flow c (flow c (test c) 1) n 0 / _ = _
  rw [semigroup,add_comm 1]; rfl

theorem logDiff {x y : ℝ} (u : 1 ≤ x) (v : 1 ≤ y) : |log x - log y| ≤ |x-y| := by
  have aux {a b : ℝ} (l : 1 ≤ a) (m : 1 ≤ b) : log a - log b ≤ |a-b| := by
    have ha : 0 < a := lt_of_lt_of_le zero_lt_one l
    have hb : 0 < b := lt_of_lt_of_le zero_lt_one m
    rw [← log_div ha.ne' hb.ne']
    apply (log_le_sub_one_of_pos (div_pos ha hb)).trans
    rw [div_sub_one hb.ne',div_le_iff₀ hb]
    exact (le_abs_self _).trans (le_mul_of_one_le_right (abs_nonneg _) m)
  exact abs_le.mpr ⟨by linarith only [aux v u,abs_sub_comm x y],aux u v⟩

def residual (c : Sample) (n : ℕ) := log (U c n 0) - n*log (rate c)
theorem ratePos (p : Ready c) : 0 < rate c := zero_lt_one.trans_le (p.pos.trans (bounds p).1)
theorem summableLog (p : Ready c) :
    Summable (fun n => residual c (n+1) - residual c n) := by
  apply Summable.of_norm_bounded ((summable_geometric_of_lt_one bpos.le bsmall).mul_left (2*(R c-L c)))
  intro n
  have t := (originOK p.ok).1
  have k : 1 ≤ ratio c (act c (test c)) n :=
    p.pos.trans (inBox p (show box c (act c (test c)) n (L c) (R c) by
      simpa using later p (baseBox p) n)).1
  have e := (logDiff k (p.pos.trans (bounds p).1)).trans
    (errorBound p (baseBox p) (positiveAct p.ok (testGood p.ok)) n)
  rw [growRatio,log_div (upos p (n+1) t).ne' (upos p n t).ne'] at e
  rw [Real.norm_eq_abs,show residual c (n+1) - residual c n =
    log (U c (n+1) 0) - log (U c n 0) - log (rate c) by
      unfold residual; rw [Nat.cast_add,Nat.cast_one]; ring]
  exact e

theorem amplitude (p : Ready c) :
    ∃ C : ℝ, 0 < C ∧ Tendsto (fun n : ℕ => U c n 0 / rate c ^ n) atTop (𝓝 C) := by
  let f := fun n => residual c (n+1) - residual c n
  have h : Summable f := summableLog p
  refine ⟨exp ((∑' n, f n) + residual c 0),exp_pos _,?_⟩
  have u := (h.hasSum.tendsto_sum_nat.add_const (residual c 0)).rexp
  apply u.congr'
  filter_upwards with n
  dsimp only [f]
  rw [Finset.sum_range_sub,sub_add_cancel,residual,← log_pow,← log_div (upos p n (originOK p.ok).1).ne'
    (pow_pos (ratePos p) n).ne',Real.exp_log (div_pos (upos p n (originOK p.ok).1) (pow_pos (ratePos p) n))]
end Atlas
