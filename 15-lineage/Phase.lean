import Commitment
namespace Gasket.Commitment
open Network Settlement Cylinders Classical Grid
variable {n : Nat} {X Y : Type}

def dark (n h : Nat) (a : Word n) := silentCell h (runGrid a (blank n))
def record (n h : Nat) (a w : Word n) (d : Vec n) (j : Fin n) :=
  color (prefixAt d (runGrid w (runGrid a (blank n))) j.val) j % 2^h

theorem zeroRecord (h : Nat) (a : Word n) :
    dark n h a ↔ record n h a = fun _ _ _ => 0 := by
  simp only [dark,record,silentCell,funext_iff,Nat.dvd_iff_mod_eq_zero]

theorem badCount (n h r : Nat) :
    failures (dark n h) r [] = countGrid h n r false := by
  simp [failures,dark,countGrid]
  congr 2

theorem goodCount (n h r : Nat) :
    countGrid h n r true = (2^n)^r - failures (dark n h) r [] := by
  have p (l : List (Word n)) :
      (l.filter fun a => decide (dark n h a)).length +
      (l.filter fun a => decide (¬ dark n h a)).length = l.length := by
    induction l with
    | nil => rfl
    | cons a l ih =>
      by_cases u : dark n h a <;> simp [u] at ih ⊢ <;> omega
  have eq := p (words n r)
  rw [card] at eq
  simp [countGrid]
  simp only [failures,List.nil_append,dark] at eq ⊢
  exact (Nat.sub_eq_of_eq_add (Eq.symm eq)).symm

theorem comparison (f : Word n → X) (g : Word n → Y)
    (factor : ∀ a b, f a = f b → g a = g b) (r : Nat) :
    disagreements g r ≤ disagreements f r := by
  unfold disagreements
  generalize words n r = l
  have aux (s : List (Word n)) :
      (s.map fun x => (l.filter fun y => decide (g x ≠ g y)).length).sum ≤
      (s.map fun x => (l.filter fun y => decide (f x ≠ f y)).length).sum := by
    induction s with
    | nil => simp
    | cons a s ih =>
      simp only [List.map_cons,List.sum_cons]
      apply Nat.add_le_add _ ih
      suffices ∀ t : List (Word n), (t.filter fun y => decide (g a ≠ g y)).length ≤
          (t.filter fun y => decide (f a ≠ f y)).length from this l
      intro t
      induction t with
      | nil => exact Nat.le_refl _
      | cons b t step =>
        by_cases e : f a = f b
        · simp [e,factor a b e] at step ⊢
          exact step
        · by_cases d : g a = g b <;> simp [e,d] at step ⊢ <;> omega
  exact aux l

theorem separated (hn : 2 ≤ n) (f : Word n → X)
    (sep : ∀ a b, f a = f b → (dark n (n+1) a ↔ dark n (n+1) b)) :
    ∃ l, ∀ k, ((2^n)^k)^2 ≤ disagreements f (l+k) := by
  let g (a : Word n) := decide (dark n (n+1) a)
  have spec (x : Word n) : dark n (n+1) x ↔ g x = true := by simp [g]
  have fac (a b : Word n) (h : f a = f b) : g a = g b := by simp [g,sep a b h]
  obtain ⟨l,hl⟩ := coexistence hn
  refine ⟨l,fun k => ?_⟩
  obtain ⟨u,v⟩ := hl k
  rw [goodCount] at u
  rw [← badCount] at v
  rw [Nat.pow_two]
  exact Nat.le_trans (Nat.mul_le_mul u v)
    (Nat.le_trans (sandwich g true _ spec (l+k)).1 (comparison f g fac (l+k)))

theorem persists (hn : 2 ≤ n) (f : Word n → X)
    (sep : ∀ a b, f a = f b → (dark n (n+1) a ↔ dark n (n+1) b)) :
    ¬ collapse f := by
  intro c
  obtain ⟨l,p⟩ := separated hn f sep
  obtain ⟨k,q⟩ := c (((2^n)^l)^2+1)
  have t := Nat.le_trans (Nat.mul_le_mul_left _ (p k)) (q (l+k) (by omega))
  rw [Nat.pow_add,← Nat.pow_two,Nat.mul_pow] at t
  have pos : 0 < ((2^n)^k)^2 := Nat.pow_pos (Nat.pow_pos (Nat.two_pow_pos _))
  have := Nat.le_of_mul_le_mul_right t pos
  omega

theorem transition (hn : 2 ≤ n) (h : Nat) (f : Word n → X) (z : X)
    (zero : ∀ a, dark n h a ↔ f a = z)
    (sep : n < h → ∀ a b, f a = f b → (dark n (n+1) a ↔ dark n (n+1) b)) :
    collapse f ↔ h ≤ n := by
  constructor
  · intro c
    apply Nat.le_of_not_lt
    intro lt
    exact persists hn f (sep lt) c
  · intro bound
    apply vanishes f z _ zero
    simp only [full,badCount]
    exact (critical hn h).mpr bound

theorem cycle (hn : 2 ≤ n) (h : Nat) : collapse (record n h) ↔ h ≤ n := by
  apply transition hn h _ _ (zeroRecord h)
  intro lt a b e
  have proj (x : Word n) :
      record n (n+1) x = fun w d j => record n h x w d j % 2^(n+1) := by
    funext w d j
    exact (Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow 2 lt)).symm
  rw [zeroRecord,zeroRecord,proj a,proj b,e]
-- Any statistic coarser than an exact record has the same transition if,
-- above threshold, it still distinguishes silence at the first critical layer.
theorem observable (hn : 2 ≤ n) (h : Nat) (f : Word n → X)
    (less : ∀ a b, record n h a = record n h b → f a = f b)
    (keeps : n < h → ∀ a b, f a = f b → (dark n (n+1) a ↔ dark n (n+1) b)) :
    collapse f ↔ h ≤ n := by
  constructor
  · intro c
    exact Nat.le_of_not_lt (fun lt => persists hn f (keeps lt) c)
  · intro small m
    obtain ⟨k,t⟩ := (cycle hn h).mpr small m
    exact ⟨k,fun r p => Nat.le_trans
      (Nat.mul_le_mul_left m (comparison (record n h) f less r)) (t r p)⟩
end Gasket.Commitment
