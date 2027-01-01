import Machine
namespace Gasket.Machine
open Sheet SeedProof Settlement
variable {n : Nat}
def gap (j : Nat) (l i : Fin n) : Nat :=
  if j ≤ l.val then (if j ≤ i.val ∧ i.val < l.val then 1 else 0)
  else (if j ≤ i.val ∨ i.val < l.val then 1 else 0)
def sum (f : Fin n → Nat) := ((List.finRange n).map f).sum
def weight (j : Nat) (l : Fin n) (y : Orders n) :=
  sum fun i => tri (y i + gap j l i)
def rest (j : Nat) (l : Fin n) (y : Orders n) (k : Fin n) :=
  sum fun i => if i = k then 0 else tri (y i + gap j l i)
def layer (j h : Nat) (x : State n) :=
  ∀ l y, 2^(h-weight j l y) ∣ x l y

theorem take_out (f : Fin n → Nat) (k : Fin n) :
    sum f = sum (fun i => if i = k then 0 else f i) + f k := by
  have aux (l : List (Fin n)) (nd : l.Nodup) :
      (l.map f).sum = (l.map (fun i => if i = k then 0 else f i)).sum +
        (if k ∈ l then f k else 0) := by
    induction l with
    | nil => simp
    | cons a l ih =>
      obtain ⟨h,nd⟩ := List.nodup_cons.mp nd
      have g := ih nd
      by_cases e : a = k
      · subst a; simp [h] at g ⊢; omega
      · simp [e,Ne.symm e,Nat.add_assoc,g]
  simpa [sum] using aux _ (List.nodup_finRange n)

theorem pieces (j : Nat) (k l : Fin n) (y : Orders n) (r : Nat) :
    weight j l (putAt y k r) = rest j l y k + tri (r + gap j l k) := by
  unfold weight rest
  rw [take_out _ k]
  simp only [putAt,ite_true]
  congr 2
  funext i; by_cases a : i = k <;> simp [a]

theorem sum_le (f g : Fin n → Nat) (h : ∀ i, f i ≤ g i) : sum f ≤ sum g := by
  unfold sum
  induction List.finRange n with
  | nil => exact Nat.le_refl _
  | cons i l ih => simp only [List.map_cons,List.sum_cons]; exact Nat.add_le_add (h i) ih

theorem rest_le (k l u : Fin n) (y : Orders n) (a : u = l ∨ u = k) :
    rest k.val u y k ≤ rest (k.val+1) l y k := by
  apply sum_le
  intro i
  by_cases e : i = k
  · simp [e]
  simp only [ite_eq_right e]
  apply mono
  rcases a with rfl|rfl <;> unfold gap <;> grind

theorem preserved (k : Fin n) (d : Bool) (x : State n) (h : Nat) (hx : layer k.val h x) :
    layer (k.val+1) h (axis k d x) := by
  intro l y
  have bound (b : Bool) (u : Fin n) (hu : u = l ∨ u = k)
      (cost : offset b + gap k.val u k ≤ 1) :
      2^(h-weight (k.val+1) l y) ∣ row b (y k) d (fun r => x u (putAt y k r)) := by
    have g (r : Nat) := hx u (putAt y k r)
    simp only [pieces] at g
    have z := weighted b _ _ _ h (y k) d _ cost (rest_le k l u y hu) g
    refine Nat.dvd_trans (Nat.pow_dvd_pow _ ?_) z
    unfold weight
    rw [take_out _ k]
    have t := mono (Nat.le_add_right (y k) (gap (k.val+1) l k))
    unfold rest
    omega
  apply Nat.dvd_add (bound false l (.inl rfl) (by simp [offset,gap]; grind))
  split
  · exact bound true k (.inr rfl) (by simp [offset,gap])
  · exact Nat.dvd_zero _

theorem invariant (d : Vec n) (x : State n) (h : Nat) (hx : layer 0 h x) :
    layer 0 h (sweep d x) := by
  have a (r j : Nat) (len : j+r = n) (s : State n) (p : layer j h s) :
      layer n h (segment d r j s) := by
    induction r generalizing j s with
    | zero => simp at len; subst j; exact p
    | succ r ih =>
      rw [segment,dite_eq_left (by omega)]
      exact ih _ (by omega) _ (preserved _ _ _ _ p)
  have eq : gap n = @gap n 0 := by
    funext l i; simp [gap,Nat.not_le.mpr i.isLt,Nat.not_le.mpr l.isLt]
  have z := a n 0 (by omega) x hx
  unfold layer weight at *
  rw [eq] at z
  exact z
end Gasket.Machine
