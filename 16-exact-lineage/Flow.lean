import Mono
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample} {i t : ℕ} {f g : ℕ → ℝ}

def act (c : Sample) (f : ℕ → ℝ) (i : ℕ) : ℝ := ((outputs c.types i).map f).sum
def flow (c : Sample) (f : ℕ → ℝ) : ℕ → ℕ → ℝ
| 0 => f
| n+1 => act c (flow c f n)
def test (c : Sample) (i : ℕ) : ℝ := H c i
def U (c : Sample) := flow c (test c)
def L (c : Sample) : ℝ := c.low / 100000000000
def R (c : Sample) : ℝ := c.high / 100000000000
def Below (c : Sample) (f g : ℕ → ℝ) := ∀ i < c.types.width, f i ≤ g i
def Good (c : Sample) (f : ℕ → ℝ) := ∀ i < c.types.width, 0 ≤ f i ∧ (i = c.sink → f i = 0)

theorem scaleAct (a : ℝ) (c : Sample) (f : ℕ → ℝ) (i : ℕ) :
    act c (fun k => a * f k) i = a * act c f i := by
  unfold act
  induction outputs c.types i with
  | nil => simp
  | cons x l ih => simp only [List.map_cons,List.sum_cons,ih,mul_add]

theorem subAct (c : Sample) (f g : ℕ → ℝ) (i : ℕ) :
    act c (fun k => f k - g k) i = act c f i - act c g i := by
  unfold act
  induction outputs c.types i with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih]; ring

theorem scaleFlow (a : ℝ) (c : Sample) (f : ℕ → ℝ) (t i : ℕ) :
    flow c (fun k => a * f k) t i = a * flow c f t i := by
  induction t generalizing i with
  | zero => rfl
  | succ t ih => rw [flow,funext ih,scaleAct,flow]

theorem subFlow (c : Sample) (f g : ℕ → ℝ) (t i : ℕ) :
    flow c (fun k => f k - g k) t i = flow c f t i - flow c g t i := by
  induction t generalizing i with
  | zero => rfl
  | succ t ih => rw [flow,funext ih,subAct,flow,flow]

theorem semigroup (c : Sample) (f : ℕ → ℝ) (t k : ℕ) :
    flow c (flow c f t) k = flow c f (t+k) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [flow,ih,Nat.add_succ,flow]

theorem positiveAct (p : witness c = true) (h : Good c f) : Good c (act c f) := by
  intro i hi
  have a := line p hi
  constructor
  · exact List.sum_nonneg (by intro x hx; obtain ⟨j,u,rfl⟩ := List.mem_map.mp hx; exact (h j (a.1 j u)).1)
  · intro e
    unfold act
    apply List.sum_eq_zero
    intro x hx
    obtain ⟨j,u,rfl⟩ := List.mem_map.mp hx
    exact (h j (a.1 j u)).2 (((a.2.1 e).1 j u).trans e)

theorem positiveFlow (p : witness c = true) (h : Good c f) (k : ℕ) :
    Good c (flow c f k) := by
  induction k with
  | zero => exact h
  | succ k ih => exact positiveAct p ih

theorem minor (p : witness c = true) (h : Good c f) (hi : i < c.types.width)
    (a k : ℕ) : f (flight c.types a k i) ≤ flow c f k i := by
  induction k generalizing f with
  | zero => exact le_rfl
  | succ k ih =>
    rw [flight,show k+1 = 1+k by omega,← semigroup]
    apply le_trans _ (ih (positiveAct p h))
    unfold act
    apply List.single_le_sum
    · intro x hx
      obtain ⟨j,u,rfl⟩ := List.mem_map.mp hx
      exact (h _ ((line p (inside p hi a k)).1 j u)).1
    · exact List.mem_map.mpr ⟨_,member _ _ _ (Nat.lt_of_le_of_lt Nat.and_le_right
        (by decide : 2^3-1 < (8:Nat))),rfl⟩

theorem testGood (p : witness c = true) : Good c (test c) := by
  intro i hi
  exact ⟨Nat.cast_nonneg _,fun e => by simp [test,((line p hi).2.1 e).2.2]⟩

theorem testPos (p : witness c = true) (hi : admissible c i) : 0 < test c i :=
  Nat.cast_pos.mpr ((line p hi.1).2.2 hi.2).2.2.1

theorem testBounds (p : witness c = true) {i : ℕ} (hi : admissible c i) :
    L c * test c i ≤ act c (test c) i ∧ act c (test c) i ≤ R c * test c i := by
  have ⟨_,_,_,l,r⟩ := (line p hi.1).2.2 hi.2
  have eq : act c (test c) i = ↑(((outputs c.types i).map (H c)).sum) := by
    unfold act test; simp [Nat.cast_list_sum,Function.comp_def]
  rw [eq,L,R,test,div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by norm_num),le_div_iff₀ (by norm_num),
    mul_comm _ (100000000000:ℝ)]
  constructor
  · exact_mod_cast l
  · exact_mod_cast r
end Atlas
