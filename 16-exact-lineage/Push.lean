import Encode
open Real
noncomputable section
namespace Atlas

def dot (v : ℕ) (f : ℕ → ℕ) := ((List.range 367).map (fun j => amount v j * f j)).sum

def total (v : ℕ) := dot v (fun _ => 1)

theorem combineDigit (v : ℕ) (f : ℕ → List ℕ) (h : ballot v f (fun _ => 1) < 2^56) (j : ℕ) :
    amount (combine D1.spec v f) j = ballot v f (digit j) := decode (ballotMeasure v f) h j

theorem expand (l : List ℕ) (h : ∀ i ∈ l, i < 367) (x : ℕ → ℕ) :
    (l.map x).sum = ∑ j ∈ Finset.range 367, (l.map (digit j)).sum * x j := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have u := h a List.mem_cons_self
    rw [List.map_cons,List.sum_cons,ih (fun j t => h j (List.mem_cons_of_mem a t))]
    simp only [List.map_cons,List.sum_cons,add_mul,Finset.sum_add_distrib]
    simp [digit,u]

theorem linear (v : ℕ) (f : ℕ → List ℕ)
    (h : ∀ i < 367, ∀ j ∈ f i, j < 367) (x : ℕ → ℕ) :
    ballot v f x = ∑ j ∈ Finset.range 367, ballot v f (digit j) * x j := by
  unfold ballot
  have aux (l : List ℕ) (t : ∀ i ∈ l, i < 367) :
      (l.map (fun i => amount v i * ((f i).map x).sum)).sum =
        ∑ j ∈ Finset.range 367, (l.map (fun i =>
          amount v i * ((f i).map (digit j)).sum)).sum * x j := by
    induction l with
    | nil => simp
    | cons a l ih =>
      rw [List.map_cons,List.sum_cons,expand _ (h a (t _ List.mem_cons_self)),
        ih (fun i hi => t i (List.mem_cons_of_mem a hi))]
      simp only [List.map_cons,List.sum_cons,add_mul,Finset.sum_add_distrib,Finset.mul_sum,mul_assoc]
  exact aux _ (fun i hi => List.mem_range.mp hi)

abbrev rowsF := outputs D1.ordered

theorem rowTotal (v : ℕ) : ballot v rowsF (fun _ => 1) = dot v (fun _ => 8) := by
  unfold ballot dot
  congr 1

theorem stepDot (v : ℕ) (x : ℕ → ℕ) (h : ballot v rowsF (fun _ => 1) < 2^56) :
    dot (transfer v) x = ballot v rowsF x := by
  rw [linear v rowsF (fun i hi => (line D1.fit hi).1)]
  have z (j : ℕ) : amount (transfer v) j = ballot v rowsF (digit j) :=
    combineDigit v _ h j
  simp only [dot,z]
  rfl

theorem dotZero (x : ℕ → ℕ) : dot (vector 0) x = x 0 := by
  have e (i : ℕ) : amount (vector 0) i = if i=0 then 1 else 0 := by
    by_cases u : i=0
    · subst i; rfl
    rw [ite_eq_right u,vector,amount,get,Nat.shiftRight_eq_div_pow,
        Nat.div_eq_of_lt (Nat.one_lt_two_pow (by omega)),Nat.zero_and]
  change ∑ i ∈ Finset.range 367, amount (vector 0) i * x i = _
  simp [e]

-- All natural-valued terminal tests at once. No numerical integration.
theorem forwardDot (n : ℕ) (hn : n ≤ 18) (x : ℕ → ℕ) :
    (dot (vector n) x : ℝ) = flow D1.spec (fun j => (x j:ℝ)) n 0 := by
  induction n generalizing x with
  | zero => rw [dotZero]; rfl
  | succ n ih =>
    have u := ih (by omega) (fun _ => 8)
    have a : (fun _ : ℕ => ((8:ℕ):ℝ)) = fun _ => (8:ℝ)*1 := by funext; norm_num
    rw [a,scaleFlow,totalFlow] at u
    have b : ballot (vector n) rowsF (fun _ => 1) < 2^56 := by
      rw [rowTotal]
      have h : dot (vector n) (fun _ => 8) = 8 * 8^n := by exact_mod_cast u
      rw [h,pow_succ' (n:=n) (a:=8) |>.symm]
      exact lt_of_le_of_lt (Nat.pow_le_pow_right (by decide) hn) (by decide)
    rw [vector,stepDot _ _ b]
    let t := fun i => ((rowsF i).map x).sum
    have id : (fun j => (t j:ℝ)) = flow D1.spec (fun j => (x j:ℝ)) 1 := by
      funext i
      change (↑(((rowsF i).map x).sum):ℝ) = ((rowsF i).map (fun j => (x j:ℝ))).sum
      simp [Nat.cast_list_sum,Function.comp_def]
    change (↑(dot (vector n) t):ℝ) = _
    rw [ih (by omega),id,semigroup,add_comm 1]
end Atlas
