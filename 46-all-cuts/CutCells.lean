import CutNorm
open Six Reach Conant Formal Ink Filter
open Mult (Series)
open scoped Topology
namespace CutCells
noncomputable section
def P (v : St ℤ) := liftPen (pArr v)
def R (v : St ℤ) := liftPen (rArr v)
def phi (q : ℕ) (v : St ℤ) := CutShift.phi q (P v) (R v)

theorem rowS (q e : ℕ) (u : Series) (a c : ℕ) :
    Ymap (CutOps.S q e) u (a,c) =
    ∑ i ∈ Finset.range (c+2), (kap (Cut.b q) e i c : K) * u (a,i) := by
  rw [← CutOps.asS]
  simp only [Ymap,lin,PowerSeries.coeff_mk,Formal.get,CutOps.sm]
theorem rowJ (q e : ℕ) (u : Series) (a c : ℕ) :
    Ymap (CutOps.J q e) u (a,c) =
    ∑ i ∈ Finset.range (c+2), (jap (Cut.b q) e i c : K) * u (a,i) := by
  rw [← CutOps.asJ]
  simp only [Ymap,lin,PowerSeries.coeff_mk,Formal.get,CutOps.jm]
theorem colS (q e : ℕ) (u : Series) (a c : ℕ) :
    Xmap (CutOps.S q e) u (a,c) =
    ∑ i ∈ Finset.range (a+2), (kap (Cut.b q) e i a : K) * u (i,c) :=
  rowS q e (Formal.flip u) c a
theorem colJ (q e : ℕ) (u : Series) (a c : ℕ) :
    Xmap (CutOps.J q e) u (a,c) =
    ∑ i ∈ Finset.range (a+2), (jap (Cut.b q) e i a : K) * u (i,c) :=
  rowJ q e (Formal.flip u) c a

theorem intermediate (q e : ℕ) (v : St ℤ) (a c : ℕ) :
    CutShift.Q q e (P v) (R v) (a,c) = ((v.t (Cut.b q) e a c : ℤ) : K) := by
  rw [CutShift.Q,Pi.add_apply,colS,colJ,St.t]
  simp only [P,R,liftPen,pArr,rArr,Int.cast_id,Int.cast_sum,Int.cast_add,Int.cast_mul,Finset.sum_add_distrib]

theorem sumsP (q e f : ℕ) (v : St ℤ) :
    P (v.child (Cut.b q) e f) = CutShift.nextP q e f (P v) (R v) := by
  funext k
  obtain ⟨a,c⟩ := k
  rw [CutShift.nextP,Pi.add_apply,rowS,rowJ]
  simp only [intermediate]
  simp only [colS,P,liftPen,pArr,St.child,Int.cast_id,Int.cast_sum,Int.cast_add,Int.cast_mul,
    Finset.sum_add_distrib]

theorem sumsR (q e f : ℕ) (v : St ℤ) :
    R (v.child (Cut.b q) e f) = CutShift.nextR q e f (P v) (R v) := by
  funext k
  obtain ⟨a,c⟩ := k
  rw [CutShift.nextR,rowS]
  simp only [intermediate]
  simp only [R,liftPen,rArr,St.child,Int.cast_id,Int.cast_sum,Int.cast_mul]

theorem intertwine (q e f : ℕ) (v : St ℤ) :
    phi q (v.child (Cut.b q) e f) = CutShift.transfer q e f (phi q v) := by
  rw [phi,sumsP,sumsR,CutShift.child]; rfl

variable {q e f : ℕ}
theorem cellSums (he : e < Cut.b q) (hf : f < Cut.b q) (s : Pic ℤ) (x y : ℕ) :
    let v := st s x y
    let w := st (step (Cut.b q) s) (Cut.b q*x+e) (Cut.b q*y+f)
    P w = CutShift.nextP q e f (P v) (R v) ∧
    R w = CutShift.nextR q e f (P v) (R v) := by
  dsimp only
  rw [st_step he hf]
  exact ⟨sumsP _ _ _ _,sumsR _ _ _ _⟩

theorem child_rule (he : e < Cut.b q) (hf : f < Cut.b q) (s : Pic ℤ) (x y : ℕ) :
    phi q (st (step (Cut.b q) s) (Cut.b q*x+e) (Cut.b q*y+f)) =
    CutShift.transfer q e f (phi q (st s x y)) := by
  rw [st_step he hf,intertwine]

theorem colour (q : ℕ) (s : Pic ℤ) (x y : ℕ) : phi q (st s x y) (0,0) = (s.P x y : K) := by
  rw [phi,CutShift.colour]; rfl

theorem vanishes (v : Page.Pens) :
    Tendsto (Page.scaled v) (cocompact Grid) (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨n,hn⟩ := (tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).eventually (gt_mem_nhds he) |>.exists
  rw [cocompact_eq_cofinite,eventually_cofinite]
  apply ((Set.finite_Iic (n+5)).prod (Set.finite_Iic (n+5))).subset
  intro k hk
  change ¬ dist (Page.scaled v k) 0 < ε at hk
  rw [dist_zero_right] at hk
  have h : wt k < n := by
    by_contra! l
    apply hk
    rw [Page.scaled,norm_mul,norm_pow,normTwo]
    exact lt_of_le_of_lt ((mul_le_of_le_one_left (by positivity) (Padic.norm_int_le_one (v k))).trans
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) l)) hn
  unfold wt at h
  constructor
  · change k.1 ≤ n+5
    by_contra! h1
    have := ReachBudget.gain k.1 (by omega)
    omega
  · change k.2 ≤ n+5
    by_contra! h2
    have := ReachBudget.gain k.2 (by omega)
    omega

def pack (v : Page.Pens) : F :=
  ⟨⟨Page.scaled v,continuous_of_discreteTopology⟩,vanishes v⟩
theorem unpack (v : Page.Pens) : raw (pack v) = liftPen v := by
  funext i
  change (v i : K)*2^wt i / 2^wt i = _
  rw [mul_div_cancel_right₀ _ (by positivity)]
  rfl
def state (q : ℕ) (v : St ℤ) : F := pack (pArr v) +
  (convolution (Cut.tau q) (Cut.unit q)).op (pack (rArr v))
theorem decode (q : ℕ) (v : St ℤ) : raw (state q v) = phi q v := by
  rw [state,CutNorm.rawAdd,CutNorm.rawProd,unpack,unpack,funext (Cut.rawEq q)]
  rfl
theorem weightedChild (he : e < Cut.b q) (hf : f < Cut.b q) (s : Pic ℤ) (x y : ℕ) :
    state q (st (step (Cut.b q) s) (Cut.b q*x+e) (Cut.b q*y+f)) =
    CutNorm.T q e f (state q (st s x y)) := by
  apply ZeroAtInftyContinuousMap.ext
  intro i
  rw [← unscale,← unscale (CutNorm.T _ _ _ _),decode,CutNorm.transferRaw,decode,child_rule he hf]
theorem weightedColour (q : ℕ) (s : Pic ℤ) (x y : ℕ) :
    state q (st s x y) (0,0) = (s.P x y : K) := by
  rw [← unscale,decode,colour]
  simp [wt,ReachBudget.tri]
end
end CutCells
