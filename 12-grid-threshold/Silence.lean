import Promote
namespace Gasket.Machine
open Sheet Settlement SeedProof
variable {n : Nat}
def origin (n : Nat) : Orders n := fun _ => 0
def deep (p h : Nat) (x : State n) (l : Fin n) :=
  ∀ y, 2^(h-weight p l y) ∣ x l y

theorem copy_bound (k l : Fin n) (d : Bool) (x : State n) (h : Nat)
    (hx : deep k.val h x l) (y : Orders n) :
    2^(h-weight (k.val+1) l y) ∣ row false (y k) d (fun r => x l (putAt y k r)) := by
  have g (r : Nat) := hx (putAt y k r)
  simp only [pieces] at g
  have cost : offset false + gap k.val l k ≤ 1 := by simp [offset,gap]; grind
  have z := weighted false _ _ _ h (y k) d _ cost (rest_le k l l y (.inl rfl)) g
  refine Nat.dvd_trans (Nat.pow_dvd_pow _ ?_) z
  unfold weight
  rw [take_out _ k]
  have t := mono (Nat.le_add_right (y k) (gap (k.val+1) l k))
  unfold rest
  omega

theorem rises (k : Fin n) (y : Orders n) (i : Fin n) (ne : i ≠ k) (pos : 0 < y i) :
    rest k.val k y k < rest (k.val+1) k y k := by
  let f := fun j => if j = k then 0 else tri (y j + gap k.val k j)
  let g := fun j => if j = k then 0 else tri (y j + gap (k.val+1) k j)
  change sum f < sum g
  rw [take_out f i,take_out g i]
  apply Nat.add_lt_add_of_le_of_lt
  · apply sum_le
    intro a
    dsimp [f,g]
    by_cases h : a = i
    · simp [h]
    by_cases u : a = k
    · simp [u]
    simp only [ite_eq_right h,ite_eq_right u]
    apply mono; unfold gap; grind
  · have a : gap k.val k i = 0 := by unfold gap; grind
    have b : gap (k.val+1) k i = 1 := by unfold gap; grind
    simp only [f,g,ite_eq_right ne,a,b,Nat.add_zero,tri]; omega

theorem shed (k : Fin n) (e : Bool) (x : State n) (hx : layer k.val n x)
    (silent : 2^(n+1) ∣ x k (origin n)) (y : Orders n) :
    2^(n+1-weight (k.val+1) k y) ∣ row false (y k) e (fun r => x k (putAt y k r)) := by
  have z := rest_le k k k y (.inl rfl)
  have g (r : Nat) := hx k (putAt y k r)
  have eq : gap k.val k k = 0 := by simp [gap]
  simp only [pieces,eq,Nat.add_zero] at g
  let m := 2^(n+1-weight (k.val+1) k y)
  have useful (i : Nat) (le : i ≤ y k) (special : i = 0 ∨ i < y k) : m ∣ x k (putAt y k i) := by
    by_cases other : ∃ a, a ≠ k ∧ 0 < y a
    · obtain ⟨a,ne,p⟩ := other
      have t := rises k y a ne p
      have u := mono (Nat.le_trans le (Nat.le_add_right (y k) (gap (k.val+1) k k)))
      apply Nat.dvd_trans _ (g i)
      apply Nat.pow_dvd_pow
      unfold weight; rw [take_out _ k]; unfold rest at *; omega
    by_cases zero : i = 0
    · have id : putAt y k i = origin n := by
        funext a
        unfold putAt origin
        split
        · exact zero
        · rename_i ne; exact Nat.eq_zero_of_not_pos (fun h => other ⟨a,ne,h⟩)
      rw [id]
      exact Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) silent
    have u := mono (a:=i+1) (b:=y k + gap (k.val+1) k k) (by omega)
    rw [tri] at u
    apply Nat.dvd_trans _ (g i)
    apply Nat.pow_dvd_pow
    unfold weight; rw [take_out _ k]; unfold rest at *; omega
  obtain ⟨q,hq⟩ := leading false (y k) e (fun r => x k (putAt y k r)) m
    (fun i hi => useful i (by exact Nat.le_of_lt hi) (.inr hi))
  rw [hq]
  apply Nat.dvd_add _ (Nat.dvd_mul_right _ _)
  change m ∣ 2^(y k) * x k (putAt y k (y k))
  by_cases a : y k = 0
  · exact Nat.dvd_trans (useful _ (Nat.le_refl _) (.inl a)) (Nat.dvd_mul_left _ _)
  have b := Nat.mul_dvd_mul_left (2^(y k)) (g (y k))
  rw [← Nat.pow_add] at b
  apply Nat.dvd_trans _ b
  apply Nat.pow_dvd_pow
  unfold weight; rw [take_out _ k]
  have t := mono (Nat.le_add_right (y k) (gap (k.val+1) k k))
  unfold rest at *; omega

def before (d : Vec n) (x : State n) : Nat → State n
| 0 => x
| j+1 => if h : j < n then axis ⟨j,h⟩ (d ⟨j,h⟩) (before d x j) else x

theorem done (d : Vec n) (x : State n) : before d x n = sweep d x := by
  have aux (r j : Nat) (len : j+r=n) :
      segment d r j (before d x j) = before d x n := by
    induction r generalizing j with
    | zero => simp at len; subst j; rfl
    | succ r ih =>
      have h : j < n := by omega
      rw [segment,dite_eq_left h]
      have z := ih (j+1) (by omega)
      rw [before,dite_eq_left h] at z
      simpa [digit,h] using z
  exact (aux n 0 (by omega)).symm

theorem partial_layer (d : Vec n) (x : State n) (h j : Nat) (hj : j ≤ n)
    (hx : layer 0 h x) : layer j h (before d x j) := by
  induction j with
  | zero => exact hx
  | succ j ih =>
    rw [before,dite_eq_left (by omega)]
    exact preserved ⟨j,by omega⟩ _ _ _ (ih (by omega))

def quiet (h : Nat) (x : State n) (d : Vec n) :=
  ∀ j : Fin n, 2^h ∣ before d x j.val j (origin n)

def bubble (h : Nat) (x : State n) := ∀ (w : Word n) d, quiet h (play w x) d

theorem hereditary {h : Nat} {x : State n} (b : bubble h x) (v : Word n) :
    bubble h (play v x) := by
  intro w d; rw [← cat]; exact b _ _

theorem activeGap (j : Fin n) (a : Fin n) : gap j.val j a = 0 := by unfold gap; grind

theorem silent {h : Nat} {x : State n} (p : layer 0 h x) : bubble h x := by
  intro w d j
  have e := partial_layer d _ h j.val (by omega) (stable w x h p) j (origin n)
  have z (l : List (Fin n)) : (l.map (fun _ => 0 : Fin n → Nat)).sum = 0 := by
    induction l <;> simp_all
  simpa [weight,origin,activeGap,tri,sum,z] using e

def ready (x : State n) := ∀ l : Fin n, l.val ≠ 0 → deep 0 (n+1) x l

theorem deeper (x : State n) (d : Vec n) (p : layer 0 n x) (q : quiet (n+1) x d)
    (j : Nat) (hj : j ≤ n) (l : Fin n) (ne : l.val ≠ if j = n then 0 else j)
    (past : l.val < j ∨ ready x) : deep j (n+1) (before d x j) l := by
  induction j with
  | zero =>
    have hp := past.resolve_left (by omega)
    exact hp l (by simpa using ne)
  | succ j ih =>
    let k : Fin n := ⟨j,by omega⟩
    have h : inc n j ≠ l.val := Ne.symm ne
    intro y
    rw [before,dite_eq_left (by omega)]
    unfold axis
    simp only [h,ite_false,Nat.add_zero]
    by_cases a : l = k
    · subst l
      exact shed k _ _ (partial_layer d x n j (by omega) p) (q k) _
    · have u : l.val ≠ j := fun e => a (Fin.ext e)
      exact copy_bound k l _ _ _ (ih (by omega) (by rw [ite_eq_right (by omega)]; exact u)
        (by exact past.imp_left (by omega))) _

theorem warm (x : State n) (d : Vec n) (p : layer 0 n x) (q : quiet (n+1) x d) :
    ready (sweep d x) := by
  intro l ne
  have a := deeper x d p q n (by omega) l (by simpa using ne) (.inl l.isLt)
  have eq : gap n = @gap n 0 := by
    funext l i; simp [gap,Nat.not_le.mpr i.isLt,Nat.not_le.mpr l.isLt]
  unfold deep weight at *
  rw [eq,done] at a
  exact a
end Gasket.Machine
