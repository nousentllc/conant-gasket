import WideCore

/-!
# Lines far from the origin

A line `n ≥ 12` of a state moves one place down at every level, and modulo 8 it changes by an odd factor
times the operator `J` of the digit along the line.  Either the sum of its entries from index 2 on is odd,
and then it arrives; or its last odd entry comes down to index 3, and then one of two words of three digits
halves it into a line of the first kind.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide

def jact (q d : ℕ) (s : ℕ → ZMod 8) (k : ℕ) : ZMod 8 := ∑ i ∈ Finset.range (k+2), Jm q d k i * s i
def Sup (M : ℕ) (s : ℕ → ZMod 8) := ∀ k, M ≤ k → s k = 0
def sg (M : ℕ) (s : ℕ → ZMod 8) : ZMod 8 := ∑ k ∈ Finset.Ico 2 M, s k

theorem jactLin (q d : ℕ) (s t : ℕ → ZMod 8) (a : ZMod 8) : jact q d (fun k => s k + a*t k) = fun k => jact q d s k + a*jact q d t k := by
  funext k
  unfold jact
  rw [Finset.mul_sum,← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring
theorem jactWide (q d M : ℕ) (s : ℕ → ZMod 8) (h : Sup M s) (k : ℕ) : jact q d s k = ∑ i ∈ Finset.range M, Jm q d k i * s i :=
  widen M (k+2) _ (fun i hi => by rw [h i hi,mul_zero]) (fun i hi => by rw [jBand _ _ _ _ (by omega),zero_mul])
theorem jactSup (q d M : ℕ) (hM : 5 ≤ M) (s : ℕ → ZMod 8) (h : Sup M s) : Sup M (jact q d s) := by
  intro k hk
  rw [jactWide q d M s h]
  refine Finset.sum_eq_zero fun i hi => ?_
  have := Finset.mem_range.mp hi
  rw [jHigh q d k i (by omega) (by omega),zero_mul]
/-- At a place with index at least 5 only the next entry counts. -/
theorem jactFar (q d : ℕ) (s : ℕ → ZMod 8) (k : ℕ) (hk : 5 ≤ k) : jact q d s k = Jm q d k (k+1) * s (k+1) := by
  rw [jact,Finset.sum_range_succ,Finset.sum_eq_zero,zero_add]
  intro i hi
  have := Finset.mem_range.mp hi
  rw [jHigh q d k i hk (by omega),zero_mul]

theorem sigma (q d M : ℕ) (s : ℕ → ZMod 8) (h : Sup M s) : 4*sg M (jact q d s) = 4*sg M s := by
  have e : sg M (jact q d s) = ∑ i ∈ Finset.range M, (∑ k ∈ Finset.Ico 2 M, Jm q d k i) * s i := by
    unfold sg
    rw [Finset.sum_congr rfl fun k _ => jactWide q d M s h k,Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => (Finset.sum_mul _ _ _).symm
  rw [e,Finset.mul_sum]
  have t : ∀ i ∈ Finset.range M, 4*((∑ k ∈ Finset.Ico 2 M, Jm q d k i) * s i) = if 2 ≤ i then 4*s i else 0 := by
    intro i hi
    rw [← mul_assoc,colJ q d M i (Finset.mem_range.mp hi)]
    split <;> ring
  rw [Finset.sum_congr rfl t]
  have sub : Finset.Ico 2 M ⊆ Finset.range M := fun x hx => Finset.mem_range.mpr (Finset.mem_Ico.mp hx).2
  rw [← Finset.sum_subset sub fun x hx no => ite_eq_right fun g =>
    no (Finset.mem_Ico.mpr ⟨g,Finset.mem_range.mp hx⟩),sg,Finset.mul_sum]
  exact Finset.sum_congr rfl fun i hi => ite_eq_left (Finset.mem_Ico.mp hi).1

theorem oddDown (q d m : ℕ) (hm : 4 ≤ m) (s : ℕ → ZMod 8) (h : 4*s m ≠ 0) (z : ∀ k, m < k → 4*s k = 0) :
    4*jact q d s (m-1) ≠ 0 ∧ ∀ k, m-1 < k → 4*jact q d s k = 0 := by
  have at' (k : ℕ) (hk : 3 ≤ k) : 4*jact q d s k = 4*s (k+1) := by
    rw [jact,Finset.mul_sum,Finset.sum_range_succ,Finset.sum_eq_zero,zero_add,← mul_assoc,jPar q d k _ (by omega),
      ite_eq_left (Or.inl rfl)]
    intro i hi
    have := Finset.mem_range.mp hi
    rw [← mul_assoc,jPar q d k i (by omega),ite_eq_right (by omega),zero_mul]
  constructor
  · rw [at' _ (by omega),show m-1+1 = m by omega]; exact h
  · intro k hk
    rw [at' _ (by omega)]; exact z _ (by omega)

/-! ### The seven cases -/
def act5 (q : ZMod 8) (d : ℕ) (s : List (ZMod 8)) : List (ZMod 8) :=
  (List.range 5).map fun k => ((List.range 5).map fun i => j8 q d k i * s.getD i 0).sum
def run5 (q : ZMod 8) : List ℕ → List (ZMod 8) → List (ZMod 8)
  | [],s => s
  | d::w,s => run5 q w (act5 q d s)
def bits (c : Fin 2 × Fin 2 × Fin 2 × Fin 2) : List (ZMod 8) := [(c.1.val:ℕ),(c.2.1.val:ℕ),(c.2.2.1.val:ℕ),(c.2.2.2.val:ℕ),0]
def choice (c : Fin 2 × Fin 2 × Fin 2 × Fin 2) (one : Bool) : List ℕ :=
  match c,one with
  | (0,0,1,1),true => [0,2,1] | (1,0,1,1),true => [0,2,1]
  | (0,1,0,0),true => [2,0,1] | (1,1,0,0),true => [3,0,1]
  | (1,0,0,0),true => [0,0,0] | (1,0,0,0),false => [2,0,1]
  | (0,1,1,1),true => [0,0,0] | (1,1,1,1),true => [0,0,0]
  | (0,1,1,1),false => [1,0,1] | (1,1,1,1),false => [1,0,1]
  | _,_ => [0,0,1]
theorem seven : ∀ q : Fin 8, ∀ c : Fin 2 × Fin 2 × Fin 2 × Fin 2, c ≠ (0,0,0,0) → (c.2.2.1 = c.2.2.2) →
    (∀ b : Bool, (∀ k : Fin 5, 4*(run5 (q.val:ℕ) (choice c b) (bits c)).getD k 0 = 0) ∧ (choice c b).length = 3 ∧ ∀ d ∈ choice c b, d < 4) ∧
    2*(((run5 (q.val:ℕ) (choice c true) (bits c)).drop 2).sum) = 2*(((run5 (q.val:ℕ) (choice c false) (bits c)).drop 2).sum) + 4 := by
  decide +kernel

/-- Digits along the line. -/
def jrun (q : ℕ) : List ℕ → (ℕ → ZMod 8) → ℕ → ZMod 8
  | [],s => s
  | d::w,s => jrun q w (jact q d s)
theorem jrunSup (q M : ℕ) (hM : 5 ≤ M) (w : List ℕ) (s : ℕ → ZMod 8) (h : Sup M s) : Sup M (jrun q w s) := by
  induction w generalizing s with
  | nil => exact h
  | cons d w ih => exact ih _ (jactSup q d M hM s h)
theorem jrunLin (q : ℕ) (w : List ℕ) (s t : ℕ → ZMod 8) (a : ZMod 8) :
    jrun q w (fun k => s k + a*t k) = fun k => jrun q w s k + a*jrun q w t k := by
  induction w generalizing s t with
  | nil => rfl
  | cons d w ih => rw [jrun,jactLin,ih]; rfl
theorem jrunSigma (q M : ℕ) (hM : 5 ≤ M) (w : List ℕ) (s : ℕ → ZMod 8) (h : Sup M s) : 4*sg M (jrun q w s) = 4*sg M s := by
  induction w generalizing s with
  | nil => rfl
  | cons d w ih => rw [jrun,ih _ (jactSup q d M hM s h),sigma q d M s h]

theorem jrunFive (q : ℕ) (w : List ℕ) (hw : ∀ d ∈ w, d < 4) (s : ℕ → ZMod 8) (l : List (ZMod 8)) (hs : Sup 5 s)
    (e : ∀ k < 5, s k = l.getD k 0) : ∀ k < 5, jrun q w s k = (run5 (q:ZMod 8) w l).getD k 0 := by
  induction w generalizing s l with
  | nil => exact e
  | cons d w ih =>
    apply ih (fun x hx => hw x (by simp [hx])) _ _ (jactSup q d 5 le_rfl s hs)
    intro k hk
    rw [jactWide q d 5 s hs,act5,List.getD_eq_getElem _ _ (by simpa using hk),List.getElem_map,List.getElem_range]
    rw [← List.sum_toFinset _ List.nodup_range,List.toFinset_range]
    apply Finset.sum_congr rfl
    intro i hi
    have hi := Finset.mem_range.mp hi
    rw [jForm q d k i (hw d (by simp)) hk hi,e i hi]

theorem halve (q M : ℕ) (hM : 5 ≤ M) (s : ℕ → ZMod 8) (h : Sup M s) (m : ℕ) (hm : m ≤ 3) (o : 4*s m ≠ 0)
    (z : ∀ k, m < k → 4*s k = 0) (ev : 4*sg M s = 0) :
    ∃ w : List ℕ, w.length = 3 ∧ (∀ d ∈ w, d < 4) ∧ (∀ k, 4*jrun q w s k = 0) ∧ 2*sg M (jrun q w s) = 4 := by
  have key : ∀ x : ZMod 8, x = (if 4*x = 0 then 0 else 1) + 2*(if x = 2 ∨ x = 3 then 1 else if x = 4 ∨ x = 5 then 2 else if x = 6 ∨ x = 7 then 3 else 0) := by decide
  let t : ℕ → ZMod 8 := fun k => if s k = 2 ∨ s k = 3 then 1 else if s k = 4 ∨ s k = 5 then 2 else if s k = 6 ∨ s k = 7 then 3 else 0
  let χ : ℕ → ZMod 8 := fun k => if 4*s k = 0 then 0 else 1
  have hs : s = fun k => χ k + 2*t k := funext fun k => key (s k)
  have χs : ∀ k, 4 ≤ k → χ k = 0 := fun k hk => ite_eq_left (z k (by omega))
  have χ5 : Sup 5 χ := fun k hk => χs k (by omega)
  have ts : Sup M t := fun k hk => by simp only [t,h k hk]; decide
  let c : Fin 2 × Fin 2 × Fin 2 × Fin 2 := (if 4*s 0 = 0 then 0 else 1,if 4*s 1 = 0 then 0 else 1,if 4*s 2 = 0 then 0 else 1,if 4*s 3 = 0 then 0 else 1)
  have bit (k : ℕ) : χ k = (((if 4*s k = 0 then 0 else 1 : Fin 2).val : ℕ) : ZMod 8) := by
    simp only [χ]; split <;> simp
  have e : ∀ k < 5, χ k = (bits c).getD k 0 := by
    intro k hk
    interval_cases k
    · exact bit 0
    · exact bit 1
    · exact bit 2
    · exact bit 3
    · exact χs 4 le_rfl
  have ne : c ≠ (0,0,0,0) := by
    intro g
    have g0 := congrArg Prod.fst g
    have g1 := congrArg (fun x => x.2.1) g
    have g2 := congrArg (fun x => x.2.2.1) g
    have g3 := congrArg (fun x => x.2.2.2) g
    simp only [c] at g0 g1 g2 g3
    have u (x : ZMod 8) (hx : (if 4*x = 0 then (0:Fin 2) else 1) = 0) : 4*x = 0 := by
      by_contra n; rw [ite_eq_right n] at hx; exact absurd hx (by decide)
    have := u _ g0; have := u _ g1; have := u _ g2; have := u _ g3
    interval_cases m <;> exact o (by assumption)
  have σ : ∀ r : ℕ → ZMod 8, sg M (fun k => χ k + 2*r k) = sg M χ + 2*sg M r := fun r => by
    unfold sg; rw [Finset.sum_add_distrib,Finset.mul_sum]
  have short (r : ℕ → ZMod 8) (hr : Sup 5 r) : sg M r = r 2 + r 3 + r 4 := by
    unfold sg
    rw [← Finset.sum_subset (Finset.Ico_subset_Ico_right hM) fun x hx no => hr x (by
      have := Finset.mem_Ico.mp hx
      by_contra g
      exact no (Finset.mem_Ico.mpr ⟨this.1,by omega⟩))]
    simp [Finset.sum_Ico_succ_top]
  have even : 4*χ 2 = 4*χ 3 := by
    have a := ev
    rw [hs,σ,mul_add,← mul_assoc,show (4:ZMod 8)*2 = 0 by decide,zero_mul,add_zero,short χ χ5,χs 4 le_rfl,add_zero] at a
    revert a; generalize χ 2 = x; generalize χ 3 = y; revert x y; decide
  have same : c.2.2.1 = c.2.2.2 := by
    have u := bit 2; have v := bit 3
    rw [u,v] at even
    change (if 4*s 2 = 0 then (0:Fin 2) else 1) = (if 4*s 3 = 0 then (0:Fin 2) else 1)
    revert even; split <;> split <;> decide
  obtain ⟨both,diff⟩ := seven ⟨q%8,Nat.mod_lt _ (by decide)⟩ c ne same
  simp only [castMod] at both diff
  have val (b : Bool) := jrunFive q (choice c b) (both b).2.2 χ (bits c) χ5 e
  have χr (b : Bool) := jrunSup q 5 le_rfl (choice c b) χ χ5
  have form (b : Bool) : jrun q (choice c b) s = fun k => jrun q (choice c b) χ k + 2*jrun q (choice c b) t k := by
    conv_lhs => rw [hs]
    exact jrunLin _ _ _ _ _
  have four (b : Bool) : ∀ k, 4*jrun q (choice c b) s k = 0 := by
    intro k
    rw [form]
    have : 4*jrun q (choice c b) χ k = 0 := by
      by_cases hk : k < 5
      · rw [val b k hk]; exact (both b).1 ⟨k,hk⟩
      · rw [χr b k (by omega),mul_zero]
    simp only
    rw [mul_add,this,← mul_assoc,show (4:ZMod 8)*2 = 0 by decide]; ring
  have drop (l : List (ZMod 8)) (hl : l.length = 5) : (l.drop 2).sum = l.getD 2 0 + l.getD 3 0 + l.getD 4 0 := by
    match l,hl with
    | [a,b,c,d,e],_ => simp [add_assoc]
  have len (w : List ℕ) (l : List (ZMod 8)) (hl : l.length = 5) : (run5 (q:ZMod 8) w l).length = 5 := by
    induction w generalizing l with
    | nil => exact hl
    | cons d w ih => exact ih _ (by simp [act5])
  have sum (b : Bool) : 2*sg M (jrun q (choice c b) s) = 2*((run5 (q:ZMod 8) (choice c b) (bits c)).drop 2).sum + 4*sg M t := by
    have a : sg M (jrun q (choice c b) s) = sg M (jrun q (choice c b) χ) + 2*sg M (jrun q (choice c b) t) := by
      rw [form]; unfold sg; rw [Finset.sum_add_distrib,Finset.mul_sum]
    rw [a,mul_add,← mul_assoc,show (2:ZMod 8)*2 = 4 by decide,jrunSigma q M hM _ t ts,short _ (χr b),
      drop _ (len _ _ rfl),val b 2 (by decide),val b 3 (by decide),val b 4 (by decide)]
  have zero (b : Bool) : 2*(2*sg M (jrun q (choice c b) s)) = 0 := by
    rw [← mul_assoc,show (2:ZMod 8)*2 = 4 by decide,jrunSigma q M hM _ s h,ev]
  have pick : 2*sg M (jrun q (choice c true) s) = 4 ∨ 2*sg M (jrun q (choice c false) s) = 4 := by
    have d : 2*sg M (jrun q (choice c true) s) = 2*sg M (jrun q (choice c false) s) + 4 := by
      rw [sum,sum,diff]; ring
    have a := zero false
    rw [d]
    clear d
    generalize 2*sg M (jrun q (choice c false) s) = x at *
    revert x; decide
  rcases pick with p|p
  · exact ⟨_,(both true).2.1,(both true).2.2,four true,p⟩
  · exact ⟨_,(both false).2.1,(both false).2.2,four false,p⟩
end Wide
