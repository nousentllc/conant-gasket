import AreaRate
import EscapeFloor
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six
namespace FixedTrial
noncomputable section
set_option maxHeartbeats 1500000

-- Exact conditional tail estimates on actual digit cylinders.
def mass (u : Address) := prob (cyl u)
def part (E : Set Addr) (u : Address) := prob (E ∩ cyl u)

theorem refineSum (E : Set Addr) (me : MeasurableSet E) (u : Address) (l : ℕ) :
    part E u = ∑ w : Word l, part E (u ++ List.ofFn w) := by
  let C := fun w : Word l => E ∩ cyl (u ++ List.ofFn w)
  have eq : E ∩ cyl u = ⋃ w ∈ (Finset.univ : Finset (Word l)), C w := by
    ext a
    simp only [Set.mem_iUnion,Finset.mem_univ,exists_true_left]
    constructor
    · rintro ⟨e,h⟩
      obtain ⟨v,hv⟩ := nest a (Nat.le_add_right u.length l)
      rw [(cellEq u a).mp h] at hv
      have len := congrArg List.length hv
      simp [pre] at len
      have z : v.length = l := by omega
      subst l
      refine ⟨v.get,e,(cellEq _ a).mpr ?_⟩
      rw [List.ofFn_get,List.length_append,hv]
    · rintro ⟨v,e,h⟩
      exact ⟨e,nestedCylinder _ _ h⟩
  have dis : (↑(Finset.univ : Finset (Word l)) : Set (Word l)).PairwiseDisjoint C := by
    intro i _ j _ ne
    apply Set.disjoint_left.mpr
    intro a hi hj
    have p := (cellEq _ a).mp hi.2
    have q := (cellEq _ a).mp hj.2
    simp only [List.length_append,List.length_ofFn] at p q
    exact ne (List.ofFn_injective (List.append_cancel_left (p.symm.trans q)))
  unfold part prob
  rw [eq,measure_biUnion_finset dis (fun _ _ => me.inter (cylM _)),
    ENNReal.toReal_sum (fun _ _ => paired.fin _)]

theorem massSum (u : Address) (l : ℕ) :
    mass u = ∑ w : Word l, mass (u ++ List.ofFn w) := by
  simpa [mass,part] using refineSum Set.univ MeasurableSet.univ u l

def Live (E : Set Addr) (u : Address) := (E ∩ cyl u).Nonempty

-- Only prefixes that still admit BOTH possible continuations need progress.
-- Their witnesses may be different infinite words.
structure Rank (E F : Set Addr) (r : Address → ℕ) : Prop where
  drop : ∀ u, Live E u → Live F u → 0 < r u ∧
    (∀ w : Word 8, r (u ++ List.ofFn w) ≤ r u) ∧
    ∃ w : Word 8, r (u ++ List.ofFn w) < r u

theorem drift {E F : Set Addr} {r : Address → ℕ} (h : Rank E F r)
    (u : Address) (e : Live E u) (f : Live F u) :
    (∑ w : Word 8, (r (u ++ List.ofFn w) : ℝ) * mass (u ++ List.ofFn w)) +
      (1/65536) * mass u ≤ (r u : ℝ) * mass u := by
  obtain ⟨_,le,w,lt⟩ := h.drop u e f
  let v := fun i : Word 8 => u ++ List.ofFn i
  have pr : (1/65536) * mass u ≤ mass (v w) := by
    rw [show (1/65536:ℝ) = chance 8 by norm_num [chance]]
    exact digitPrice u (List.ofFn w) 8 (by rw [List.length_ofFn])
  have aux : (∑ i : Word 8, ((r (v i) : ℝ)*mass (v i) +
      (if i = w then mass (v w) else 0))) ≤ ∑ i : Word 8, (r u : ℝ)*mass (v i) := by
    apply Finset.sum_le_sum
    intro i _
    split
    · subst i
      rw [← add_one_mul]
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show r (v w)+1 ≤ r u from lt)) (positiveProb _)
    · rw [add_zero]
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast le i) (positiveProb _)
  rw [Finset.sum_add_distrib,Finset.sum_ite_eq',ite_eq_left (Finset.mem_univ _),← Finset.mul_sum,
    show (∑ i : Word 8, mass (v i)) = mass u from (massSum u 8).symm] at aux
  exact (add_le_add_right pr _).trans aux

theorem finite {E F : Set Addr} {r : Address → ℕ} (h : Rank E F r)
    (me : MeasurableSet E) (mf : MeasurableSet F) (D : ℝ) (d : 0 ≤ D)
    (j : ℕ) (u : Address)
    (base : ∀ v : Address, v.length = u.length + 8*j → part E v ≤ D * mass v) :
    (j:ℝ) * (part E u + D * part F u) ≤
      ((j:ℝ) + 65536 * r u) * D * mass u := by
  have pos : 0 ≤ mass u := positiveProb _
  induction j generalizing u with
  | zero => simp only [Nat.cast_zero,zero_mul,zero_add]; positivity
  | succ j ih =>
    have children (w : Word 8) := ih (u ++ List.ofFn w)
      (fun v hv => base v (by simp only [List.length_append,List.length_ofFn] at hv; omega)) (positiveProb _)
    have avg : part E u ≤ D * mass u := by
      rw [refineSum E me u (8*(j+1)),massSum u (8*(j+1)),Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ => base _ (by rw [List.length_append,List.length_ofFn])
    have fs : part F u ≤ mass u := mono Set.inter_subset_right
    have gap : 0 ≤ 65536 * (r u : ℝ) * D * mass u := by positivity
    push_cast
    by_cases e : Live E u
    · by_cases f : Live F u
      · have a := Finset.sum_le_sum (s:=Finset.univ) (fun w _ => children w)
        simp only [add_mul,mul_assoc] at a
        rw [← Finset.mul_sum,Finset.sum_add_distrib,← Finset.mul_sum,
          ← refineSum E me,← refineSum F mf] at a
        simp only [← mul_assoc] at a
        have b := drift h u e f
        have z := mul_le_mul_of_nonneg_left b d
        have c := mul_le_mul_of_nonneg_left fs d
        rw [Finset.sum_add_distrib] at a
        simp_rw [show ∀ x y : ℝ, 65536*x*D*y = (65536*D)*(x*y) by intros; ring] at a
        rw [← Finset.mul_sum,← Finset.mul_sum,← massSum] at a
        linarith only [a,z,c,avg]
      · have zero : part F u = 0 := by simp [part,prob,Set.not_nonempty_iff_eq_empty.mp f]
        rw [zero,mul_zero,add_zero]
        nlinarith [mul_le_mul_of_nonneg_left avg (Nat.cast_nonneg (α:=ℝ) j)]
    · have zero : part E u = 0 := by simp [part,prob,Set.not_nonempty_iff_eq_empty.mp e]
      rw [zero,zero_add]
      have s := mul_le_mul_of_nonneg_left fs d
      nlinarith [mul_le_mul_of_nonneg_left s (Nat.cast_nonneg (α:=ℝ) j)]
