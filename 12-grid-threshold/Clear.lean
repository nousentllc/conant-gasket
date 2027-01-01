import Weight
namespace Gasket.Machine
open Sheet Settlement SeedProof
variable {n : Nat}

def small (y : Orders n) := ∃ i, y i < 2
def clear (strict : Bool) (m k : Nat) (x : State n) := ∀ l y, (strict = true → small y) →
    (∀ i, y i ≤ if i.val < k then m+1 else m) → 2 ∣ x l y

def ord (j : Nat) : Raw.Order := if j = 0 then .zero else if j = 1 then .one else .two

variable {b : Bool}

theorem start (x : State n) (h : read x = nilv ∨ (b = true ∧ read x = Raw.corner n)) :
    clear b 2 0 x := by
  intro l y sm b
  have he : num ∘ ord ∘ y = y := by
    funext i
    have bound : y i ≤ 2 := by simpa using b i
    have c : y i = 0 ∨ y i = 1 ∨ y i = 2 := by omega
    rcases c with c|c|c <;> simp [c,num,ord]
  have z : read x (l,ord ∘ y) = false := by
    rcases h with h|h
    · rw [h]; rfl
    rw [h.2,Cyclic.corner_coordinate]
    obtain ⟨i,hi⟩ := sm h.1
    have ne : (ord ∘ y) i ≠ .two := by
      have c : y i = 0 ∨ y i = 1 := by omega
      rcases c with c|c <;> simp [ord,c]
    exact decide_eq_false (fun a => ne (a.2 i))
  simp only [read,he,bit,decide_eq_false_iff_not] at z
  omega

theorem visit_clear (m : Nat) (hm : 2 ≤ m) (k : Fin n) (e : Bool) (x : State n)
    (h : clear b m k.val x) : clear b m (k.val+1) (axis k e x) := by
  intro l y sm bd
  have aux (branch : Bool) (u : Fin n) :
      2 ∣ row branch (y k) e (fun r => x u (putAt y k r)) := by
    apply contraction
    intro i hi
    have sub : offset branch ≤ 1 := by cases branch <;> decide
    apply h
    · intro strict
      obtain ⟨j,hj⟩ := sm strict
      refine ⟨j,?_⟩
      unfold putAt
      split
      · subst j; omega
      · exact hj
    · intro j
      have z := bd j
      by_cases a : j = k
      · subst j; simp only [putAt,ite_true]; split at z <;> split <;> omega
      · simp only [putAt,ite_eq_right a]
        split at z <;> split <;> omega
  apply Nat.dvd_add (aux false l)
  split
  · exact aux true k
  · exact Nat.dvd_zero _

theorem sweep_clear (m : Nat) (hm : 2 ≤ m) (d : Vec n) (x : State n)
    (h : clear b m 0 x) : clear b (m+1) 0 (sweep d x) := by
  have aux (r k : Nat) (len : k+r = n) (s : State n) (hs : clear b m k s) :
      clear b m n (segment d r k s) := by
    induction r generalizing k s with
    | zero => simp at len; subst k; exact hs
    | succ r ih =>
      rw [segment,dite_eq_left (by omega)]
      exact ih _ (by omega) _ (visit_clear m hm ⟨k,by omega⟩ _ _ hs)
  intro l y sm bd
  exact aux n 0 (by omega) x h l y sm (fun i => by simpa [i.isLt] using bd i)

theorem cat (v w : Word n) (x : State n) : play (v ++ w) x = play w (play v x) :=
  List.foldl_append

theorem padded (k : Nat) (x : State n) (h : clear b 2 0 x) :
    clear b (2+k) 0 (play (List.replicate k nilv) x) := by
  induction k with
  | zero => exact h
  | succ k ih =>
    rw [List.replicate_succ',cat]
    exact sweep_clear (2+k) (by omega) _ _ ih

theorem tri_lower (k : Nat) : k ≤ tri k + 1 := by
  cases k with
  | zero => omega
  | succ k => rw [tri]; omega

theorem low (l : Fin n) (y : Orders n) (h : weight 0 l y < n) :
    small y ∧ ∀ i, y i ≤ n := by
  constructor
  · apply Classical.byContradiction
    intro no
    have g := sum_le (n:=n) (fun _ => 1) (fun i => tri (y i + gap 0 l i))
      (fun i => by
        have a : 2 ≤ y i := Nat.le_of_not_gt (fun b => no ⟨i,b⟩)
        exact mono (a:=2) (by omega))
    have total (xs : List (Fin n)) : (xs.map (fun _ => 1)).sum = xs.length := by
      induction xs with
      | nil => rfl
      | cons x xs ih => simp [ih,Nat.add_comm]
    unfold sum at g
    rw [total,List.length_finRange] at g
    exact Nat.not_le.mpr h g
  · intro i
    unfold weight at h
    rw [take_out _ i] at h
    have z := tri_lower (y i + gap 0 l i)
    omega

theorem ordinary (hn : 2 ≤ n) :
    ∃ w : Word n, ∀ x : State n, ∀ l y, weight 0 l y < n → 2 ∣ play w x l y := by
  obtain ⟨w,hw⟩ := settle hn
  refine ⟨w ++ List.replicate n nilv,fun x l y hy => ?_⟩
  rw [cat]
  have q := hw x []
  rw [List.append_nil] at q
  obtain ⟨sm,bd⟩ := low l y hy
  exact padded (b:=true) n _ (start _ (q.imp_right (fun e => ⟨rfl,e⟩))) l y (fun _ => sm) (fun i => by have := bd i; simp; omega)
theorem even_pad (x : State n) (h : read x = nilv) (l : Fin n) (y : Orders n)
    (hy : weight 0 l y < n+1) :
    2 ∣ play (List.replicate n nilv) x l y := by
  apply padded (b:=false) n _ (start _ (.inl h)) l y (by simp)
  intro i
  unfold weight at hy
  rw [take_out _ i] at hy
  have := tri_lower (y i + gap 0 l i)
  simp; omega
end Gasket.Machine
