import Std

/-!
The rank-drop argument for a binary vector space, isolated from the
construction of the sweep matrices. No dimension is fixed by the proof.
-/
namespace Gasket

private def prependBit {n : Nat} (b : Bool) (x : Fin n → Bool) : Fin (n+1) → Bool :=
  Fin.cases (motive := fun _ => Bool) b x

private theorem prependBit_inj {n : Nat} (b : Bool) :
    Function.Injective (prependBit (n := n) b) := by
  intro x y e
  funext i
  simpa only [prependBit, Fin.cases_succ] using congrFun e i.succ

def bitTable : (n : Nat) → List (Fin n → Bool)
  | 0 => [fun _ => false]
  | n+1 => (bitTable n).map (prependBit false) ++ (bitTable n).map (prependBit true)

theorem in_bitTable {n : Nat} (x : Fin n → Bool) : x ∈ bitTable n := by
  induction n with
  | zero =>
    have e : x = fun _ => false := by funext i; exact Fin.elim0 i
    simp [bitTable, e]
  | succ n ih =>
    have e : prependBit (x 0) (fun i : Fin n => x i.succ) = x := by
      funext i
      cases i using Fin.cases <;> simp [prependBit]
    rw [bitTable, List.mem_append]
    cases b : x 0 with
    | false =>
      left
      exact List.mem_map.mpr ⟨_, ih _, b ▸ e⟩
    | true =>
      right
      exact List.mem_map.mpr ⟨_, ih _, b ▸ e⟩

private theorem map_inj_nodup {α β : Type} {l : List α} {f : α → β}
    (hl : l.Nodup) (hf : Function.Injective f) : (l.map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
  exact List.Pairwise.imp (fun h e => h (hf e)) hl

theorem bitTable_nodup (n : Nat) : (bitTable n).Nodup := by
  induction n with
  | zero => simp [bitTable]
  | succ n ih =>
    rw [bitTable, List.nodup_append]
    refine ⟨map_inj_nodup ih (prependBit_inj false),
      map_inj_nodup ih (prependBit_inj true), ?_⟩
    intro x hx y hy
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hy
    intro e
    have bad : false = true := congrFun e 0
    contradiction

private def bitEq {n : Nat} : DecidableEq (Fin n → Bool) :=
  fun x y => decidable_of_iff (∀ i, x i = y i) ⟨funext, fun e i => congrFun e i⟩

-- Avoid any arbitrary choice of representatives. Delete an occurrence
-- located by the proof of membership and recurse on the smaller list.
private theorem length_cover {α : Type} {l m : List α}
    (nd : l.Nodup) (sub : l ⊆ m) : l.length ≤ m.length := by
  induction l generalizing m with
  | nil => exact Nat.zero_le _
  | cons a l ih =>
    obtain ⟨na, nl⟩ := List.nodup_cons.mp nd
    obtain ⟨s, t, rfl⟩ := List.append_of_mem (sub (List.mem_cons.mpr (.inl rfl)))
    have smaller : l ⊆ (s ++ t) := by
      intro b hb
      apply List.mem_append.mpr
      have h := sub (List.mem_cons.mpr (.inr hb))
      rcases List.mem_append.mp h with h | h
      · exact .inl h
      · rcases List.mem_cons.mp h with h | h
        · exact False.elim (na (h ▸ hb))
        · exact .inr h
    have h := Nat.succ_le_succ (ih nl smaller)
    simpa only [List.length_append, List.length_cons, Nat.add_succ] using h

private theorem bit_surj {n : Nat} (F : (Fin n → Bool) → (Fin n → Bool))
    (hinj : Function.Injective F) (y : Fin n → Bool) : ∃ x, F x = y := by
  letI := bitEq (n := n)
  have hmem : y ∈ (bitTable n).map F := by
    apply Decidable.byContradiction
    intro h
    have hn := List.nodup_cons.mpr ⟨h, map_inj_nodup (bitTable_nodup n) hinj⟩
    have hle := length_cover (m := bitTable n) hn (fun {_} _ => in_bitTable _)
    rw [List.length_cons, List.length_map] at hle
    exact Nat.not_succ_le_self _ hle
  obtain ⟨x, _, e⟩ := List.mem_map.mp hmem
  exact ⟨x, e⟩

/-- Closure under XOR and the suffixes with optional complementation
suffices for all vectors. Consecutive suffixes differ at one index. -/
private theorem fromCuts {n : Nat} (hn : 0 < n) (P : (Fin n → Bool) → Prop)
    (add : ∀ x y : Fin n → Bool, P x → P y → P (fun i => x i ^^ y i))
    (cuts : ∀ (r : Fin n) (b : Bool), P (fun i => decide (r.val < i.val) ^^ b))
    (v : Fin n → Bool) : P v := by
  have tails (k : Nat) (hk : k ≤ n) : P (fun i => decide (k ≤ i.val)) := by
    cases k with
    | zero =>
      have e : (fun i : Fin n => decide (0 ≤ i.val)) =
          (fun i : Fin n => decide (n-1 < i.val) ^^ true) := by
        funext i
        have h : ¬ n-1 < i.val := Nat.not_lt_of_ge (Nat.le_sub_one_of_lt i.isLt)
        simp [h]
      rw [e]
      exact cuts ⟨n-1, Nat.sub_one_lt (Nat.ne_of_gt hn)⟩ true
    | succ k =>
      simpa only [Nat.succ_le_iff, Bool.xor_false] using cuts ⟨k, hk⟩ false
  have zero : P (fun _ => false) := by
    simpa only [Bool.xor_self] using add _ _ (tails 0 (Nat.zero_le _)) (tails 0 (Nat.zero_le _))
  have pulse (k : Nat) (hk : k < n) (b : Bool) :
      P (fun i => if i.val = k then b else false) := by
    cases b with
    | false => simpa using zero
    | true =>
      have e : (fun i : Fin n => if i.val = k then true else false) =
          (fun i : Fin n => decide (k ≤ i.val) ^^ decide (k+1 ≤ i.val)) := by
        funext i
        by_cases a : i.val = k
        · rw [ite_eq_left a, a, decide_eq_true (Nat.le_refl k),
            decide_eq_false (Nat.not_succ_le_self k), Bool.xor_false]
        by_cases d : k ≤ i.val
        · have d' : k+1 ≤ i.val := Nat.lt_of_le_of_ne d (Ne.symm a)
          simp [a, d, d']
        · have d' : ¬ k+1 ≤ i.val := fun H => d (Nat.le_of_lt H)
          simp [a, d, d']
      rw [e]
      exact add _ _ (tails k (Nat.le_of_lt hk)) (tails (k+1) hk)
  have build (k : Nat) (hk : k ≤ n) : P (fun i => if i.val < k then v i else false) := by
    induction k with
    | zero => simpa using zero
    | succ k ih =>
      let a : Fin n := ⟨k, hk⟩
      have e : (fun i : Fin n => if i.val < k+1 then v i else false) =
          (fun i : Fin n => (if i.val < k then v i else false) ^^
            (if i.val = k then v a else false)) := by
        funext i
        by_cases h : i.val = k
        · have hi : i = a := Fin.ext h
          subst i
          simp [a]
        · have h' : i.val < k+1 ↔ i.val < k :=
            ⟨fun H => Nat.lt_of_le_of_ne (Nat.le_of_lt_succ H) h,
             fun H => Nat.lt_succ_of_lt H⟩
          simp [h, h']
      rw [e]
      exact add _ _ (ih (Nat.le_of_lt hk)) (pulse k hk (v a))
  simpa only [Fin.isLt, ite_true] using build n (Nat.le_refl _)

private theorem bit_xor_cancel (a b : Bool) (h : (a ^^ b) = false) : a = b := by
  cases a <;> cases b <;> first | rfl | contradiction

/-- On the constants, the image before the last sweep has coordinates
`(F x, t x)`. Some suffix sweep, optionally preceded by the all-zero
sweep, kills a nonzero input. No invertibility assumption is necessary. -/
theorem rankDrop {n : Nat} (hn : 2 ≤ n)
    (F : (Fin n → Bool) → (Fin n → Bool)) (t : (Fin n → Bool) → Bool)
    (hF : ∀ (x y : Fin n → Bool) (i : Fin n),
      F (fun j => x j ^^ y j) i = (F x i ^^ F y i))
    (ht : ∀ x y : Fin n → Bool, t (fun j => x j ^^ y j) = (t x ^^ t y))
    (hne : ∃ x, t x = true) :
    ∃ x : Fin n → Bool, x ≠ (fun _ => false) ∧ ∃ r : Fin n, ∃ b : Bool,
      ∀ i : Fin n, F x i = (t x && (decide (r.val < i.val) ^^ b)) := by
  letI := bitEq (n := n)
  have npos : 0 < n := Nat.lt_of_lt_of_le (by decide : 0 < 2) hn
  let z : Fin n → Bool := fun _ => false
  let good : (Fin n → Bool) → Prop := fun x =>
    x ≠ z ∧ ∃ r : Fin n, ∃ b : Bool,
      ∀ i : Fin n, F x i = (t x && (decide (r.val < i.val) ^^ b))
  have exists_good : ∃ x, x ∈ bitTable n ∧ good x := by
    letI : DecidablePred good := by unfold good; infer_instance
    apply Decidable.byContradiction
    intro no
    have bad (x : Fin n → Bool) (hx : good x) : False := no ⟨x, in_bitTable x, hx⟩
    -- A collision of F gives a witness using the empty suffix alone.
    have inj : Function.Injective F := by
      intro x y eq
      apply Decidable.byContradiction
      intro ne
      apply bad (fun i => x i ^^ y i)
      constructor
      · intro h
        apply ne
        funext i
        exact bit_xor_cancel (x i) (y i) (congrFun h i)
      · refine ⟨⟨n-1, Nat.sub_one_lt (Nat.ne_of_gt npos)⟩, false, ?_⟩
        intro i
        have hi : ¬ n-1 < i.val := Nat.not_lt_of_ge (Nat.le_sub_one_of_lt i.isLt)
        rw [hF, eq]
        simp [hi]
    -- In the injective case the image of the kernel of t must contain
    -- every test vector. The suffix argument forces it to be the whole space.
    let P : (Fin n → Bool) → Prop := fun y => ∃ x, F x = y ∧ t x = false
    have add (x y : Fin n → Bool) (hx : P x) (hy : P y) :
        P (fun i => x i ^^ y i) := by
      obtain ⟨u, rfl, hu⟩ := hx
      obtain ⟨v, rfl, hv⟩ := hy
      refine ⟨fun i => u i ^^ v i, funext (hF u v), ?_⟩
      rw [ht, hu, hv]
      rfl
    have tz : t z = false := by
      simpa [z] using ht z z
    have cuts (r : Fin n) (b : Bool) : P (fun i => decide (r.val < i.val) ^^ b) := by
      obtain ⟨u, e⟩ := bit_surj F inj (fun i => decide (r.val < i.val) ^^ b)
      refine ⟨u, e, Bool.eq_false_iff.mpr ?_⟩
      intro tu
      apply bad u
      refine ⟨?_, r, b, ?_⟩
      · intro hu
        rw [hu, tz] at tu
        contradiction
      · intro i
        rw [tu, Bool.true_and]
        exact congrFun e i
    obtain ⟨v, hv⟩ := hne
    obtain ⟨u, e, hu⟩ := fromCuts npos P add cuts (F v)
    rw [inj e, hv] at hu
    contradiction
  obtain ⟨x, _, hx⟩ := exists_good
  exact ⟨x, hx⟩

end Gasket
