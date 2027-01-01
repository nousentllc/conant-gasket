import SilentRecord
import Survive
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample} {d : ℕ}

def sample : ℕ → List (List ℕ)
| 0 => [[]]
| n+1 => (List.range 8).flatMap fun i => (sample n).map (i :: ·)

theorem leaves (n : ℕ) : (sample n).length = 8^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sample,List.length_flatMap]
    simp [ih, List.map_const',pow_succ,Nat.mul_comm]
    omega

theorem sumSample (c : Sample) (f : ℕ → ℝ) (n i : ℕ) :
    flow c f n i = ((sample n).map (fun w => f (walk c w i))).sum := by
  induction n generalizing i with
  | zero => simp [sample,flow,walk]
  | succ n ih =>
    rw [flow,act,outputs,List.map_map,sample,List.map_flatMap]
    induction List.range 8 with
    | nil => simp
    | cons a l t =>
      rw [List.flatMap_cons,List.map_cons,List.sum_cons,List.sum_append,t,Function.comp_apply,ih,List.map_map]
      rfl

def tree (d : ℕ) (w : List ℕ) :=
  (0, Gasket.Lineage.low (Gasket.Network.grid (net d) (w.map digits) (Gasket.Grid.blank 3)))

def active (d : ℕ) (w : List ℕ) :=
  ¬Gasket.Network.silent (net d) 1 (Gasket.Network.grid (net d) (w.map digits) (Gasket.Grid.blank 3))

open Classical in
theorem census (p : Coupled d c) (n : ℕ) :
    M c n = ↑((sample n).filter (fun w => decide (active d w))).length := by
  rw [M,sumSample]
  induction sample n with
  | nil => simp
  | cons w l ih =>
    by_cases h : walk c w 0 = c.sink <;>
      simp [active,sink p,h,live] at ih ⊢ <;> rw [ih]; ring

open Classical in
theorem classMass (p : Coupled d c) (n : ℕ) (s : Bool) (z : List ℕ) :
    qty c s n (readout c s (walk c z 0)) =
      ↑((sample n).filter fun w => decide (active d w ∧
        (machine d).equivTree s (tree d w) (tree d z))).length := by
  have eq (w : List ℕ) : (machine d).equivTree s (tree d w) (tree d z) ↔
      readout c s (walk c w 0) = readout c s (walk c z 0) := treeRecord p w z s
  rw [qty,sumSample]
  induction sample n with
  | nil => simp
  | cons w l ih =>
    rw [List.map_cons,List.sum_cons,ih,List.filter_cons]
    by_cases h : walk c w 0 = c.sink
    · simp [active,sink p,h,cell,live]
    · by_cases b : readout c s (walk c w 0) = readout c s (walk c z 0) <;>
        simp [active,sink p,h,eq,b,cell,live]; ring
end Atlas
