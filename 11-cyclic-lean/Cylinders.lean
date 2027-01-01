import Cyclic
/-! A finite counting bound on the settling time. The sample space at
length r consists of every ordered string of r complete binary sweeps. -/
namespace Gasket.Cylinders
open Settlement SeedProof Cyclic
open Classical
variable {n : Nat}
def words (n : Nat) : Nat → List (Word n)
  | 0 => [[]]
  | k+1 => (bitTable n).flatMap (fun d => (words n k).map (d :: ·))

theorem complete (x : Word n) (k : Nat) : x ∈ words n k ↔ x.length = k := by
  induction k generalizing x with
  | zero => simp [words]
  | succ k ih =>
    cases x with
    | nil => simp [words]
    | cons d ds =>
      simp [words,List.mem_flatMap,List.mem_map,ih,in_bitTable]

theorem unique (n k : Nat) : (words n k).Nodup := by
  induction k with
  | zero => simp [words]
  | succ k ih =>
    rw [words,List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
    constructor
    · intro a _
      rw [List.pairwise_map]
      exact List.Pairwise.imp (fun h e => h (List.cons.inj e).2) ih
    · refine List.Pairwise.imp ?_ (bitTable_nodup n)
      intro a b ne x hx y hy
      obtain ⟨u,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨v,_,rfl⟩ := List.mem_map.mp hy
      exact fun e => ne (List.cons.inj e).1

theorem card (n k : Nat) : (words n k).length = (2^n)^k := by
  have b : (bitTable n).length = 2^n := by
    induction n with
    | zero => rfl
    | succ n ih => simp [bitTable,ih,Nat.pow_succ,Nat.mul_two]
  induction k with
  | zero => simp [words]
  | succ k ih =>
    have aux (l : List (Vec n)) :
        (l.flatMap (fun d => (words n k).map (d :: ·))).length = (2^n)^k * l.length := by
      induction l with
      | nil => simp
      | cons a l h => simp only [List.flatMap_cons,List.length_append,List.length_map,
          ih,h,List.length_cons,Nat.mul_succ]; omega
    rw [words,aux,b,Nat.pow_succ]

theorem blocks (n l k : Nat) :
    words n (l+k) = (words n l).flatMap (fun a => (words n k).map (a ++ ·)) := by
  induction l with
  | zero => simp [words]
  | succ l ih =>
    rw [Nat.succ_add,words,ih,words.eq_2]
    simp only [List.map_flatMap,List.map_map,List.flatMap_assoc,List.flatMap_map]
    rfl

noncomputable def count (r : Nat) (x : Full n) (p : Full n → Prop) :=
  ((words n r).filter fun w => decide (p (run Raw.sweep w x))).length

theorem split (l k : Nat) (x : Full n) (p : Full n → Prop) :
    count (l+k) x p =
    ((words n l).map (fun a => count k (run Raw.sweep a x) p)).sum := by
  simp only [count,blocks n l k,List.filter_flatMap,List.length_flatMap,
    List.filter_map,List.length_map,Function.comp_def,cat]

theorem all_count {p : Full n → Prop} {x : Full n}
    (h : ∀ u, p (run Raw.sweep u x)) (r : Nat) : count r x p = (2^n)^r := by
  unfold count
  rw [List.filter_eq_self.mpr (by intro a _; simp [h]),card]

theorem none_count {p : Full n → Prop} {x : Full n}
    (h : ∀ u, ¬p (run Raw.sweep u x)) (r : Nat) : count r x p = 0 := by
  unfold count
  rw [List.filter_eq_nil_iff.mpr (by intro a _; simp [h])]
  rfl

theorem partial_sum {A : Type} (f : A → Nat) (xs : List A) {a : A} (ha : a ∈ xs) :
    ∃ ys : List A, xs.length = ys.length + 1 ∧ (xs.map f).sum = f a + (ys.map f).sum ∧
      ∀ b ∈ xs, b ≠ a → b ∈ ys := by
  obtain ⟨l,r,rfl⟩ := List.append_of_mem ha
  refine ⟨l ++ r,by simp [Nat.add_assoc],?_,?_⟩
  · simp only [List.map_append,List.sum_append,List.map_cons,List.sum_cons]; omega
  · intro b hb ne
    simpa [ne] using hb

theorem sum_bound {A : Type} (f : A → Nat) (xs : List A) {m : Nat} (le : ∀ a, f a ≤ m) :
    (xs.map f).sum ≤ xs.length * m := by
  induction xs with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul,Nat.add_comm]
    exact Nat.add_le_add ih (le a)

def pending (x : Full n) := x ≠ nilv ∧ x ≠ Raw.corner n

theorem tail_bound {a b : Word n} {l : Nat} (ha : a.length = l) (hb : b.length = l)
    (ne : a ≠ b) (settle : ∀ w, w = a ∨ w = b → ∀ s u, ¬pending (run Raw.sweep (w ++ u) s))
    (k : Nat) (x : Full n) :
    count (l*k) x pending ≤ ((2^n)^l - 2)^k := by
  induction k generalizing x with
  | zero =>
    rw [Nat.mul_zero,Nat.pow_zero]
    exact List.length_filter_le _ (words n 0)
  | succ k ih =>
    rw [Nat.mul_succ,Nat.add_comm,split]
    let f := fun w : Word n => count (l*k) (run Raw.sweep w x) pending
    have z (w : Word n) (e : w = a ∨ w = b) : f w = 0 := by
      apply none_count
      intro u; rw [← cat]; exact settle w e x u
    obtain ⟨ys,ly,sy,mem⟩ := partial_sum f _ ((complete a l).mpr ha)
    obtain ⟨zs,lz,sz,_⟩ := partial_sum f ys (mem b ((complete b l).mpr hb) ne.symm)
    have eq : zs.length = (2^n)^l - 2 := by rw [card] at ly; omega
    rw [sy,sz,z a (.inl rfl),z b (.inr rfl),Nat.zero_add,Nat.zero_add,Nat.pow_succ,Nat.mul_comm _ ((2^n)^l-2)]
    have aux := sum_bound f zs (m := ((2^n)^l - 2)^k) (fun w => ih _)
    rw [eq] at aux
    exact aux

theorem lower {a : Word n} (t : Full n) (ha : ∀ u, run Raw.sweep (a ++ u) (Raw.constants allv) = t)
    (k : Nat) : ((2^n)^a.length)^k ≤
      count (a.length*(k+1)) (Raw.constants allv) (fun s => s = t) := by
  rw [Nat.mul_succ,Nat.add_comm,split]
  let f := fun w : Word n => count (a.length*k) (run Raw.sweep w (Raw.constants allv)) (fun s => s = t)
  obtain ⟨ys,_,sy,_⟩ := partial_sum f _ ((complete a a.length).mpr rfl)
  have z : f a = (2^n)^(a.length*k) := by
    apply all_count
    intro u; rw [← cat]; exact ha u
  rw [sy,z,Nat.pow_mul]
  exact Nat.le_add_right _ _

/-- Each block has B = 2^(n*l) possible values. At least two force
settlement for every input, and the frame realizes both parities. -/
theorem counts (hn : 2 ≤ n) :
    ∃ l : Nat, 0 < l ∧ 2 ≤ (2^n)^l ∧
      (∀ k, (words n (l*k)).length = ((2^n)^l)^k) ∧
      (∀ k (x : Full n), count (l*k) x pending ≤ ((2^n)^l-2)^k) ∧
      (∀ k, ((2^n)^l)^k ≤ count (n := n) (l*(k+1)) (Raw.constants allv) (fun s => s = nilv)) ∧
      (∀ k, ((2^n)^l)^k ≤ count (n := n) (l*(k+1)) (Raw.constants allv) (fun s => s = Raw.corner n)) := by
  obtain ⟨w,p,q,len,ne,_,image,fixes,e₀,e₁⟩ := permanent hn
  have len' : (q ++ w).length = (p ++ w).length := by simp [len]
  have ne' : p ++ w ≠ q ++ w := fun e => ne (List.append_cancel_right e)
  have bound : 2 ≤ (2^n)^(p ++ w).length := by
    obtain ⟨ys,ly,_,mem⟩ := partial_sum (fun _ => 0) _ ((complete (p ++ w) _).mpr rfl)
    obtain ⟨zs,lz,_,_⟩ := partial_sum (fun _ => 0) ys (mem _ ((complete (q ++ w) _).mpr len') ne'.symm)
    rw [card] at ly
    omega
  refine ⟨(p ++ w).length,?_,bound,fun k => by rw [card,Nat.pow_mul],?_,lower _ e₀,?_⟩
  · apply Classical.byContradiction
    intro hz
    rw [show (p ++ w).length = 0 by omega,Nat.pow_zero] at bound
    omega
  · apply tail_bound rfl len' ne'
    have aux (v : Word n) (s : Full n) (u : Word n) :
        ¬pending (run Raw.sweep (v ++ w ++ u) s) := by
      rw [List.append_assoc,cat,fixes]
      have r := (image _).mp ⟨run Raw.sweep v s,rfl⟩
      exact fun h => r.elim h.1 h.2
    rintro _ (rfl|rfl) <;> apply aux
  · rw [← len']
    exact lower _ e₁
end Gasket.Cylinders
