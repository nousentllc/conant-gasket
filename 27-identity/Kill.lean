import Layer
open Reach Six Escape Page
namespace Fast
noncomputable section

-- A mode is identified by the digit that preserves it.
def shape (r : Bool) (x : F) (a b : Line) :=
  ∀ n k, slice r x n k = one k * a n + inv k * b n

def move (e : Bool) (a : Line) := action e a

theorem moveShape (r e f : Bool) (x : F) (a b : Line) (s : shape r x a b) :
    shape r (pureStep e f x)
      (if along r e f then move (normal r e f) a else 0)
      (if along r e f then 0 else -(move (normal r e f) b)) := by
  intro n k
  unfold shape at s
  have act (i : ℕ) : action (along r e f) (slice r x i) k =
      action (along r e f) one k * a i + action (along r e f) inv k * b i := by
    simp only [action,s,mul_add,Finset.sum_add_distrib,Finset.sum_mul,mul_assoc]
  rw [pureStep,tensorAction]
  simp_rw [act,deltaJ,invJ]
  cases h : along r e f <;>
    simp [move,action,Finset.mul_sum,mul_left_comm]

theorem initialShape (R : ℕ) (r : Bool) (x : F) : ∃ a b, shape r (layer R r x) a b := by
  refine ⟨fun n => if R < n then slice r x n 0 + slice r x n 1 else 0,
    fun n => if R < n then -slice r x n 1 else 0,?_⟩
  intro n k
  rw [onLine,linePart]
  by_cases h : R < n <;> simp [eta,sub_eq_add_neg,h]

def has (r d : Bool) (w : Address) := ∃ q ∈ w, along r q.1 q.2 = d
def killing (w : Address) := ∀ r d, has r d w

theorem killShape (r : Bool) (w : Address) (x : F) (a b : Line) (s : shape r x a b)
    (ha : a = 0 ∨ has r false w) (hb : b = 0 ∨ has r true w) : pureWalk x w = 0 := by
  induction w generalizing x a b with
  | nil =>
    simp [has] at ha hb
    apply ZeroAtInftyContinuousMap.ext
    rintro ⟨i,j⟩
    cases r
    · have h := s j i
      simpa [ha,hb,slice,point,pureWalk] using h
    · have h := s i j
      simpa [ha,hb,slice,point,pureWalk] using h
  | cons d w ih =>
    rw [pureWalk]
    apply ih _ _ _ (moveShape _ _ _ _ _ _ s)
    · split
      · rename_i h
        rcases ha with z|⟨q,hq,eq⟩
        · left; subst a; funext i; simp [move,action]
        · rcases List.mem_cons.mp hq with z|z
          · subst q; simp [h] at eq
          · exact Or.inr ⟨q,z,eq⟩
      · exact Or.inl rfl
    · split
      · exact Or.inl rfl
      · rename_i h
        rcases hb with z|⟨q,hq,eq⟩
        · left; subst b; funext i; simp [move,action]
        · rcases List.mem_cons.mp hq with z|z
          · subst q; contradiction
          · exact Or.inr ⟨q,z,eq⟩

theorem pureAdd (w : Address) (x y : F) : pureWalk (x+y) w = pureWalk x w + pureWalk y w := by
  induction w generalizing x y with
  | nil => rfl
  | cons d w ih => rw [pureWalk,map_add,ih]; rfl

theorem killed (R : ℕ) (x : F) (w : Address) (hw : killing w) :
    pureWalk (initial R x) w = 0 := by
  have H (r : Bool) : pureWalk (layer R r x) w = 0 := by
    obtain ⟨a,b,s⟩ := initialShape R r x
    exact killShape r w _ a b s (Or.inr (hw _ _)) (Or.inr (hw _ _))
  rw [initial,pureAdd,H,H,add_zero]

theorem afterKill {R : ℕ} {x : F} {M : ℝ} (hR : 5 ≤ R) (p : 0 ≤ M)
    (l : light R x M) (core : ∀ i, rad i ≤ R → ‖x i‖ ≤ M)
    (w : Address) (hw : killing w) :
    ‖walk x w‖ ≤ 2^w.length*M := by
  have z := propagation w x (initial R x) M p (envInitial p l) (residualNorm hR p l core)
  rwa [killed R x w hw,sub_zero] at z

theorem shortBound {R : ℕ} {x : F} {M : ℝ} (hR : 5 ≤ R) (p : 0 ≤ M)
    (l : light R x M) (core : ∀ i, rad i ≤ R → ‖x i‖ ≤ M)
    (w : Address) (hw : killing w) (len : w.length ≤ 4) :
    ‖walk x w‖ ≤ 16*M := by
  apply (afterKill hR p l core w hw).trans
  exact (raiseEnv _ 4 len _ p).trans (by norm_num)
end
end Fast
