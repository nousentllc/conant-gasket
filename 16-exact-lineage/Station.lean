import Survive
open Real Filter Topology
noncomputable section
namespace Atlas
open Lineage.Reverse
variable {c : Sample}
def weight (i : ℕ) : ℕ := weights[i]!
def target (s : Bool) (j : ℕ) : ℕ := (if s then grouped else weights)[j]!
def avg (f : ℕ → ℝ) : ℝ := ((List.range 20).map (fun i => (weight i:ℝ)*f i)).sum
def rows (i : ℕ) := outputs D2.spec.types i
def one (j i : ℕ) : ℕ := if i=j then 1 else 0
def pushOne (j : ℕ) := ((List.range 20).map (fun i =>
  weight i * ((rows i).map (one j)).sum)).sum
def projOne (s : Bool) (j : ℕ) := ((List.range 20).map (fun i =>
  weight i * one j (readout D2.spec s i))).sum

set_option maxHeartbeats 3000000
theorem invariantData : (∀ j : Fin 20, pushOne j.val = 8*weight j.val) ∧
    (∀ s : Bool, ∀ j : Fin (if s then 5 else 20), projOne s j.val = target s j.val) ∧
    (∀ i : Fin 20, H D2.spec i.val = 1) ∧ ((List.range 20).map weight).sum = 28 := by
  decide +kernel

theorem avgMono {f g : ℕ → ℝ} (h : ∀ i < 20, f i ≤ g i) : avg f ≤ avg g :=
  List.sum_le_sum (fun _ hi => mul_le_mul_of_nonneg_left (h _ (List.mem_range.mp hi)) (Nat.cast_nonneg _))

theorem scaleAvg (a : ℝ) (f : ℕ → ℝ) : avg (fun i => a*f i) = a*avg f := by
  unfold avg
  induction List.range 20 with
  | nil => simp
  | cons x l ih => simp only [List.map_cons,List.sum_cons,ih]; ring

theorem actExpand (f : ℕ → ℝ) (i : ℕ) (hi : i < 20) :
    act D2.spec f i = ∑ j ∈ Finset.range 20, (↑(((rows i).map (one j)).sum):ℝ)*f j := by
  have h (k : ℕ) (a : k ∈ rows i) : k < 20 := (line D2.fit hi).1 k a
  change ((rows i).map f).sum = _
  generalize rows i = l at *
  induction l with
  | nil => simp
  | cons x l ih =>
    have t := h x List.mem_cons_self
    rw [List.map_cons,List.sum_cons,ih (fun k hk => h k (List.mem_cons_of_mem x hk))]
    simp only [List.map_cons,List.sum_cons,Nat.cast_add,add_mul,Finset.sum_add_distrib]
    simp [one,t]

theorem fixed (f : ℕ → ℝ) : avg (act D2.spec f) = 8*avg f := by
  have h (l : List ℕ) (u : ∀ i ∈ l, i < 20) :
      (l.map fun i => (weight i:ℝ)*act D2.spec f i).sum =
      ∑ j ∈ Finset.range 20, (↑((l.map fun i =>
        weight i * ((rows i).map (one j)).sum).sum):ℝ)*f j := by
    induction l with
    | nil => simp
    | cons x l ih =>
      rw [List.map_cons,List.sum_cons,actExpand f _ (u x List.mem_cons_self),
        ih (fun i hi => u i (List.mem_cons_of_mem x hi))]
      simp only [List.map_cons,List.sum_cons,Nat.cast_add,Nat.cast_mul,
        add_mul,Finset.sum_add_distrib,Finset.mul_sum,mul_assoc]
  unfold avg
  rw [h _ (fun i hi => List.mem_range.mp hi)]
  change ∑ j ∈ Finset.range 20, (↑(pushOne j):ℝ)*f j = _
  have z : ∀ j ∈ Finset.range 20, (↑(pushOne j):ℝ)*f j = 8*((weight j:ℝ)*f j) := by
    intro j hj
    rw [invariantData.1 ⟨j,Finset.mem_range.mp hj⟩,Nat.cast_mul,Nat.cast_ofNat,mul_assoc]
  rw [Finset.sum_congr rfl z,← Finset.mul_sum]
  congr 1

theorem meanStep (f : ℕ → ℝ) (n : ℕ) :
    avg (flow D2.spec f n) = 8^n * avg f := by
  induction n with
  | zero => simp [flow]
  | succ n ih => rw [flow,fixed,ih,pow_succ',mul_assoc]

theorem baseMean : avg (test D2.spec) = 28 := by
  have h (i : ℕ) (u : i ∈ List.range 20) : (weight i:ℝ) * test D2.spec i = (weight i:ℝ) := by
    have e : H D2.spec i = 1 := invariantData.2.2.1 ⟨i,List.mem_range.mp u⟩
    simp [test,e]
  unfold avg
  rw [List.map_congr_left h]
  have a := congrArg (Nat.cast : ℕ → ℝ) invariantData.2.2.2
  simpa [Nat.cast_list_sum,Function.comp_def] using a

theorem meanBox {f : ℕ → ℝ} {a b : ℝ} {t : ℕ} (h : box D2.spec f t a b) :
    a ≤ avg f/28 ∧ avg f/28 ≤ b := by
  have l := avgMono (f:=fun i => a * flow D2.spec (test D2.spec) t i)
    (g:=flow D2.spec f t) (fun i hi => (h i hi).1)
  have r := avgMono (g:=fun i => b * flow D2.spec (test D2.spec) t i)
    (f:=flow D2.spec f t) (fun i hi => (h i hi).2)
  rw [scaleAvg,meanStep,meanStep,baseMean] at l r
  have u : (0:ℝ) < 8^t := by positivity
  rw [le_div_iff₀ (by norm_num),div_le_iff₀ (by norm_num)]
  constructor
  · exact le_of_mul_le_mul_left (by linarith only [l]) u
  · exact le_of_mul_le_mul_left (by linarith only [r]) u

theorem meanCoeff {f : ℕ → ℝ} {a b : ℝ} (g : Good D2.spec f) (h : box D2.spec f 0 a b) :
    coeff D2.spec f = avg f/28 := by
  have l := (tendsto_pow_atTop_nhds_zero_of_lt_one bpos.le bsmall).const_mul (2*(b-a))
  rw [mul_zero] at l
  apply sub_eq_zero.mp
  apply abs_nonpos_iff.mp
  apply ge_of_tendsto l
  apply Eventually.of_forall
  intro n
  obtain ⟨x,y,t,u⟩ := envelope reverseReady h g n
  have w := meanBox t
  have z := capture reverseReady t
  rw [abs_le]
  constructor <;> linarith only [w.1,w.2,z.1,z.2,u]

theorem liveMean : avg (live D2.spec) = 28 := by
  rw [← baseMean]
  have e (i : ℕ) (hi : i < 20) : live D2.spec i = test D2.spec i := by
    have z : H D2.spec i = 1 := invariantData.2.2.1 ⟨i,hi⟩
    have u : i ≠ D2.spec.sink := Nat.ne_of_lt hi
    simp [test,z,live,u]
  exact le_antisymm (avgMono (fun i h => (e i h).le)) (avgMono (fun i h => (e i h).ge))

theorem reverseLaw (s : Bool) (j : ℕ) (h : j < bins D2.spec s) :
    limitLaw D2.spec s j = (target s j:ℝ)/28 := by
  have a : projOne s j = target s j := invariantData.2.1 s ⟨j,by cases s <;> exact h⟩
  have b : avg (cell D2.spec s j) = (projOne s j:ℝ) := by
    unfold avg projOne
    rw [Nat.cast_list_sum,List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro i hi
    have u : i ≠ D2.spec.sink := Nat.ne_of_lt (List.mem_range.mp hi)
    simp [cell,live,u,one]
  rw [limitLaw,meanCoeff (cellGood _ _ _) (cellBox reverseReady s j),
    meanCoeff (liveGood _) (liveBox reverseReady),liveMean,b,a]
  norm_num
end Atlas
