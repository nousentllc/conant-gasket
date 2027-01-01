import Observe
import FilterD
import Protected
open Six Reach Mult
namespace Escape
noncomputable section

theorem walkNorm (w : List (Bool × Bool)) (x : F) : ‖walk x w‖ ≤ ‖x‖ := by
  induction w generalizing x with
  | nil => exact le_rfl
  | cons d w ih => exact (ih _).trans (concrete _ _ _)

theorem walkSub (w : List (Bool × Bool)) (x y : F) :
    walk (x-y) w = walk x w - walk y w := by
  induction w generalizing x y with
  | nil => rfl
  | cons d w ih => rw [walk,map_sub,ih]; rfl

theorem powerScale (x : F) (c : K) (n : ℕ) :
    power (c • x) n = c • power x n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [power,power,ih]
    simp only [mix,map_smul]
    apply ZeroAtInftyContinuousMap.ext
    intro i
    simp [mul_add,mul_sub]

theorem walkScale (w : List (Bool × Bool)) (x : F) (c : K) :
    walk (c • x) w = c • walk x w := by
  induction w generalizing x with
  | nil => rfl
  | cons d w ih => rw [walk,map_smul,ih]; rfl

theorem spikeScale (c : K) : spike c = c • spike 1 := by
  apply ZeroAtInftyContinuousMap.ext
  intro p
  change spike c p = c * spike 1 p
  rw [spikeAt,spikeAt]
  split <;> simp

def testWord : List (Bool × Bool) :=
  [(false,true),(false,true),(true,true),(false,true),(true,true)]
def signal := walk (power (spike 1) 3) testWord

theorem isolateAtCorner (x : F) (n i j r : ℕ) (hi : i ≤ n) (hj : j ≤ n)
    (h : ‖x‖ * dy r ≤ ‖x (i,j)‖) :
    ∃ w, List.length w = n ∧ ‖x (i,j)‖ ≤ ‖walk x w (0,0)‖ ∧
    ‖walk (power (mix (walk x w) - walk x w) (r+4)) testWord -
      (2*walk x w (0,0)) • signal‖ ≤ ‖walk x w (0,0)‖/16 := by
  obtain ⟨w,hw,ha⟩ := witness x n i j hi hj
  refine ⟨w,hw,ha,?_⟩
  have z := isolateSix (walk x w) r
    ((mul_le_mul_of_nonneg_right (walkNorm w x) (dypos _).le).trans (h.trans ha))
  rw [spikeScale,powerScale] at z
  have t := (walkNorm testWord _).trans z
  rw [walkSub,walkScale] at t
  exact t

-- A prescribed future can depend on the summand only through a finite union.
def quiet (tail : F → F) (δ : ℝ) (n : ℕ) (x : F) :=
  ∀ w, List.length w = n → ‖tail (walk x w)‖ ≤ δ
theorem mixQuiet (tail : F →L[K] F) (δ : ℝ) (n : ℕ) (x : F)
    (h : quiet tail δ (n+1) x) : quiet tail δ n (mix x) := by
  intro w hw
  have a (e f : Bool) : ‖tail (walk (op e f x) w)‖ ≤ δ :=
    h ((e,f)::w) (by simp [hw])
  have add (u v : F) : walk (u+v) w = walk u w + walk v w := by
    clear h a hw
    induction w generalizing u v with
    | nil => rfl
    | cons d w ih => rw [walk,map_add,ih]; rfl
  rw [mix,add,walkSub,walkSub,map_add,map_sub,map_sub]
  exact addBound _ _ _ (subF (subF (a _ _) (a _ _)) (a _ _)) (a _ _)

theorem powerQuiet (tail : F →L[K] F) (δ : ℝ) (n : ℕ) (x : F)
    (h : quiet tail δ n x) : ‖tail (power x n)‖ ≤ δ := by
  induction n generalizing x with
  | zero => exact h [] rfl
  | succ n ih =>
    have comm (y : F) (k : ℕ) : power (mix y) k = power y (k+1) := by
      induction k with
      | zero => rfl
      | succ k hh => exact congrArg mix hh
    rw [← comm]
    exact ih _ (mixQuiet _ _ _ _ h)

theorem extract (tail : F →L[K] F) (δ : ℝ) (n : ℕ) (x : F)
    (h : δ < ‖tail (power (mix x-x) n)‖) :
    ∃ w, (List.length w = n ∨ List.length w = n+1) ∧ δ < ‖tail (walk x w)‖ := by
  by_contra! bad
  have hh := subF (powerQuiet tail δ n (mix x) (mixQuiet tail δ n x
    (fun w hw => bad w (Or.inr hw)))) (powerQuiet tail δ n x (fun w hw => bad w (Or.inl hw)))
  have linear (m : ℕ) : power (mix x-x) m = power (mix x) m - power x m := by
    induction m with
    | zero => rfl
    | succ m ih => rw [power,ih,mixSub]; rfl
  rw [linear,map_sub] at h
  exact (not_le_of_gt h) hh
end
end Escape
