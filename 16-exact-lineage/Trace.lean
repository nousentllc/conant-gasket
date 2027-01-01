import Table
namespace Atlas
open Lineage Gasket.Lineage Gasket.Settlement

variable {g : Graph} {d : Nat}
theorem dimensions (p : valid d g = true) : 0 < g.width ∧ g.width ≤ g.n :=
  of_decide_eq_true (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp p).1).1

theorem node (p : valid d g = true) {i : Nat} (hi : i < g.n) :
    tag g i < 3 ∧
    (if i = 0 then tag g i = 0 ∧ word g i = 65793 else
      col g.prev i < i ∧ (edge g (col g.prev i) false = i ∨ edge g (col g.prev i) true = i)) ∧
    (tag g (col g.sort.back i) = 0 ↔ i < g.width) ∧ ∀ e, raw d g i e = true := by
  have a := each (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp p).1).2 i hi
  by_cases u : i = 0 <;> simp [isNode,u,Bool.forall_bool] at a ⊢ <;> grind

def step (d : Nat) (s : Nat × Gasket.Lineage.Corners 3) (e : Bool) :=
  ((s.1+1)%3,update (net d) (Fin.ofNat 3 s.1) e s.2)
def repr (g : Graph) (i : Nat) := (tag g i, unpack (values g i))
def start := (0,low (Gasket.Grid.blank 3))
def run (d : Nat) (w : List Bool) := w.foldl (step d) start

theorem next (p : valid d g = true) {i : Nat} (hi : i < g.n) (e : Bool) :
    edge g i e < g.n ∧ repr g (edge g i e) = step d (repr g i) e := by
  have a := (node p hi).2.2.2 e
  simp only [raw,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at a
  obtain ⟨⟨⟨⟨lt,t⟩,u⟩,v⟩,w⟩ := a
  have eq : values g (edge g i e) = change d (Fin.ofNat 3 (tag g i)) e (values g i) := by
    funext j
    rcases (show j = 0 ∨ j = 1 ∨ j = 2 by omega) with rfl|rfl|rfl <;> assumption
  exact ⟨lt,Prod.ext t (by change unpack _ = update _ _ _ _; rw [eq,decoder]; rfl)⟩

theorem origin (p : valid d g = true) : repr g 0 = start := by
  have a := (node p (Nat.lt_of_lt_of_le (dimensions p).1 (dimensions p).2)).2.1
  simp only [ite_true] at a
  refine Prod.ext a.1 ?_
  change unpack (values g 0) = low _
  funext l y
  rw [Gasket.Lineage.start]
  have b : values g 0 l = 1 := by
    unfold values
    rw [a.2]
    rcases (show l = 0 ∨ l = 1 ∨ l = 2 by omega) with rfl|rfl|rfl <;> decide
  have f : (∀ i, y i = false) ↔ (y 0 = false ∧ y 1 = false ∧ y 2 = false) := by
    constructor
    · exact fun h => ⟨h _,h _,h _⟩
    · rintro ⟨t,u,v⟩ i
      rcases (show i = 0 ∨ i = 1 ∨ i = 2 by omega) with rfl|rfl|rfl <;> assumption
  unfold unpack
  rw [b]
  simp only [f,ix]
  cases y 0 <;> cases y 1 <;> cases y 2 <;> decide

theorem loaded (p : valid d g = true) (i : Nat) (hi : i < g.n) :
    ∃ w, run d w = repr g i := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    have a := (node p hi).2.1
    split at a
    · subst i; exact ⟨[],(origin p).symm⟩
    obtain ⟨l,k⟩ := a
    obtain ⟨w,ew⟩ := ih _ l (Nat.lt_trans l hi)
    obtain ⟨e,ee⟩ : ∃ e, edge g (col g.prev i) e = i := by
      rcases k with f|f
      · exact ⟨false,f⟩
      · exact ⟨true,f⟩
    refine ⟨w ++ [e],?_⟩
    rw [run,List.foldl_append]
    change step d (run d w) e = _
    rw [ew,← (next p (Nat.lt_trans l hi) e).2,ee]

theorem covers (p : valid d g = true) (w : List Bool) :
    ∃ i, i < g.n ∧ run d w = repr g i := by
  suffices ∀ a, ∀ i < g.n, a = repr g i →
      ∃ k, k < g.n ∧ w.foldl (step d) a = repr g k from
    this _ 0 (Nat.lt_of_lt_of_le (dimensions p).1 (dimensions p).2) (origin p).symm
  induction w with
  | nil => exact fun _ i h e => ⟨i,h,e⟩
  | cons e w ih =>
    rintro _ i h rfl
    exact ih _ _ (next p h e).1 (next p h e).2.symm
theorem bitsEq {i k : Nat} (a : unpack (values g i) = unpack (values g k)) :
    word g i = word g k := by
  apply Nat.eq_of_testBit_eq
  intro b
  have h (j : Fin 3) (y : Gasket.Vec 3) (u : ix y < 8) :
      (word g i).testBit (8*j.val + ix y) = (word g k).testBit (8*j.val + ix y) := by
    have e := congrFun (congrFun a j) y
    have t : (2^8-1 : Nat).testBit (ix y) = true := by
      generalize ix y = z at *
      revert z
      exact fun z l => (show ∀ z : Fin 8, (2^8-1 : Nat).testBit z.val = true by decide) ⟨z,l⟩
    simpa [unpack,values,get,Nat.testBit_and,Nat.testBit_shiftRight,t] using e
  by_cases l : b < 24
  · let j : Fin 3 := ⟨b/8,by omega⟩
    let y : Gasket.Vec 3 := fun v => (b%8).testBit v.val
    have r : ix y = b%8 :=
      (show ∀ z : Fin 8, ix (fun v => z.val.testBit v.val) = z.val by decide) ⟨b%8,by omega⟩
    have q := h j y (by omega)
    rwa [show 8*j.val+ix y = b by dsimp [j]; omega] at q
  · have lim (s : Nat) : word g s < 2^b :=
      Nat.lt_of_lt_of_le (Nat.and_lt_two_pow _ (n:=24) (by decide : (2^24-1:Nat) < 2^24))
        (Nat.pow_le_pow_right (by decide) (by omega))
    rw [Nat.testBit_lt_two_pow (lim i),Nat.testBit_lt_two_pow (lim k)]

theorem distinct (p : valid d g = true) {i k : Nat} (hi : i < g.n) (hk : k < g.n)
    (e : repr g i = repr g k) : i = k := by
  apply unique (Bool.and_eq_true_iff.mp p).2 hi hk
  have u : tag g i = tag g k := congrArg Prod.fst e
  have v : word g i = word g k := bitsEq (congrArg Prod.snd e)
  rw [key,key,u,v]

theorem enumeration (p : valid d g = true) :
    (∀ i < g.n, ∃ w, run d w = repr g i) ∧
    (∀ w, ∃ i, i < g.n ∧ run d w = repr g i ∧
      ∀ k, k < g.n → run d w = repr g k → k = i) ∧
    (∀ i < g.n, tag g (col g.sort.back i) = 0 ↔ i < g.width) := by
  refine ⟨loaded p,?_,fun _ h => (node p h).2.2.1⟩
  intro w
  obtain ⟨i,h,e⟩ := covers p w
  exact ⟨i,h,e,fun _ t u => distinct p t h (u.symm.trans e)⟩
end Atlas
