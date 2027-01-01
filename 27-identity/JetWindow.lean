import High
import Words
open Reach Six Escape Page
namespace Fast
noncomputable section

def vecAt (R : ℕ) (x : F) (r : Bool) (n : ℕ) (j : I) : K :=
  let u := slice r x n
  if j.val < 6 then Q (slice r x (n+1)) (j.val+2)
  else if R < n then (2:K)^n * (if j.val = 6 then u 0 + u 1 else -u 1)
  else 0

def path (i : I) : Address :=
  let e := Six.first i
  List.replicate (count i) (e,e) ++ [(!e,!e)]

theorem pathFacts (i : I) :
    killing (path i) ∧ (path i).length ≤ 4 ∧ (slot i).val + 2 ≤ 3 := by
  have len : 1 ≤ count i ∧ count i ≤ 3 ∧ (slot i).val ≤ 1 := by
    fin_cases i <;> decide
  refine ⟨?_,by simp only [path,List.length_append,List.length_replicate,List.length_cons,
    List.length_nil]; omega,by omega⟩
  intro r d
  by_cases h : d = Six.first i
  · exact ⟨(d,d),List.mem_append.mpr (Or.inl (List.mem_replicate.mpr
      ⟨by omega,by rw [h]⟩)),by simp [along]⟩
  · have g : d = !Six.first i := by cases d <;> cases e : Six.first i <;> simp_all
    exact ⟨(d,d),List.mem_append.mpr (Or.inr (by simp [g])),by simp [along]⟩

def reading (R : ℕ) (x : F) (r : Bool) (n : ℕ) (i : I) :=
  Q (model R x r (path i).reverse (n+1-(path i).length)) ((slot i).val+2)

-- Local error only. There are eight entries per line, uniformly over
-- both directions and every level. The last two inputs omit core lines.
def MatchAt (R : ℕ) (x : F) :=
  ∀ r n, R ≤ n → ∀ i : I,
    ‖observed r (vecAt R x r n) i - reading R x r n i‖ < cap R x / 2

theorem shortJets {R : ℕ} {x : F} {a : Grid} (hR : 26 ≤ R) (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) (close : MatchAt R x) (fail : ¬SignalAt R x)
    (r : Bool) (n : ℕ) (hn : R ≤ n) (j : I) :
    ‖vecAt R x r n j‖ < if j.val < 6 then cap R x else cap R x/4 := by
  let v := vecAt R x r n
  have obs (i : I) : ‖observed r v i‖ < cap R x/2 := by
    have low : ‖reading R x r n i‖ < cap R x/2 := by
      by_contra! h
      obtain ⟨hw,len,k⟩ := pathFacts i
      apply fail
      apply modelSignal (by omega) top bad
      refine ⟨path i,hw,len,r,n+1-(path i).length,(slot i).val+2,by omega,by omega,?_,?_⟩
      · cases r <;> simp [edge] <;> omega
      · unfold reading at h; linarith
    have t := (Padic.nonarchimedean _ _).trans_lt (max_lt (close r n hn i) low)
    rwa [sub_add_cancel] at t
  obtain ⟨i,_,hi⟩ := Finset.exists_max_image Finset.univ (fun i => ‖observed r v i‖)
    Finset.univ_nonempty
  have t := finiteLower r v _ (norm_nonneg _) (fun j => hi j (Finset.mem_univ _)) j
  apply t.trans_lt
  split <;> linarith [obs i]

theorem fastSmall {R : ℕ} {x : F} {r : Bool} {n : ℕ} (hn : R < n)
    (h : ∀ j, ‖vecAt R x r n j‖ < if j.val < 6 then cap R x else cap R x/4) :
    ∀ k < 2, ‖slice r x n k‖ / 2^n < cap R x/4 := by
  have u : ‖(2:K)^n * (slice r x n 0 + slice r x n 1)‖ < cap R x/4 := by
    simpa [vecAt,hn] using h 6
  have v : ‖(2:K)^n * (-slice r x n 1)‖ < cap R x/4 := by
    simpa [vecAt,hn] using h 7
  have t := (Padic.nonarchimedean _ _).trans_lt (max_lt u v)
  rw [← mul_add,add_neg_cancel_right] at t
  rw [mul_neg,norm_neg] at v
  intro k hk
  have m : ‖(2:K)^n * slice r x n k‖ < cap R x/4 := by interval_cases k <;> assumption
  rwa [norm_mul,norm_pow,normTwo,one_div,inv_pow,mul_comm,← div_eq_mul_inv] at m

theorem fromJets {R : ℕ} {x : F} {a : Grid} (hR : 26 ≤ R) (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) (close : MatchAt R x) : SignalAt R x := by
  by_contra fail
  have p := (norm_nonneg _).trans_lt (sharp bad)
  have small := shortJets hR top bad close fail
  have sm (r : Bool) (n : ℕ) (hn : R < n) :=
    fastSmall hn (small r n hn.le)
  obtain ⟨b,hb,u,env⟩ := strictEnv (by positivity : 0 < cap R x/4) sm
  obtain ⟨r,n,k,hn,hk,eq⟩ := attained (by omega) p
  unfold weight at eq
  split at eq
  · have t := sm r n hn k (by assumption)
    linarith
  · rename_i ge
    by_cases h : k < 8
    · let j : I := ⟨k-2,by omega⟩
      have hj : j.val < 6 := by unfold j; simp; omega
      have low := small r (n-1) (by omega) j
      have kn : j.val+2 = k := by unfold j; simp; omega
      simp only [vecAt,hj,↓reduceIte,kn,show n-1+1 = n by omega] at low
      exact (ne_of_lt low) eq
    apply fail
    apply highSignal (by omega) top bad hb u env r (n-2) (k-2) (by omega) (by omega)
    · unfold edge at *; omega
    · rwa [show n-2+2=n by omega,show k-2+2=k by omega]

def JetEstimate (R : ℕ) := ∀ v : Address, ∀ a, topAt R (walk blank v) a →
    ¬light R (walk blank v) ‖walk blank v a‖ → MatchAt R (walk blank v)

theorem jetReduction (est : ∃ R ≥ 26, JetEstimate R) : ∃ R ≥ 22, Signals R := by
  obtain ⟨R,hR,h⟩ := est
  exact ⟨R,by omega,fun v a t b => fromJets hR t b (h v a t b)⟩
end
end Fast
