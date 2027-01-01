import Cylinders
import Corner
open Reach Escape Mult Six MeasureTheory Filter
namespace Page
noncomputable section

def pre (w : Addr) (t : ℕ) : Address := List.ofFn (cut t w)
theorem nest (w : Addr) {s t : ℕ} (h : s ≤ t) : pre w s <+: pre w t := by
  apply List.prefix_iff_eq_take.mpr
  apply List.ext_getElem
  · simp [pre, h]
  intro i hi hj
  rw [List.getElem_take]
  simp [pre,cut]

theorem less (w : Addr) (x : F) {s t : ℕ} (h : s ≤ t) :
    ‖walk x (pre w t)‖ ≤ ‖walk x (pre w s)‖ := by
  obtain ⟨a,ha⟩ := nest w h
  rw [← ha,Escape.join]
  exact walkNorm _ _

def stays (x : F) := {w : Addr | ∃ δ : ℝ, 0 < δ ∧ ∀ t, δ ≤ ‖walk x (pre w t)‖}
def qualifies (n r : ℕ) (x : F) := ∃ i j, i ≤ n ∧ j ≤ n ∧
    ‖x‖ * dy r ≤ ‖x (i,j)‖ ∧ 0 < ‖x (i,j)‖

def groupW (n : ℕ) : Finset Address :=
  (Finset.univ : Finset (Word n)).image (fun v => List.ofFn v)
def pool (m : ℕ) := groupW m ∪ groupW (m+1)
theorem belongs (w : Address) (m : ℕ) (h : w.length = m) : w ∈ groupW m := by
  subst m
  exact Finset.mem_image.mpr ⟨w.get,Finset.mem_univ _,List.ofFn_get w⟩
theorem poolCover (good : Good signal) (n r : ℕ) (x : F) (hx : qualifies n r x) :
    (Set.univ : Set Addr) ⊆ ⋃ u ∈ pool (n+r+9), stays (walk x u) := by
  classical
  obtain ⟨i,j,hi,hj,h,pos⟩ := hx
  intro w _
  by_contra bad
  let S := pool (n+r+9)
  let δ := ‖x (i,j)‖/16
  have fail : ∀ u ∈ S, ∃ t, ‖walk (walk x u) (pre w t)‖ < δ := by
    intro u hu
    by_contra! no
    exact bad (Set.mem_iUnion₂.mpr ⟨u,hu,δ,by unfold δ; positivity,no⟩)
  choose! t ht using fail
  obtain ⟨N,hN⟩ := (S.image t).bddAbove
  obtain ⟨u,hu,hit⟩ := corner good x n i j r hi hj h pos (pre w N)
  have us : u ∈ S := Finset.mem_union.mpr (hu.imp (belongs _ _) (fun e => belongs _ _ (by omega)))
  have H : t u ≤ N := hN (Finset.mem_image.mpr ⟨u,us,rfl⟩)
  exact (not_lt_of_ge (less w (walk x u) H)) ((ht u us).trans hit)

def cyl (u : Address) := cell u.length u.get
theorem cylM (u : Address) : MeasurableSet (cyl u) := hm _ _

-- The two prefix identities of the uniform independent four-letter law.
structure Fair (μ : Measure Addr) : Prop where
  one : μ Set.univ = 1
  mass : ∀ u, (4:ℝ)^List.length u * (μ (cyl u)).toReal = 1
  restart : ∀ x u, (μ (stays x ∩ cyl u)).toReal =
    (μ (cyl u)).toReal * (μ (stays (walk x u))).toReal

variable {μ : Measure Addr}
theorem Fair.fin (h : Fair μ) (E : Set Addr) : μ E ≠ ⊤ :=
  ne_of_lt (lt_of_le_of_lt ((measure_mono (Set.subset_univ E)).trans h.one.le) (by simp))

def budget (n r : ℕ) := ∑ u ∈ pool (n+r+9), (4:ℝ)^u.length
theorem budgetPos (n r : ℕ) : 0 < budget n r := by
  apply Finset.sum_pos (fun _ _ => by positivity)
  exact ⟨List.replicate (n+r+9) (false,false), Finset.mem_union_left _ (belongs _ _ (by simp))⟩

theorem cornerMass (good : Good signal) (fair : Fair μ)
    (n r : ℕ) (x : F) (hx : qualifies n r x) :
    1/budget n r ≤ (μ (stays x)).toReal := by
  have H := (measure_mono (μ:=μ) (poolCover good n r x hx)).trans
    (measure_biUnion_finset_le _ _)
  have B := ENNReal.toReal_mono (ENNReal.sum_ne_top.mpr (fun _ _ => fair.fin _)) H
  rw [fair.one,ENNReal.toReal_one,ENNReal.toReal_sum (fun _ _ => fair.fin _)] at B
  rw [div_le_iff₀ (budgetPos n r),mul_comm,budget,Finset.sum_mul]
  apply B.trans
  apply Finset.sum_le_sum
  intro u _
  have D := ENNReal.toReal_mono (fair.fin _) (measure_mono (μ:=μ)
    (Set.inter_subset_left (s:=stays x) (t:=cyl u)))
  rw [fair.restart] at D
  have C := mul_le_mul_of_nonneg_left D (by positivity : (0:ℝ) ≤ 4^u.length)
  rwa [← mul_assoc,fair.mass,one_mul] at C

end
end Page
