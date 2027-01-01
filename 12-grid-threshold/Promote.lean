import Clear
namespace Gasket.Machine
open Sheet Settlement SeedProof
variable {n : Nat}
def addS (x y : State n) : State n := fun l a => x l a + y l a

theorem axis_add (j : Fin n) (e : Bool) (x y : State n) :
    axis j e (addS x y) = addS (axis j e x) (axis j e y) := by
  funext l a
  have eq (k : Fin n) : (fun r => addS x y k (putAt a j r)) =
      plus (fun r => x k (putAt a j r)) (fun r => y k (putAt a j r)) := rfl
  unfold axis
  change _ = _ + _
  simp only [eq,additive]
  split <;> omega

theorem play_add (w : Word n) (x y : State n) :
    play w (addS x y) = addS (play w x) (play w y) := by
  have seg (d : Vec n) (r j : Nat) (u v : State n) :
      segment d r j (addS u v) = addS (segment d r j u) (segment d r j v) := by
    induction r generalizing j u v with
    | zero => rfl
    | succ r ih =>
      by_cases hj : j < n
      · simp only [segment,hj,dite_true,axis_add,ih]
      · simp [segment,hj]
  induction w generalizing x y with
  | nil => rfl
  | cons d w ih =>
    change play w (segment d n 0 (addS x y)) = addS (play w (segment d n 0 x)) (play w (segment d n 0 y))
    rw [seg,ih]

theorem stable (w : Word n) (x : State n) (h : Nat) (hx : layer 0 h x) :
    layer 0 h (play w x) := by
  induction w generalizing x with
  | nil => exact hx
  | cons d w ih => exact ih _ (invariant d x h hx)

/-- Split off the high-weight tail before dividing the low coordinates by two. -/
theorem promote (h : Nat) (w : Word n) (hw : ∀ s, layer 0 h (play w s))
    (x : State n) (even : ∀ l y, weight 0 l y < h+1 → 2 ∣ x l y) :
    layer 0 (h+1) (play w x) := by
  let u : State n := fun l y => if weight 0 l y < h+1 then x l y / 2 else 0
  let v : State n := fun l y => if weight 0 l y < h+1 then 0 else x l y
  have splitX : x = addS (addS u u) v := by
    funext l y
    unfold addS u v
    split
    · rename_i e; have := even l y e; omega
    · omega
  have tail : layer 0 (h+1) v := by
    intro l y
    unfold v
    split
    · exact Nat.dvd_zero _
    · rw [Nat.sub_eq_zero_of_le (by omega),Nat.pow_zero]; exact Nat.one_dvd _
  rw [splitX,play_add,play_add]
  intro l y
  apply Nat.dvd_add _ (stable w v (h+1) tail l y)
  unfold addS
  rw [← Nat.mul_two]
  have a := Nat.mul_dvd_mul (hw u l y) (Nat.dvd_refl 2)
  rw [← Nat.pow_succ] at a
  exact Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) a

theorem force (hn : 2 ≤ n) :
    ∃ w : Word n, ∀ s, layer 0 n (play w s) := by
  obtain ⟨block,kill⟩ := ordinary hn
  have aux (h : Nat) (le : h ≤ n) : ∃ w : Word n, ∀ s, layer 0 h (play w s) := by
    induction h with
    | zero => exact ⟨[],fun s l y => by simp⟩
    | succ h ih =>
      obtain ⟨w,hw⟩ := ih (by omega)
      refine ⟨block ++ w,fun s => ?_⟩
      rw [cat]
      exact promote h w hw _ (fun l y hy => kill s l y (by omega))
  exact aux n (by omega)

theorem even_force (hn : 2 ≤ n) :
    ∃ w : Word n, ∀ s, read s = nilv → layer 0 (n+1) (play w s) := by
  obtain ⟨w,hw⟩ := force hn
  refine ⟨List.replicate n nilv ++ w,fun s hs => ?_⟩
  rw [cat]
  exact promote n w hw _ (even_pad s hs)
end Gasket.Machine
