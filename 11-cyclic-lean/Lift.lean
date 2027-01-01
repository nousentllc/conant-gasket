import Settlement
import High

/-!
# Parity of surviving histories

Assume a linear sweep expands each mixed basis state into exactly one
summand per possible one-sweep successor. Distinct histories can converge
to the same state. We keep the intermediate state in each history so the
uniqueness argument also rules out cancellations from such convergence.
-/

namespace Gasket.Settlement

variable {n : Nat} {I L : Type}

/-- Boundary states with a valid field and a second-order factor. -/
def Mixed (n : Nat) (s : High.State) : Prop :=
  High.Face.t ∈ s.axes ∧ s.axes.length = n ∧ s.wait < n

def pole (n : Nat) : High.State := ⟨0,List.replicate n High.Face.t⟩

def digits (w : Word n) := w.map (fun e => List.ofFn e)

def xorList (f : High.State → Space I) : List High.State → Space I
  | [] => nilv
  | a :: l => add (f a) (xorList f l)

/-- Local obligations on the encoding. The kernel generators may repeat.
For a single sweep each possible successor is counted once. -/
structure Lift (M : Model n I L) (enc : High.State → Space I) : Prop where
  corner : enc (pole n) = M.z
  kernel : ∀ x, M.project x = nilv →
    ∃ xs, (∀ s ∈ xs, Mixed n s) ∧ x = xorList enc xs
  step : ∀ s (e : Vec n), Mixed n s →
    ∃ xs : List High.State, xs.Nodup ∧
      (∀ u, u ∈ xs ↔ High.Sweep s (List.ofFn e) u) ∧
      M.step e (enc s) = xorList enc xs

namespace Lift
variable {M : Model n I L} {enc : High.State → Space I}
variable {s u : High.State}

private theorem mixed_next (hs : Mixed n s) {ds : List Bool} (sw : High.Sweep s ds u) :
    Mixed n u := by
  refine ⟨sw.preserves_t hs.1,sw.lengths.2.trans hs.2.1,?_⟩
  cases sw with
  | idle _ _ => exact hs.2.2
  | @run p m q p' m' q' d e b hm _ _ _ =>
    have len := hs.2.1
    have hp := List.length_pos_iff.mpr hm
    simp only [List.length_append] at len
    by_cases hq : q = []
    · simp only [ite_eq_left hq]
      omega
    · have hq' := List.length_pos_iff.mpr hq
      simp only [ite_eq_right hq]
      omega

private theorem const_digits (n : Nat) (b : Bool) :
    List.ofFn (fun _ : Fin n => b) = List.replicate n b := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.ofFn_succ, List.replicate_succ, ih]

theorem digits_finish (w : Word n) :
    digits (w ++ finish) = digits w ++ High.padding n := by
  simp [digits,finish,High.padding]
  exact ⟨const_digits n false, const_digits n true⟩

private theorem map_xor {g : Space I → Space L} (lin : Linear g)
    (f : High.State → Space I) (xs : List High.State) :
    g (xorList f xs) = xorList (fun s => g (f s)) xs := by
  induction xs with
  | nil => exact lin.zero
  | cons a xs ih => simp only [xorList,lin _ _,ih]

private theorem xor_closed {P : Space I → Prop} (zero : P nilv)
    (plus : ∀ x y, P x → P y → P (add x y)) {f : High.State → Space I}
    {xs : List High.State} (h : ∀ s ∈ xs, P (f s)) : P (xorList f xs) := by
  induction xs with
  | nil => exact zero
  | cons a xs ih =>
    obtain ⟨head,tail⟩ := List.forall_mem_cons.mp h
    exact plus _ _ head (ih tail)

private theorem xor_only {f : High.State → Space I} {xs : List High.State}
    (nd : xs.Nodup) (hu : u ∈ xs) (other : ∀ s ∈ xs, s ≠ u → f s = nilv) :
    xorList f xs = f u := by
  induction xs with
  | nil => simp at hu
  | cons a xs ih =>
    obtain ⟨no,unique⟩ := List.nodup_cons.mp nd
    obtain ⟨head,tail⟩ := List.forall_mem_cons.mp other
    rw [xorList]
    rcases List.mem_cons.mp hu with eq | h
    · subst a
      have dead : xorList f xs = nilv :=
        xor_closed (P := fun x => x = nilv) rfl
          (by rintro _ _ rfl rfl; simp)
          (fun s h => tail _ h (by rintro rfl; contradiction))
      rw [dead, add_nil]
    · rw [head (by rintro rfl; contradiction),nil_add,ih unique h tail]

/-- If every possible endpoint satisfies an additive property, so does
the action on the generating state, including when no history exists. -/
theorem run_closed (h : Lift M enc) {P : Space I → Prop} (zero : P nilv)
    (plus : ∀ x y, P x → P y → P (add x y)) (hs : Mixed n s) (w : Word n)
    (ends : ∀ hist u, High.Trace s (digits w) hist u → P (enc u)) :
    P (run M.step w (enc s)) := by
  induction w generalizing s with
  | nil => exact ends [] s .nil
  | cons e w ih =>
    obtain ⟨xs,_,mem,eq⟩ := h.step s e hs
    change P (run M.step w (M.step e (enc s)))
    rw [eq,map_xor (linRun M.stepLin w)]
    apply xor_closed zero plus
    intro u hu
    have sw := (mem u).mp hu
    exact ih (mixed_next hs sw) fun hist v tr => ends _ v (.cons sw tr)

theorem run_unique (h : Lift M enc) (hs : Mixed n s) (w : Word n)
    {hist : List High.State} {last : High.State} (path : High.Trace s (digits w) hist last)
    (uniq : ∀ hist' last', High.Trace s (digits w) hist' last' →
        hist' = hist ∧ last' = last) :
    run M.step w (enc s) = enc last := by
  induction w generalizing s hist with
  | nil => cases path; rfl
  | cons e w ih =>
    obtain ⟨xs,nd,mem,eq⟩ := h.step s e hs
    change run M.step w (M.step e (enc s)) = _
    rw [eq,map_xor (linRun M.stepLin w)]
    cases path with
    | @cons _ _ u _ history _ sw tail =>
      have alive := (mem u).mpr sw
      refine (xor_only nd alive ?_).trans ?_
      · intro v hv ne
        have step := (mem v).mp hv
        apply h.run_closed (P := fun x => x = nilv) rfl
            (by rintro _ _ rfl rfl; simp) (mixed_next hs step) w
        intro hist' last' tr
        exact False.elim (ne (List.cons.inj (uniq _ _ (.cons step tr)).1).1)
      · apply ih (mixed_next hs sw) tail
        intro hist' last' tr
        obtain ⟨he,hf⟩ := uniq _ _ (.cons sw tr)
        exact ⟨(List.cons.inj he).2,hf⟩

private theorem line_add (z x y : Space I)
    (hx : x = nilv ∨ x = z) (hy : y = nilv ∨ y = z) :
    add x y = nilv ∨ add x y = z := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> simp

/-- Arbitrary prefix followed by the four cleanup sweeps, on the kernel. -/
theorem padded (h : Lift M enc) (w : Word n) (x : Space I) (hx : M.project x = nilv) :
    run M.step (w ++ finish) x = nilv ∨ run M.step (w ++ finish) x = M.z := by
  obtain ⟨xs,hs,eq⟩ := h.kernel x hx
  rw [eq,map_xor (linRun M.stepLin _)]
  apply xor_closed (P := fun y => y = nilv ∨ y = M.z) (.inl rfl) (line_add _)
  intro s hmem
  have mixed := hs s hmem
  apply h.run_closed (P := fun y => y = nilv ∨ y = M.z) (.inl rfl) (line_add _) mixed
  intro hist u tr
  rw [digits_finish] at tr
  have last : u = pole n := High.padded_collapse mixed.1 tr
  exact .inr ((congrArg enc last).trans h.corner)

theorem cleanup (h : Lift M enc) (x : Space I) (hx : M.project x = nilv) :
    run M.step finish x = nilv ∨ run M.step finish x = M.z :=
  h.padded [] x hx

/-- Every prefix has exactly one surviving history after cleanup from a
ready generator. Hence the coefficient is one, even in characteristic two. -/
theorem readyHit (h : Lift M enc) (hs : High.Ready s) (len : s.axes.length = n)
    (w : Word n) : run M.step (w ++ finish) (enc s) = M.z := by
  obtain ⟨tail,ht⟩ := hs.2.1
  have mixed : Mixed n s := ⟨by simp [ht],len,by simp [hs.1,← len,ht]⟩
  have hd : ∀ ds ∈ digits w, ds.length = s.axes.length := by
    intro ds hds
    obtain ⟨e,_,rfl⟩ := List.mem_map.mp hds
    simp [len]
  obtain ⟨hist,path,_,uniq⟩ := High.unique_padded_trace hs (digits w) hd
  rw [len] at path uniq
  refine (h.run_unique mixed (w ++ finish) (hist := hist) (last := pole n) ?_ ?_).trans h.corner
  · rw [digits_finish]; exact path
  · rw [digits_finish]; exact uniq

end Lift
end Gasket.Settlement
