import Std

/-!
# Paths containing the second-order factor in a cyclic sweep

We track a *single* summand of the binary tensor expansion. A copy or
advance is allowed exactly when that term has coefficient one. Distinct
paths may of course cancel when their outputs are added over F₂.
-/

namespace Gasket.High

inductive Face where
  | a
  | v
  | t
  deriving DecidableEq, Repr

open Face

/-- A₀a=a, A₁a=v, A₀v=a+t, A₁v=v+t, and A₀t=A₁t=0. -/
def Copy (u : Face) (e : Bool) (w : Face) : Prop :=
  u ≠ t ∧ (w = (if e then v else a) ∨ (u = v ∧ w = t))

/-- B₀a=0, B₁a=a, B₀v=v, B₁v=t, B₀t=B₁t=t. -/
def Advance (u : Face) (e : Bool) (w : Face) : Prop :=
  match u with
  | a => e = true ∧ w = a
  | v => w = (if e then t else v)
  | t => w = t

/-- Apply a rule at each consecutive axis, with one digit per axis. -/
inductive Block (rule : Face → Bool → Face → Prop) :
    List Face → List Bool → List Face → Prop where
  | nil : Block rule [] [] []
  | cons {u e w us es ws} : rule u e w → Block rule us es ws →
      Block rule (u :: us) (e :: es) (w :: ws)

structure State where
  wait : Nat
  axes : List Face
  deriving Repr

/-- At a sweep boundary wait=0 denotes field D. Otherwise wait=i
denotes field i. Its first possible advance is into axis i+1.
A path either copies throughout or copies the initial wait axes, advances
on a nonempty interval, then copies the remainder. After the first skipped
advance the next opportunity is one full revolution later. -/
inductive Sweep : State → List Bool → State → Prop where
  | idle {i xs ds ys} : i < xs.length → Block Copy xs ds ys →
      Sweep ⟨i, xs⟩ ds ⟨i, ys⟩
  | run {p m q p' m' q' u b w} :
      m ≠ [] → Block Copy p u p' → Block Advance m b m' → Block Copy q w q' →
      Sweep ⟨p.length, (p ++ m) ++ q⟩ ((u ++ b) ++ w)
        ⟨if q = [] then 0 else p.length + m.length, (p' ++ m') ++ q'⟩

def CanNext (s : State) : Prop := ∃ e y, Sweep s e y

variable {xs ys : List Face} {ds : List Bool} {R : Face → Bool → Face → Prop}
variable {s u : State}

/-- A surviving block uses one digit for each input and output factor. -/
theorem Block.lengths (b : Block R xs ds ys) :
    ds.length = xs.length ∧ ys.length = xs.length := by
  induction b with
  | nil => exact ⟨rfl,rfl⟩
  | cons _ _ ih => simp [ih.1,ih.2]

private theorem no_copy (b : Block Copy xs ds ys) : t ∉ xs := by
  induction b with
  | nil => simp
  | cons h _ ih => simp [Ne.symm h.1, ih]

private theorem keep_t (b : Block Advance xs ds ys) (ht : t ∈ xs) : t ∈ ys := by
  induction b with
  | nil => simp at ht
  | @cons f e g _ _ _ h _ ih =>
      rcases List.mem_cons.mp ht with hh | hh
      · subst f
        have : g = t := h
        exact List.mem_cons.mpr (.inl this.symm)
      · exact List.mem_cons.mpr (.inr (ih hh))

theorem Sweep.lengths (h : Sweep s ds u) :
    ds.length = s.axes.length ∧ u.axes.length = s.axes.length := by
  cases h with
  | idle _ b => exact b.lengths
  | run _ f g k =>
      simp [f.lengths.1,g.lengths.1,k.lengths.1,f.lengths.2,g.lengths.2,k.lengths.2]

private theorem prefix_free (can : CanNext s) (p q : List Face)
    (he : p ++ q = s.axes) (hl : p.length = s.wait) : t ∉ p := by
  obtain ⟨ds,u,h⟩ := can
  cases h with
  | idle _ f =>
      have hf := no_copy f
      dsimp at he
      rw [← he,List.mem_append] at hf
      exact fun hp => hf (.inl hp)
  | @run l m r _ _ _ _ _ _ _ f _ _ =>
      change p ++ q = (l ++ m) ++ r at he
      rw [List.append_assoc] at he
      have eq : p = l := List.append_inj_left he hl
      rw [eq]
      exact no_copy f

/-- A stopped path containing t cannot complete the following sweep.
If the input was aligned and another sweep is possible, this sweep must
have advanced on every axis. -/
theorem live_sweep (h : Sweep s ds u) (ht : t ∈ s.axes) (can : CanNext u) :
    u.wait = 0 ∧ t ∈ u.axes ∧
      (s.wait = 0 → Block Advance s.axes ds u.axes) := by
  cases h with
  | idle _ f => exact False.elim (no_copy f ht)
  | @run p m q p' m' q' d e b _ f g k =>
      change t ∈ (p ++ m) ++ q at ht
      have mid : t ∈ m := by
        simpa only [List.mem_append, show (t ∈ p) = False from eq_false (no_copy f),
          show (t ∈ q) = False from eq_false (no_copy k), false_or, or_false] using ht
      have mid' := keep_t g mid
      have qe : q = [] := by
        by_cases hq : q = []
        · exact hq
        · have forbidden := prefix_free can (p' ++ m') q' rfl (by
            simp [hq, f.lengths.2, g.lengths.2])
          exact False.elim (forbidden (List.mem_append.mpr (.inr mid')))
      subst q
      cases k
      refine ⟨rfl, ?_, ?_⟩
      · simp [mid']
      · intro hp
        have hnil : p = [] := List.length_eq_zero_iff.mp hp
        subst p
        cases f
        simpa using g

/-- Any branch that ends off phase dies before finishing the next sweep. -/
theorem stopped_dies (h : Sweep s ds u) (ht : t ∈ s.axes) (hstop : u.wait ≠ 0) :
    ¬ CanNext u := fun k => hstop (live_sweep h ht k).1

private def Safe (xs : List Face) : Prop := ∀ z ∈ xs, z ≠ a

private theorem zeros_safe (b : Block Advance xs ds ys)
    (hd : ∀ e ∈ ds, e = false) : Safe ys := by
  induction b with
  | nil => simp [Safe]
  | @cons z e y _ _ _ h _ ih =>
      obtain ⟨he,tail⟩ := List.forall_mem_cons.mp hd
      subst e
      unfold Safe
      rw [List.forall_mem_cons]
      exact ⟨by cases z <;> simp_all [Advance], ih tail⟩

private theorem ones_all_t (b : Block Advance xs ds ys)
    (hd : ∀ e ∈ ds, e = true) (hs : Safe xs) : ∀ z ∈ ys, z = t := by
  induction b with
  | nil => simp
  | @cons z e y _ _ _ h _ ih =>
      obtain ⟨he,tail⟩ := List.forall_mem_cons.mp hd
      subst e
      obtain ⟨hz,rest⟩ := List.forall_mem_cons.mp hs
      rw [List.forall_mem_cons]
      exact ⟨by cases z <;> simp_all [Advance], ih tail rest⟩

private theorem t_block (h : Block Advance xs ds ys)
    (hs : ∀ z ∈ xs, z = t) : ys = xs := by
  induction h with
  | nil => rfl
  | @cons z e y _ _ _ h _ ih =>
      obtain ⟨hz,tail⟩ := List.forall_mem_cons.mp hs
      subst z
      have hy : y = t := h
      rw [hy,ih tail]

/-- An all-t state in field D can only advance throughout every sweep. -/
theorem all_t_fixed (h : Sweep s ds u) (h0 : s.wait = 0)
    (hs : ∀ z ∈ s.axes, z = t) : u = s := by
  cases h with
  | @idle i xs _ _ hi f =>
      cases xs with
      | nil => simp at hi
      | cons z zs =>
          have hz : z = t := hs z (by simp)
          subst z
          exact False.elim (no_copy f (by simp))
  | @run p m q p' m' q' d e b _ f g k =>
      have hp : p = [] := List.length_eq_zero_iff.mp h0
      subst p
      cases f
      have hq : q = [] := by
        cases q with
        | nil => rfl
        | cons z zs =>
            have hz : z = t := hs z (by simp)
            subst z
            exact False.elim (no_copy k (by simp))
      subst q
      cases k
      have eq := t_block g (by simpa using hs)
      simp [eq]

private theorem uniform {d : Nat} {e : Bool} : ∀ b ∈ List.replicate d e, b = e :=
  fun _ hb => (List.mem_replicate.mp hb).2

/-- Four complete sweeps with constant digits 0,0,1,1 send
every surviving basis path with a t factor to the all-t tensor in field D.
The existence of the first sweep fixes its length to D. -/
theorem collapse_0011 {D : Nat} {s₀ s₁ s₂ s₃ s₄ : State}
    (ht : t ∈ s₀.axes)
    (a₁ : Sweep s₀ (List.replicate D false) s₁)
    (a₂ : Sweep s₁ (List.replicate D false) s₂)
    (a₃ : Sweep s₂ (List.replicate D true) s₃)
    (a₄ : Sweep s₃ (List.replicate D true) s₄) :
    s₄ = ⟨0, List.replicate D t⟩ := by
  obtain ⟨h₁,t₁,_⟩ := live_sweep a₁ ht ⟨_,_,a₂⟩
  obtain ⟨h₂,t₂,b₂⟩ := live_sweep a₂ t₁ ⟨_,_,a₃⟩
  obtain ⟨h₃,_,b₃⟩ := live_sweep a₃ t₂ ⟨_,_,a₄⟩
  have safe := zeros_safe (b₂ h₁) uniform
  have pure := ones_all_t (b₃ h₂) uniform safe
  have hlen : s₃.axes.length = D :=
    a₄.lengths.1.symm.trans List.length_replicate
  have eq := List.eq_replicate_of_mem pure
  rw [hlen] at eq
  rw [all_t_fixed a₄ h₃ pure, ← h₃, ← eq]

/-- Eligible starting configurations for uninterrupted advancement.
The first t forces the first advance at every sweep boundary. -/
def Ready (s : State) : Prop :=
  s.wait = 0 ∧ (∃ tail, s.axes = t :: tail) ∧ ∀ z ∈ s.axes, z ≠ a

private theorem Ready.has_t (ready : Ready s) : t ∈ s.axes := by
  obtain ⟨q,hq⟩ := ready.2.1
  simp [hq]

private theorem advance_unique {zs : List Face}
    (h : Block Advance xs ds ys) (g : Block Advance xs ds zs) : ys = zs := by
  induction h generalizing zs with
  | nil => cases g; rfl
  | @cons x e y xs ds ys a b ih =>
      cases g with
      | @cons _ _ z _ _ zs d f =>
          have he : y = z := by cases x <;> simp_all [Advance]
          rw [he, ih f]

private theorem safe_advance (hs : Safe xs) (len : ds.length = xs.length) :
    ∃ ys, Block Advance xs ds ys ∧ Safe ys := by
  induction xs generalizing ds with
  | nil =>
      have h : ds = [] := List.length_eq_zero_iff.mp len
      subst ds
      exact ⟨[], .nil, by simp [Safe]⟩
  | cons x xs ih =>
      obtain ⟨hx,hxs⟩ := List.forall_mem_cons.mp hs
      cases ds with
      | nil => simp at len
      | cons e es =>
          obtain ⟨ys,b,hys⟩ := ih hxs (show es.length = xs.length by simpa using len)
          have exists_y : ∃ y, Advance x e y ∧ y ≠ a := by
            cases x with
            | a => exact False.elim (hx rfl)
            | v => exact ⟨if e then t else v, rfl, by cases e <;> decide⟩
            | t => exact ⟨t,rfl,by decide⟩
          obtain ⟨y,hy,ny⟩ := exists_y
          exact ⟨y::ys,.cons hy b, by simp [Safe,ny] at hys ⊢; assumption⟩

/-- The uninterrupted route advances on every axis and returns to field D. -/
def FullStep (s : State) (e : List Bool) (u : State) : Prop :=
  s.wait = 0 ∧ u.wait = 0 ∧ Block Advance s.axes e u.axes

private theorem ready_full (hs : Ready s) (len : ds.length = s.axes.length) :
    ∃ u, Sweep s ds u ∧ FullStep s ds u ∧ Ready u := by
  rcases s with ⟨i,xs⟩
  obtain ⟨hi,⟨tail,ht⟩,safe⟩ := hs
  change i = 0 at hi
  change xs = t :: tail at ht
  subst i
  subst xs
  obtain ⟨ys,b,hys⟩ := safe_advance safe len
  have head : ∃ q, ys = t :: q := by
    cases b with
    | @cons _ _ y _ _ ys h _ =>
        have : y = t := h
        exact ⟨ys,by rw [this]⟩
  refine ⟨⟨0,ys⟩,?_,⟨rfl,rfl,b⟩,⟨rfl,head,hys⟩⟩
  have sw := Sweep.run (by simp : t :: tail ≠ []) .nil b .nil
  simpa using sw

theorem Ready.continues (hs : Ready s) : CanNext s := by
  obtain ⟨u,sw,_⟩ := ready_full hs
    (show (List.replicate s.axes.length false).length = s.axes.length from List.length_replicate)
  exact ⟨_,_,sw⟩

theorem full_if_continues (hs : Ready s) (sw : Sweep s ds u)
    (can : CanNext u) : FullStep s ds u := by
  have h := live_sweep sw hs.has_t can
  exact ⟨hs.1,h.1,h.2.2 hs.1⟩

private theorem full_unique {v : State} (f : FullStep s ds u) (g : FullStep s ds v) :
    u = v := by
  have h₁ := f.2.1.trans g.2.1.symm
  have h₂ := advance_unique f.2.2 g.2.2
  cases u
  cases v
  simp_all

/-- Record every sweep boundary including the final state, excluding the initial one. -/
inductive Trace : State → List (List Bool) → List State → State → Prop where
  | nil {s : State} : Trace s [] [] s
  | cons {s : State} {ds : List Bool} {u : State} {words : List (List Bool)}
      {hist : List State} {last : State} : Sweep s ds u → Trace u words hist last →
      Trace s (ds :: words) (u :: hist) last

/-- The same path, with all advances uninterrupted. -/
inductive Unbroken : State → List (List Bool) → List State → State → Prop where
  | nil {s : State} : Unbroken s [] [] s
  | cons {s : State} {ds : List Bool} {u : State} {words : List (List Bool)}
      {hist : List State} {last : State} : FullStep s ds u → Unbroken u words hist last →
      Unbroken s (ds :: words) (u :: hist) last

private theorem trace_continues {words : List (List Bool)} {hist : List State}
    (tr : Trace s words hist u) (last : CanNext u) : CanNext s := by
  cases tr with
  | nil => exact last
  | cons h _ => exact ⟨_,_,h⟩

/-- Existence and uniqueness of the sweep-by-sweep history that can survive
one additional sweep. All other histories die before completing that sweep.
The result is uniform over all lists of equal-width binary digit words. -/
theorem unique_live_trace (hs : Ready s) (words : List (List Bool))
    (hw : ∀ ds ∈ words, ds.length = s.axes.length) :
    ∃ hist last, Trace s words hist last ∧ Unbroken s words hist last ∧ Ready last ∧
       ∀ hist' last', Trace s words hist' last' → CanNext last' →
         hist' = hist ∧ last' = last := by
  induction words generalizing s with
  | nil =>
      refine ⟨[],s,.nil,.nil,hs,?_⟩
      intro hist' last' tr _
      cases tr
      exact ⟨rfl,rfl⟩
  | cons e es ih =>
      obtain ⟨hfirst,rest⟩ := List.forall_mem_cons.mp hw
      obtain ⟨u,sw,full,ready⟩ := ready_full hs hfirst
      have hw' : ∀ ds ∈ es, ds.length = u.axes.length :=
        fun d hd => (rest d hd).trans sw.lengths.2.symm
      obtain ⟨hist,last,path,straight,hl,unique⟩ := ih ready hw'
      refine ⟨u :: hist,last,.cons sw path,.cons full straight,hl,?_⟩
      intro hist' last' tr can
      cases tr with
      | @cons _ _ v _ history _ step tail =>
          have eq := full_unique (full_if_continues hs step (trace_continues tail can)) full
          subst v
          obtain ⟨he,hf⟩ := unique history last' tail can
          exact ⟨by rw [he],hf⟩


/-- If a ready path fails to advance throughout, the next first-axis
visit would have to copy t, whose copy is zero for either digit. -/
theorem stopped_at_first (hs : Ready s) (sw : Sweep s ds u)
    (miss : ¬ FullStep s ds u) :
    0 < u.wait ∧ u.axes.head? = some t := by
  cases sw with
  | idle _ f => exact False.elim (no_copy f hs.has_t)
  | @run p m q p' m' q' d e b hm f g k =>
      have hp : p = [] := List.length_eq_zero_iff.mp hs.1
      subst p
      cases f
      have hq : q ≠ [] := by
        intro eq
        subst q
        cases k
        apply miss
        exact ⟨rfl,rfl,by simpa using g⟩
      constructor
      · simpa [hq] using List.length_pos_iff.mpr hm
      · obtain ⟨rest,head⟩ := hs.2.1
        cases g with
        | nil => exact False.elim (hm rfl)
        | @cons x e y xs es ys h _ =>
            have hx : x = t := by
              simp at head
              exact head.1
            subst x
            have hy : y = t := h
            simp [hy]

theorem Sweep.preserves_t (sw : Sweep s ds u) (ht : t ∈ s.axes) :
    t ∈ u.axes := by
  cases sw with
  | idle _ f => exact False.elim (no_copy f ht)
  | run _ f g k =>
      simp only [List.mem_append] at ht ⊢
      exact .inl (.inr (keep_t g ((ht.resolve_right (no_copy k)).resolve_left (no_copy f))))

/-- Two zero sweeps followed by two one sweeps. -/
def padding (D : Nat) : List (List Bool) :=
  [List.replicate D false,List.replicate D false,List.replicate D true,List.replicate D true]

/-- An arbitrary prefix of complete sweeps does not change the collapse result. -/
theorem padded_collapse {D : Nat} {words : List (List Bool)} {hist : List State}
    (ht : t ∈ s.axes) (tr : Trace s (words ++ padding D) hist u) :
    u = ⟨0, List.replicate D t⟩ := by
  induction words generalizing s hist with
  | nil =>
      simp only [List.nil_append, padding] at tr
      cases tr with
      | cons f₁ tr =>
        cases tr with
        | cons f₂ tr =>
          cases tr with
          | cons f₃ tr =>
            cases tr with
            | cons f₄ tr =>
              cases tr
              exact collapse_0011 ht f₁ f₂ f₃ f₄
  | cons w ws ih =>
      rw [List.cons_append] at tr
      cases tr with
      | cons step tail => exact ih (step.preserves_t ht) tail

/-- From a ready state, arbitrary sweeps followed by padding have exactly
one surviving history, even without imposing an extension condition. -/
theorem unique_padded_trace (hs : Ready s) (words : List (List Bool))
    (hw : ∀ ds ∈ words, ds.length = s.axes.length) :
    ∃ hist, Trace s (words ++ padding s.axes.length) hist ⟨0,List.replicate s.axes.length t⟩ ∧
      Unbroken s (words ++ padding s.axes.length) hist ⟨0,List.replicate s.axes.length t⟩ ∧
      ∀ hist' last', Trace s (words ++ padding s.axes.length) hist' last' →
        hist' = hist ∧ last' = ⟨0,List.replicate s.axes.length t⟩ := by
  have lengths : ∀ ds ∈ words ++ padding s.axes.length, ds.length = s.axes.length := by
    intro d hd
    rcases List.mem_append.mp hd with h | h
    · exact hw d h
    · simp [padding] at h
      rcases h with h | h <;> simp [h]
  obtain ⟨hist,last,path,straight,ready,uniq⟩ := unique_live_trace hs _ lengths
  have final := padded_collapse hs.has_t path
  subst last
  refine ⟨hist,path,straight,?_⟩
  intro hist' last' tr
  have eq := padded_collapse hs.has_t tr
  subst last'
  exact uniq hist' _ tr ready.continues

end Gasket.High
