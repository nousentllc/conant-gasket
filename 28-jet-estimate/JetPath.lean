import JetTransport
import JetMatrix
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

-- Both computations take the latest digit first, as does Fast.model.
def runVec (r : Bool) (v : Vec) : Address → Vec
  | [] => v
  | d::w => advance r d.1 (runVec r v w)

def rawRun (r : Bool) (v : Vec) : Address → Vec
  | [] => v
  | d::w => act (digit r d.1) (rawRun r v w)

theorem normalized (r : Bool) (v : Vec) (w : Address) :
    runVec r v w = fun i => rawRun r v w i / 2^w.length := by
  induction w with
  | nil => funext i; simp [runVec,rawRun]
  | cons d w ih =>
    funext i
    rw [runVec,ih,advance,rawRun,List.length_cons,pow_succ,← div_div]
    simp only [act,Finset.sum_div,← mul_div_assoc]

theorem pathRead (r : Bool) (v : Vec) (i : I) :
    runVec r v (path i).reverse (slot i) = observed r v i := by
  rw [normalized,observed,List.length_reverse]
  have l : (path i).length = count i+1 := by simp [path]
  rw [l]
  fin_cases i <;> rfl

theorem aligned (i : I) : ∀ d ∈ (path i).reverse, d.2 = d.1 := by
  intro d hd
  rw [List.mem_reverse,path,List.mem_append] at hd
  rcases hd with h|h
  · rw [(List.mem_replicate.mp h).2]
  · rw [List.mem_singleton.mp h]

theorem qAgain (u : Line) (i : ℕ) : Q (Q u) i = Q u i := by
  have z : Q u 1 = 0 := by simp [Q]
  rw [Q,z,mul_zero,add_zero]
  split
  · rename_i h; simp [Q,h]
  · rfl

theorem evolve {R : ℕ} (hR : 26 ≤ R) (x : F) (r : Bool) (w : Address)
    (align : ∀ d ∈ w, d.2 = d.1) (len : w.length ≤ 4)
    (q : ℕ) (start : R ≤ q+w.length) :
    let M := cap R x
    let v := runVec r (vecAt R x r (q+w.length)) w
    let z := pureWalk (initial R x) w.reverse
    envelope z (2^w.length*M) ∧ tracks q w.length M r z v ∧
    ∃ u : Line, fits w.length u v ∧
      ∀ k, k+w.length ≤ 7 → ‖model R x r w (q+1) k - u k‖ ≤ M/1024 := by
  have p := (least R x).1
  induction w generalizing q with
  | nil =>
    simp only [List.length_nil,add_zero,List.reverse_nil,pureWalk,runVec,pow_zero,one_mul]
    refine ⟨envInitial p (least R x).2,seed hR start x r, Q (slice r x (q+1)),?_,?_⟩
    · intro i hi
      rw [qAgain,vecAt,ite_eq_left (show i.val < 6 by omega)]
    · intro k _
      rw [model,sub_self,norm_zero]
      exact div_nonneg p (by norm_num)
  | cons d w ih =>
    obtain ⟨e,f⟩ := d
    have eq : f=e := align (e,f) (by simp)
    subst f
    simp only [List.length_cons] at len start
    obtain ⟨env,tr,u,fit,cl⟩ := ih (fun d hd => align d (List.mem_cons_of_mem _ hd))
      (by omega) (q+1) (by omega)
    simp only [List.length_cons,List.reverse_cons,(snoc _ _ _).2,runVec,
      show q+(w.length+1)=q+1+w.length by omega]
    refine ⟨?_,trackNext p tr env (by omega) e,
      nextLine r e u (runVec r (vecAt R x r (q+1+w.length)) w),fitsNext fit r e,?_⟩
    · rw [pow_succ',mul_assoc]
      exact envTensor _ _ _ _ (mul_nonneg (by positivity) p) env
    · intro k hk
      rw [model,nextLine,show along r e e = e by simp [along]]
      apply nearby
      · exact bdiff (J e) (k:=k) (div_nonneg p (by norm_num : (0:ℝ) ≤ 1024))
          (fun i hi => cl i (by omega))
      · exact closeNext p tr env (by omega) (by omega) e k (by omega)
end
end Jet
