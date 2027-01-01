import Std
namespace Lineage
structure Machine (X A : Type) where
  emit : X → A
  child : X → Bool → X

variable {X A : Type}
namespace Machine
variable (M : Machine X A)

def fork (swap : Bool) (R : X → X → Prop) (x y : X) :=
  M.emit x = M.emit y ∧
  ∃ b : Bool, (b = true → swap = true) ∧ ∀ e, R (M.child x e) (M.child y (e ^^ b))

def view (swap : Bool) : Nat → X → X → Prop
| 0, _, _ => True
| k+1, x, y => M.fork swap (view swap k) x y

theorem shorter {s : Bool} {k l : Nat} (le : k ≤ l) {x y : X}
    (h : M.view s l x y) : M.view s k x y := by
  induction k generalizing l x y with
  | zero => trivial
  | succ k ih =>
    cases l with
    | zero => omega
    | succ l =>
      obtain ⟨u,b,v,t⟩ := h
      exact ⟨u,b,v,fun e => ih (by omega : k ≤ l) (t e)⟩

theorem forget {k : Nat} {x y : X} (h : M.view false k x y) : M.view true k x y := by
  induction k generalizing x y with
  | zero => trivial
  | succ k ih =>
    obtain ⟨u,b,_,t⟩ := h
    exact ⟨u,b,fun _ => rfl,fun e => ih (t e)⟩

-- A relation whose members admit compatible daughter matchings forever.
def equivTree (s : Bool) (x y : X) :=
  ∃ R : X → X → Prop, R x y ∧ ∀ a b, R a b → M.fork s R a b

theorem allDepths {s : Bool} {x y : X} (h : M.equivTree s x y) (k : Nat) :
    M.view s k x y := by
  obtain ⟨R,u,r⟩ := h
  induction k generalizing x y with
  | zero => trivial
  | succ k ih =>
    obtain ⟨eq,b,v,t⟩ := r x y u
    exact ⟨eq,b,v,fun e => ih (t e)⟩

-- Include all phases. If the depth-k partition is stable, no deeper
-- distinction can ever arise, including under independent local swaps.
theorem stabilize (s : Bool) (k : Nat)
    (stable : ∀ x y, M.view s k x y → M.view s (k+1) x y) (x y : X) :
    M.equivTree s x y ↔ M.view s k x y :=
  ⟨fun h => M.allDepths h k,fun h => ⟨M.view s k,h,stable⟩⟩

-- Agreement at all finite depths admits a single coherent matching.
theorem coherent (s : Bool) (x y : X) :
    M.equivTree s x y ↔ ∀ k, M.view s k x y := by
  refine ⟨fun h => M.allDepths h,fun h => ⟨fun a b => ∀ k, M.view s k a b,h,?_⟩⟩
  intro a b hab
  have eq := (show M.fork s _ a b from hab 1).1
  refine ⟨eq,?_⟩
  let works (p : Bool) (k : Nat) := (p = true → s = true) ∧
    ∀ e, M.view s k (M.child a e) (M.child b (e ^^ p))
  have choose (k : Nat) : ∃ p, works p k := (show M.fork s _ a b from hab (k+1)).2
  have down {k l : Nat} (le : k ≤ l) (p : Bool) (t : works p l) : works p k :=
    ⟨t.1,fun e => M.shorter le (t.2 e)⟩
  have fixed : ∃ p, ∀ k, works p k := by
    by_cases f : ∀ k, works false k
    · exact ⟨false,f⟩
    obtain ⟨j,hj⟩ := Classical.not_forall.mp f
    refine ⟨true,fun k => ?_⟩
    obtain ⟨p,t⟩ := choose (k+j)
    cases p
    · exact False.elim (hj (down (by omega) _ t))
    · exact down (by omega) _ t
  obtain ⟨p,t⟩ := fixed
  exact ⟨p,(t 0).1,fun e k => (t k).2 e⟩

def silent (zero : A) : Nat → X → Prop
| 0, _ => True
| k+1, x => M.emit x = zero ∧ ∀ e, silent zero k (M.child x e)

theorem sameSilence (zero : A) (s : Bool) (k : Nat) (x y : X)
    (h : M.view s k x y) : M.silent zero k x ↔ M.silent zero k y := by
  induction k generalizing x y with
  | zero => simp [silent]
  | succ k ih =>
    obtain ⟨eq,b,_,t⟩ := h
    rw [silent,silent,eq]
    refine and_congr_right fun _ => ⟨fun p e => ?_,fun p e => (ih _ _ (t e)).mpr (p _)⟩
    have z := (ih _ _ (t (e ^^ b))).mp (p _)
    simpa using z

-- Exact computation by an injective ordered pairing and sorting two codes.
def both (s : Bool) (a b : Nat) := if s then (min a b,max a b) else (a,b)

theorem pairLaw (s : Bool) (a b c d : Nat) :
    both s a b = both s c d ↔
      (a=c ∧ b=d) ∨ (s=true ∧ a=d ∧ b=c) := by
  cases s <;> simp [both] <;> omega
end Machine
end Lineage
