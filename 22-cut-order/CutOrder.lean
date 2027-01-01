import Grid
/-!
# The order of the cuts (Theorem 11.5 of the paper)

The model is `Gasket.Grid.visit`: one cut across axis `j` with digit `e` reads field `j`, which is
also the colour of the inserted sheet, and adds its running sum to field `j+1`.  Nothing in `visit`
asks for the cuts to come in any particular order.  Here a *schedule* `ax : Nat → Fin n` names the
axis of each cut and `w : List Bool` the digits.

* `CutOrder.part_a`      : an order that is not a rotation of `0,1,…,n-1`: every cell, along every
                           choice of digits, meets an odd sheet within the next `n` cuts.
* `CutOrder.part_a_never`: so for an even number of colours no cell is ever white.
* `CutOrder.fills`       : any periodic schedule with one word that makes the sums of order at most
                           two even has, for every power of two of colours, one word after which
                           every cell of every starting board is white.
* `CutOrder.part_b`, `CutOrder.part_c` : `0,1,2 / 0,2,1` in turn, and `0,1 / 1,0` in turn.
-/
namespace Gasket.CutOrder
open Sheet Machine Grid SeedProof Settlement
variable {n : Nat}

/-- Follow the schedule `ax` from time `t` with the digits `w`. -/
def follow (ax : Nat → Fin n) : Nat → List Bool → Cell n → Cell n
  | _, [], s => s
  | t, e :: w, s => follow ax (t+1) w (visit (ax t) e s)

/-- The same on the sums. -/
def mfollow (ax : Nat → Fin n) : Nat → List Bool → State n → State n
  | _, [], x => x
  | t, e :: w, x => mfollow ax (t+1) w (axis (ax t) e x)

theorem observe_follow (ax : Nat → Fin n) (t : Nat) (w : List Bool) (s : Cell n) :
    observe (follow ax t w s) = mfollow ax t w (observe s) := by
  induction w generalizing t s with
  | nil => rfl
  | cons e w ih => rw [follow,mfollow,ih,exact_visit]

theorem follow_append (ax : Nat → Fin n) (t : Nat) (u v : List Bool) (s : Cell n) :
    follow ax t (u ++ v) s = follow ax (t + u.length) v (follow ax t u s) := by
  induction u generalizing t s with
  | nil => rfl
  | cons e u ih =>
    rw [List.cons_append,follow,follow,ih,List.length_cons,
      show t+1+u.length = t+(u.length+1) by omega]

theorem mfollow_append (ax : Nat → Fin n) (t : Nat) (u v : List Bool) (x : State n) :
    mfollow ax t (u ++ v) x = mfollow ax (t + u.length) v (mfollow ax t u x) := by
  induction u generalizing t x with
  | nil => rfl
  | cons e u ih =>
    rw [List.cons_append,mfollow,mfollow,ih,List.length_cons,
      show t+1+u.length = t+(u.length+1) by omega]

/-- Every sheet ever inserted in the cell reached by `w`, or below it, vanishes modulo `M`. -/
def white (ax : Nat → Fin n) (M : Nat) (w : List Bool) (s : Cell n) : Prop :=
  ∀ u : List Bool, M ∣ color (follow ax 0 (w ++ u) s) (ax (w.length + u.length))

theorem color_eq (t : Cell n) (j : Fin n) : color t j = observe t j (Machine.origin n) :=
  (trivial_row _ _ _).symm

/-! ## Addresses -/

theorem at_same (q : Orders n) (i : Fin n) (a : Nat) : putAt q i a i = a := by simp [putAt]
theorem at_other (q : Orders n) {i k : Fin n} (a : Nat) (h : k ≠ i) : putAt q i a k = q k := by
  simp [putAt,h]
theorem at_twice (q : Orders n) (i : Fin n) (a b : Nat) : putAt (putAt q i a) i b = putAt q i b := by
  funext k; by_cases h : k = i <;> simp [putAt,h]
theorem at_comm (q : Orders n) {i k : Fin n} (ne : i ≠ k) (a b : Nat) :
    putAt (putAt q i a) k b = putAt (putAt q k b) i a := by
  funext x; unfold putAt; grind

theorem act_copy (j : Fin n) (f : Field n) (q : Orders n) :
    act j (child false) f q = f (putAt q j (q j / 2)) := by
  simp [act,child,line]

theorem act_add (j : Fin n) (f : Field n) (q : Orders n) :
    act j (child true) f q =
      X (line j q f) (q j / 2) + (if q j % 2 = 1 then f (putAt q j (q j / 2)) else 0) := by
  simp [act,child,line]

/-! ## Part (a): an order that is not a rotation -/

def Paired (i : Fin n) (f : Field n) : Prop :=
  ∀ q r, f (putAt q i (2*r)) % 2 = f (putAt q i (2*r+1)) % 2

theorem X_mod (f g : Jet) (h : ∀ t, f t % 2 = g t % 2) (r : Nat) : X f r % 2 = X g r % 2 := by
  induction r with
  | zero => rfl
  | succ r ih => rw [X,X,Nat.add_mod,ih,h r,← Nat.add_mod]

theorem paired_new (j : Fin n) (f : Field n) : Paired j (act j (child false) f) := by
  intro q r
  rw [act_copy,act_copy,at_twice,at_twice,at_same,at_same,
    show 2*r/2 = r by omega,show (2*r+1)/2 = r by omega]

theorem paired_copy {i k : Fin n} (ne : k ≠ i) {f : Field n} (h : Paired i f) :
    Paired i (act k (child false) f) := by
  intro q r
  rw [act_copy,act_copy,at_other _ _ ne,at_other _ _ ne,at_comm _ (Ne.symm ne),
    at_comm _ (Ne.symm ne)]
  exact h _ _

theorem paired_true {i k : Fin n} (ne : k ≠ i) {f : Field n} (h : Paired i f) :
    Paired i (act k (child true) f) := by
  intro q r
  have e (u t : Nat) : putAt (putAt q i u) k t = putAt (putAt q k t) i u :=
    at_comm _ (Ne.symm ne) _ _
  have x : X (line k (putAt q i (2*r)) f) (q k / 2) % 2 =
      X (line k (putAt q i (2*r+1)) f) (q k / 2) % 2 := by
    apply X_mod
    intro t
    unfold line
    rw [e,e]; exact h _ _
  have y : f (putAt (putAt q i (2*r)) k (q k / 2)) % 2 =
      f (putAt (putAt q i (2*r+1)) k (q k / 2)) % 2 := by
    rw [e,e]; exact h _ _
  rw [act_add,act_add,at_other _ _ ne,at_other _ _ ne]
  by_cases c : q k % 2 = 1
  · simp only [c,ite_true]
    rw [Nat.add_mod,x,y,← Nat.add_mod]
  · simp only [c,ite_false,Nat.add_zero]
    exact x

theorem paired_add {i : Fin n} {f g : Field n} (a : Paired i f) (b : Paired i g) :
    Paired i (addF f g) := by
  intro q r
  unfold addF
  rw [Nat.add_mod,a,b,← Nat.add_mod]

theorem X_paired (g : Jet) (h : ∀ r, g (2*r) % 2 = g (2*r+1) % 2) (k : Nat) :
    X g k % 2 = (k % 2 * g k) % 2 := by
  induction k with
  | zero => simp [X]
  | succ k ih =>
    rw [X]
    rcases Nat.mod_two_eq_zero_or_one k with c | c
    · have d : (k+1) % 2 = 1 := by omega
      have e : g k % 2 = g (k+1) % 2 := by
        have := h (k/2)
        rwa [show 2*(k/2) = k by omega] at this
      rw [c,Nat.zero_mul,Nat.zero_mod] at ih
      rw [d,Nat.one_mul,Nat.add_mod,ih,Nat.zero_add,Nat.mod_mod,e]
    · have d : (k+1) % 2 = 0 := by omega
      rw [c,Nat.one_mul] at ih
      rw [d,Nat.zero_mul,Nat.zero_mod,Nat.add_mod,ih]
      omega

/-- The board after a cut; it does not depend on the digit. -/
def stepB (j : Fin n) (b : Board n) : Board n := fun l =>
  if inc n j.val = l.val then addF (act j (child false) (b l)) (act j (child true) (b j))
  else act j (child false) (b l)

theorem visit_board (j : Fin n) (e : Bool) (s : Cell n) : (visit j e s).1 = stepB j s.1 := rfl
theorem visit_addr (j : Fin n) (e : Bool) (s : Cell n) :
    (visit j e s).2 = putAt s.2 j (2*s.2 j + e.toNat) := rfl

def boards (ax : Nat → Fin n) (b : Board n) : Nat → Board n
  | 0 => b
  | m+1 => stepB (ax m) (boards ax b m)

theorem follow_board (ax : Nat → Fin n) (w : List Bool) (b : Board n) :
    ∀ (t : Nat) (s : Cell n), s.1 = boards ax b t → (follow ax t w s).1 = boards ax b (t + w.length) := by
  induction w with
  | nil => intro t s h; exact h
  | cons e w ih =>
    intro t s h
    rw [follow,List.length_cons,show t+(w.length+1) = (t+1)+w.length by omega]
    apply ih
    rw [visit_board,h]; rfl

theorem follow_still (ax : Nat → Fin n) (j : Fin n) (w : List Bool) :
    ∀ (t : Nat) (s : Cell n), s.2 j = 0 → (∀ k, k < w.length → ax (t+k) ≠ j) →
      (follow ax t w s).2 j = 0 := by
  induction w with
  | nil => intro t s h _; exact h
  | cons e w ih =>
    intro t s h no
    rw [follow]
    apply ih
    · have c : j ≠ ax t := Ne.symm (by simpa using no 0 (by simp))
      rw [visit_addr,at_other _ _ c,h]
    · intro k hk
      rw [show t+1+k = t+(k+1) by omega]
      exact no (k+1) (by simpa using hk)

/-- The periodic schedule of one fixed order `o`. -/
def periodic (hn : 0 < n) (o : Fin n → Fin n) : Nat → Fin n := fun m => o ⟨m % n, Nat.mod_lt _ hn⟩

section PartA
variable (hn : 2 ≤ n) (o p : Fin n → Fin n) (op : ∀ a, o (p a) = a) (po : ∀ t, p (o t) = t)
  (turn : ∀ c : Nat, ∃ t : Fin n, (o t).val ≠ (c + t.val) % n)

local notation "ax" => periodic (n := n) (by omega : 0 < n) o

include po in
theorem pos_of (m : Nat) : (p (ax m)).val = m % n := by
  unfold periodic; rw [po]

include op po turn in
/-- Just before an axis is cut again, the field it reads is paired along it. -/
theorem paired_again (b : Board n) (m : Nat) :
    Paired (ax m) (boards ax b (m+n) (ax m)) := by
  have n0 : 0 < n := by omega
  let i := ax m
  let c := m % n
  have cl : c < n := Nat.mod_lt _ n0
  have pi : (p i).val = c := pos_of hn o p po m
  -- `d a` is how many cuts after time `m` the axis `a` comes
  let d : Fin n → Nat := fun a => ((p a).val + n - c) % n
  have dlt (a) : d a < n := Nat.mod_lt _ n0
  have when_ (a : Fin n) : ax (m + d a) = a := by
    have h : (m + d a) % n = (p a).val := by
      have pl : (p a).val < n := (p a).isLt
      show (m + ((p a).val + n - c) % n) % n = (p a).val
      rw [Nat.add_mod,Nat.mod_mod,← Nat.add_mod]
      rw [Nat.add_mod]
      rw [show m % n = c from rfl]
      have q : ((p a).val + n - c) % n = if c ≤ (p a).val then (p a).val - c else (p a).val + n - c := by
        split
        · rw [show (p a).val + n - c = ((p a).val - c) + n by omega,Nat.add_mod_right,
            Nat.mod_eq_of_lt (by omega)]
        · exact Nat.mod_eq_of_lt (by omega)
      rw [q]
      split
      · rw [show c + ((p a).val - c) = (p a).val by omega,Nat.mod_eq_of_lt pl]
      · rw [show c + ((p a).val + n - c) = (p a).val + n by omega,Nat.add_mod_right,Nat.mod_eq_of_lt pl]
    unfold periodic
    have e : (⟨(m + d a) % n, Nat.mod_lt _ n0⟩ : Fin n) = p a := Fin.ext h
    rw [e,op]
  have dself : d i = 0 := by
    show ((p i).val + n - c) % n = 0
    rw [pi,show c + n - c = n by omega,Nat.mod_self]
  have dzero (a : Fin n) (h : d a = 0) : a = i := by
    have := when_ a; rw [h,Nat.add_zero] at this; exact this.symm
  have dat (t : Nat) (ht : t < n) : d (ax (m+t)) = t := by
    show ((p (ax (m+t))).val + n - c) % n = t
    rw [pos_of hn o p po,Nat.add_mod,Nat.mod_eq_of_lt ht,show m % n = c from rfl]
    by_cases h : c + t < n
    · rw [Nat.mod_eq_of_lt h,show c+t+n-c = t+n by omega,Nat.add_mod_right,Nat.mod_eq_of_lt ht]
    · have w : (c+t) % n = c+t-n := by
        rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (show c+t-n < n by omega)]
      rw [w,show c+t-n+n-c = t by omega,Nat.mod_eq_of_lt ht]
  -- the axis `r` places after `i` in the natural numbering
  let A : Nat → Fin n := fun r => ⟨(i.val + r) % n, Nat.mod_lt _ n0⟩
  have Afull : A n = i := Fin.ext (by
    show (i.val + n) % n = i.val
    rw [Nat.add_mod_right,Nat.mod_eq_of_lt i.isLt])
  have succ (a : Fin n) (r : Nat) (h : a = A r) (l : Fin n) (hl : inc n a.val = l.val) :
      l = A (r+1) := by
    apply Fin.ext
    have step : inc n a.val = (a.val + 1) % n := by
      unfold inc; split
      · rw [show a.val+1 = n by omega,Nat.mod_self]
      · have := a.isLt; rw [Nat.mod_eq_of_lt (by omega)]
    rw [← hl,step,h]
    show ((i.val + r) % n + 1) % n = (i.val + (r+1)) % n
    rw [Nat.mod_add_mod,Nat.add_assoc]
  let Good : Nat → Fin n → Prop := fun t l =>
    ∃ r, 1 ≤ r ∧ r ≤ n ∧ l = A r ∧ (∀ s, 1 ≤ s → s < r → d (A s) < t) ∧
      (∀ s, 1 ≤ s → s+1 < r → d (A s) < d (A (s+1)))
  have inv : ∀ t, 1 ≤ t → t ≤ n → ∀ l, ¬ Paired i (boards ax b (m+t) l) → Good t l := by
    intro t t1
    obtain ⟨t,rfl⟩ : ∃ k, t = k+1 := ⟨t-1,by omega⟩
    clear t1
    induction t with
    | zero =>
      intro _ l bad
      have e : boards ax b (m+1) = stepB i (boards ax b m) := rfl
      rw [e] at bad
      unfold stepB at bad
      split at bad
      case isFalse => exact absurd (paired_new _ _) bad
      case isTrue h =>
        have Ai : i = A 0 := Fin.ext (by
          show i.val = (i.val + 0) % n
          rw [Nat.add_zero,Nat.mod_eq_of_lt i.isLt])
        exact ⟨1,Nat.le_refl _,by omega,succ i 0 Ai l h,
          fun s a z => by omega,fun s a z => by omega⟩
    | succ t ih =>
      intro tn l bad
      have t1 : 1 ≤ t+1 := by omega
      have tl : t+1 < n := by omega
      let a := ax (m+(t+1))
      have da : d a = t+1 := dat (t+1) tl
      have ne : a ≠ i := by
        intro h; rw [h,dself] at da; omega
      have e : boards ax b (m+(t+1+1)) = stepB a (boards ax b (m+(t+1))) := rfl
      rw [e] at bad
      have keep (l) (h : Good (t+1) l) : Good (t+1+1) l := by
        obtain ⟨r,r1,rn,rl,lt,chain⟩ := h
        exact ⟨r,r1,rn,rl,fun s x y => Nat.lt_succ_of_lt (lt s x y),chain⟩
      unfold stepB at bad
      split at bad
      case isFalse => exact keep l (ih (by omega) l (fun h => bad (paired_copy ne h)))
      case isTrue hl =>
        by_cases hA : Paired i (boards ax b (m+(t+1)) l)
        · have hB : ¬ Paired i (boards ax b (m+(t+1)) a) :=
            fun h => bad (paired_add (paired_copy ne hA) (paired_true ne h))
          obtain ⟨r,r1,rn,ra,lt,chain⟩ := ih (by omega) a hB
          have rl : r < n := by
            rcases Nat.lt_or_ge r n with h | h
            · exact h
            · have : r = n := by omega
              rw [this,Afull] at ra; exact absurd ra ne
          refine ⟨r+1,by omega,by omega,succ a r ra l hl,?_,?_⟩
          · intro s s1 sr
            rcases Nat.lt_or_ge s r with h | h
            · exact Nat.lt_succ_of_lt (lt s s1 h)
            · have : s = r := by omega
              rw [this,← ra,da]; omega
          · intro s s1 sr
            rcases Nat.lt_or_ge (s+1) r with h | h
            · exact chain s s1 h
            · have e1 : s+1 = r := by omega
              rw [e1,← ra,da]
              exact lt s s1 (by omega)
        · exact keep l (ih (by omega) l hA)
  apply Classical.byContradiction
  intro bad
  obtain ⟨r,r1,rn,ra,lt,chain⟩ := inv n (by omega) (Nat.le_refl _) i bad
  have full : r = n := by
    have h : i.val = (i.val + r) % n := congrArg Fin.val ra
    rcases Nat.lt_or_ge r n with c1 | c1
    · have := i.isLt
      by_cases c2 : i.val + r < n
      · rw [Nat.mod_eq_of_lt c2] at h; omega
      · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)] at h; omega
    · omega
  rw [full] at rn lt chain
  -- the offsets are strictly increasing, so the order after `i` is the natural one
  have low : ∀ s, 1 ≤ s → s < n → s ≤ d (A s) := by
    intro s s1
    obtain ⟨s,rfl⟩ : ∃ k, s = k+1 := ⟨s-1,by omega⟩
    clear s1
    induction s with
    | zero =>
      intro h
      rcases Nat.eq_zero_or_pos (d (A 1)) with z | z
      · have h1 : (i.val + 1) % n = i.val := congrArg Fin.val (dzero _ z)
        have := i.isLt
        by_cases c2 : i.val + 1 < n
        · rw [Nat.mod_eq_of_lt c2] at h1; omega
        · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)] at h1; omega
      · exact z
    | succ s ih =>
      intro h
      have := ih (by omega)
      have := chain (s+1) (by omega) h
      omega
  have high : ∀ k s, 1 ≤ s → s + k + 1 = n → d (A s) + k + 1 ≤ n := by
    intro k
    induction k with
    | zero =>
      intro s s1 h
      have := lt s s1 (by omega)
      omega
    | succ k ih =>
      intro s s1 h
      have := ih (s+1) (by omega) (by omega)
      have := chain s s1 (by omega)
      omega
  have exact_ : ∀ s, s < n → d (A s) = s := by
    intro s h
    rcases Nat.eq_zero_or_pos s with z | z
    · rw [z]
      have e : A 0 = i := Fin.ext (by
        show (i.val + 0) % n = i.val
        rw [Nat.add_zero,Nat.mod_eq_of_lt i.isLt])
      rw [e,dself]
    · have := low s z h
      have := high (n-1-s) s z (by omega)
      omega
  obtain ⟨t,ht⟩ := turn (i.val + n - c)
  apply ht
  have tl := t.isLt
  let s := (t.val + n - c) % n
  have sl : s < n := Nat.mod_lt _ n0
  have sq : s = if c ≤ t.val then t.val - c else t.val + n - c := by
    show (t.val + n - c) % n = _
    split
    · rw [show t.val + n - c = (t.val - c) + n by omega,Nat.add_mod_right,Nat.mod_eq_of_lt (by omega)]
    · exact Nat.mod_eq_of_lt (by omega)
  have h1 : ax (m+s) = A s := by
    have := when_ (A s); rwa [exact_ s sl] at this
  have h2 : ax (m+s) = o t := by
    unfold periodic
    congr 1
    apply Fin.ext
    show (m+s) % n = t.val
    rw [Nat.add_mod,Nat.mod_eq_of_lt sl,show m % n = c from rfl,sq]
    split
    · rw [show c + (t.val - c) = t.val by omega,Nat.mod_eq_of_lt tl]
    · rw [show c + (t.val + n - c) = t.val + n by omega,Nat.add_mod_right,Nat.mod_eq_of_lt tl]
  have h3 : (o t).val = (i.val + s) % n := by rw [← h2,h1]
  rw [h3,show i.val + n - c + t.val = i.val + (t.val + n - c) by omega]
  show (i.val + (t.val + n - c) % n) % n = _
  rw [Nat.add_mod_mod]

/-- The cell reached from the blank cube by the digits `w`. -/
local notation "cell" w => follow (periodic (n := n) (by omega : 0 < n) o) 0 w (blank n)

include op po turn in
/-- At the cut that comes next, the running sum of the field read is determined modulo two by
the value in the cell itself. -/
theorem local_ (w : List Bool) :
    X (line (ax w.length) (cell w).2 ((cell w).1 (ax w.length))) ((cell w).2 (ax w.length)) % 2 =
      ((cell w).2 (ax w.length) % 2 * (cell w).1 (ax w.length) (cell w).2) % 2 := by
  have n0 : 0 < n := by omega
  rcases Nat.lt_or_ge w.length n with h | h
  · have z : (cell w).2 (ax w.length) = 0 := by
      apply follow_still
      · rfl
      · intro k hk same
        rw [Nat.zero_add] at same
        have a := pos_of hn o p po k
        have b := pos_of hn o p po w.length
        rw [same,b,Nat.mod_eq_of_lt h,Nat.mod_eq_of_lt (by omega)] at a
        omega
    rw [z]; simp [X]
  · obtain ⟨m,hm⟩ : ∃ m, w.length = m + n := ⟨w.length - n,by omega⟩
    have same : ax w.length = ax m := by
      unfold periodic
      congr 1
      apply Fin.ext
      show w.length % n = m % n
      rw [hm,Nat.add_mod_right]
    have pr : Paired (ax w.length) ((cell w).1 (ax w.length)) := by
      have e : (cell w).1 = boards ax (blank n).1 w.length := by
        have := follow_board ax w (blank n).1 0 (blank n) rfl
        rwa [Nat.zero_add] at this
      rw [e,same,hm]
      exact paired_again hn o p op po turn _ m
    rw [X_paired _ (fun r => pr _ r)]
    unfold line
    rw [self]

def odd_ (s : Cell n) (l : Fin n) : Nat := s.1 l s.2 % 2

theorem visit_value (j : Fin n) (e : Bool) (s : Cell n) (l : Fin n) :
    (visit j e s).1 l (visit j e s).2 =
      if inc n j.val = l.val then
        s.1 l s.2 + (X (line j s.2 (s.1 j)) (s.2 j) + (if e then s.1 j s.2 else 0))
      else s.1 l s.2 := by
  have half : (2*s.2 j + e.toNat)/2 = s.2 j := by cases e <;> simp <;> omega
  have copy (f : Field n) : act j (child false) f (visit j e s).2 = f s.2 := by
    rw [act_copy,visit_addr,at_same,at_twice,half,self]
  have add (f : Field n) : act j (child true) f (visit j e s).2 =
      X (line j s.2 f) (s.2 j) + (if e then f s.2 else 0) := by
    have hl : line j (putAt s.2 j (2*s.2 j + e.toNat)) f = line j s.2 f := by
      funext r; unfold line; rw [at_twice]
    rw [act_add,visit_addr,at_same,at_twice,half,self,hl]
    cases e <;> simp [Nat.add_mod]
  rw [visit_board]
  unfold stepB
  split
  · unfold addF; rw [copy,add]
  · rw [copy]

theorem inc_ne (hn : 2 ≤ n) (j : Fin n) : inc n j.val ≠ j.val := by
  have := j.isLt
  unfold inc; split <;> omega

include op po turn in
theorem cut_value (w : List Bool) (e : Bool) (l : Fin n) :
    odd_ (cell (w ++ [e])) l =
      if inc n (ax w.length).val = l.val then
        (odd_ (cell w) l + (((cell w).2 (ax w.length) + e.toNat) % 2) * odd_ (cell w) (ax w.length)) % 2
      else odd_ (cell w) l := by
  have one : (cell (w ++ [e])) = visit (ax w.length) e (cell w) := by
    rw [follow_append,Nat.zero_add]; rfl
  unfold odd_
  rw [one,visit_value]
  split
  case isFalse => rfl
  case isTrue =>
    have h := local_ hn o p op po turn w
    generalize X (line (ax w.length) (cell w).2 ((cell w).1 (ax w.length)))
      ((cell w).2 (ax w.length)) = S at h ⊢
    generalize (cell w).2 (ax w.length) = q at h ⊢
    generalize (cell w).1 (ax w.length) (cell w).2 = v at h ⊢
    generalize (cell w).1 l (cell w).2 = u
    rcases Nat.mod_two_eq_zero_or_one q with a | a <;>
      rcases Nat.mod_two_eq_zero_or_one v with c | c <;>
      cases e <;>
      simp [a,c,Nat.add_mod] at h ⊢ <;> omega

include op po turn in
theorem never_dark (w : List Bool) : ∃ l, odd_ (cell w) l ≠ 0 := by
  have n0 : 0 < n := by omega
  have main : ∀ k (w : List Bool), w.length = k → ∃ l, odd_ (cell w) l ≠ 0 := by
    intro k
    induction k with
    | zero =>
      intro w h
      rw [List.length_eq_zero_iff] at h
      subst h
      exact ⟨⟨0,n0⟩,by simp [follow,odd_,blank]⟩
    | succ k ih =>
      intro w h
      have ne : w ≠ [] := by intro c; simp [c] at h
      obtain ⟨u,e,rfl⟩ : ∃ u e, w = u ++ [e] :=
        ⟨w.dropLast,w.getLast ne,(List.dropLast_concat_getLast ne).symm⟩
      have hu : u.length = k := by simpa using h
      apply Classical.byContradiction
      intro no
      have z (l) : odd_ (cell (u ++ [e])) l = 0 :=
        Classical.byContradiction (fun c => no ⟨l,c⟩)
      obtain ⟨l0,nz⟩ := ih u hu
      have other (l : Fin n) (c : inc n (ax u.length).val ≠ l.val) : odd_ (cell u) l = 0 := by
        have := z l
        rw [cut_value hn o p op po turn,ite_eq_right c] at this
        exact this
      have src := other (ax u.length) (inc_ne hn _)
      apply nz
      by_cases c : inc n (ax u.length).val = l0.val
      · have := z l0
        rw [cut_value hn o p op po turn,ite_eq_left c,src,Nat.mul_zero,Nat.add_zero] at this
        have lt : odd_ (cell u) l0 < 2 := Nat.mod_lt _ (by omega)
        rwa [Nat.mod_eq_of_lt lt] at this
      · exact other l0 c
  exact main _ w rfl

include op po turn in
/-- **Theorem 11.5(a).**  The order is not a rotation of the natural one.  Then from every cell of
the blank cube, whatever the next `n` digits `u`, one of the next `n` sheets is odd. -/
theorem part_a (w u : List Bool) (len : u.length = n) :
    ∃ k, k < n ∧ color (cell (w ++ u.take k)) (ax (w.length + k)) % 2 = 1 := by
  have n0 : 0 < n := by omega
  apply Classical.byContradiction
  intro no
  have dark (k) (h : k < n) : odd_ (cell (w ++ u.take k)) (ax (w.length + k)) = 0 := by
    rcases Nat.mod_two_eq_zero_or_one (color (cell (w ++ u.take k)) (ax (w.length + k))) with c | c
    · exact c
    · exact absurd ⟨k,h,c⟩ no
  have len_ (k) (h : k ≤ n) : (w ++ u.take k).length = w.length + k := by
    rw [List.length_append,List.length_take,len,Nat.min_eq_left h]
  have same : ∀ k, k ≤ n → ∀ l, odd_ (cell (w ++ u.take k)) l = odd_ (cell w) l := by
    intro k
    induction k with
    | zero => intro _ l; simp
    | succ k ih =>
      intro h l
      have kl : k < u.length := by omega
      have split_ : w ++ u.take (k+1) = (w ++ u.take k) ++ [u[k]] := by
        rw [List.take_succ_eq_append_getElem kl,List.append_assoc]
      rw [split_,cut_value hn o p op po turn,len_ k (by omega),dark k (by omega),Nat.mul_zero,
        Nat.add_zero]
      split
      · rw [show odd_ (cell (w ++ u.take k)) l % 2 = odd_ (cell (w ++ u.take k)) l from
          Nat.mod_eq_of_lt (Nat.mod_lt _ (by omega))]
        exact ih (by omega) l
      · exact ih (by omega) l
  obtain ⟨l,nz⟩ := never_dark hn o p op po turn w
  apply nz
  -- every axis is cut among the next `n` cuts
  let c := w.length % n
  have cl : c < n := Nat.mod_lt _ n0
  let k := ((p l).val + n - c) % n
  have kl : k < n := Nat.mod_lt _ n0
  have hit : ax (w.length + k) = l := by
    have pl := (p l).isLt
    have kq : k = if c ≤ (p l).val then (p l).val - c else (p l).val + n - c := by
      show ((p l).val + n - c) % n = _
      split
      · rw [show (p l).val + n - c = ((p l).val - c) + n by omega,Nat.add_mod_right,
          Nat.mod_eq_of_lt (by omega)]
      · exact Nat.mod_eq_of_lt (by omega)
    have h : (w.length + k) % n = (p l).val := by
      rw [Nat.add_mod,Nat.mod_eq_of_lt kl,show w.length % n = c from rfl,kq]
      split
      · rw [show c + ((p l).val - c) = (p l).val by omega,Nat.mod_eq_of_lt pl]
      · rw [show c + ((p l).val + n - c) = (p l).val + n by omega,Nat.add_mod_right,Nat.mod_eq_of_lt pl]
    unfold periodic
    have e : (⟨(w.length + k) % n, Nat.mod_lt _ n0⟩ : Fin n) = p l := Fin.ext h
    rw [e,op]
  rw [← same k (by omega) l]
  have := dark k kl
  rwa [hit] at this

include op po turn in
/-- So with an even number of colours no cell of the blank cube is ever white. -/
theorem part_a_never (M : Nat) (even : 2 ∣ M) (w : List Bool) : ¬ white ax M w (blank n) := by
  intro h
  obtain ⟨k,kl,odd1⟩ := part_a hn o p op po turn w (List.replicate n false) (by simp)
  have := Nat.dvd_trans even (h ((List.replicate n false).take k))
  rw [List.length_take,List.length_replicate,Nat.min_eq_left (by omega)] at this
  omega

end PartA

/-! ## Parts (b) and (c): lifting a word that works modulo two -/

/-- Every sum of order at most `h` along each axis is divisible by `M`. -/
def Low (h M : Nat) (x : State n) : Prop := ∀ l (y : Orders n), (∀ i, y i ≤ h) → M ∣ x l y

def Even_ (a : Fin n → Nat) (x : State n) : Prop := ∀ l (y : Orders n), (∀ i, y i ≤ a i) → 2 ∣ x l y

theorem put_le (y : Orders n) (j : Fin n) (r : Nat) (a : Fin n → Nat) (hy : ∀ i, i ≠ j → y i ≤ a i)
    (hr : r ≤ a j) : ∀ i, putAt y j r i ≤ a i := by
  intro i
  by_cases c : i = j
  · rw [c,at_same]; exact hr
  · rw [at_other _ _ c]; exact hy i c

theorem row_closed (b : Bool) (j : Nat) (e : Bool) (g : Jet) (h : Nat) (jl : j ≤ h)
    (hg : ∀ r, r ≤ h → 2^h ∣ g r) : 2^h ∣ row b j e g := by
  obtain ⟨q,hq⟩ := leading b j e g (2^h) (fun i hi => hg i (by cases b <;> simp [offset] at hi <;> omega))
  rw [hq]
  apply Nat.dvd_add _ (Nat.dvd_mul_right _ _)
  rcases Nat.lt_or_ge h (j + offset b) with c | c
  · have : h = j := by cases b <;> simp [offset] at c <;> omega
    rw [this]; exact Nat.dvd_mul_right _ _
  · exact Nat.dvd_trans (hg _ c) (Nat.dvd_mul_left _ _)

/-- The sums of order at most `h` are closed modulo `2^h`. -/
theorem low_cut (h : Nat) (j : Fin n) (e : Bool) (x : State n) (hx : Low h (2^h) x) :
    Low h (2^h) (axis j e x) := by
  intro l y hy
  have g (f : Fin n) (r : Nat) (hr : r ≤ h) : 2^h ∣ x f (putAt y j r) :=
    hx f _ (put_le y j r (fun _ => h) (fun i _ => hy i) hr)
  unfold axis
  apply Nat.dvd_add (row_closed _ _ _ _ h (hy j) (g l))
  split
  · exact row_closed _ _ _ _ h (hy j) (g j)
  · exact Nat.dvd_zero _

theorem low_follow (ax : Nat → Fin n) (h t : Nat) (w : List Bool) (x : State n)
    (hx : Low h (2^h) x) : Low h (2^h) (mfollow ax t w x) := by
  induction w generalizing t x with
  | nil => exact hx
  | cons e w ih => exact ih _ _ (low_cut h _ _ _ hx)

/-- One cut doubles, less one, the orders along its axis up to which everything is even. -/
theorem even_cut (a : Fin n → Nat) (j : Fin n) (e : Bool) (x : State n) (aj : 1 ≤ a j)
    (hx : Even_ a x) : Even_ (putAt a j (2*a j - 1)) (axis j e x) := by
  intro l y hy
  have yj : y j ≤ 2*a j - 1 := by have := hy j; rwa [at_same] at this
  have g (f : Fin n) (r : Nat) (hr : r ≤ a j) : 2 ∣ x f (putAt y j r) := by
    apply hx f
    apply put_le y j r a _ hr
    intro i c
    have := hy i; rwa [at_other _ _ c] at this
  unfold axis
  apply Nat.dvd_add
  · apply contraction
    intro i hi
    exact g l i (by simp [offset] at hi; omega)
  · split
    · apply contraction
      intro i hi
      exact g j i (by simp [offset] at hi; omega)
    · exact Nat.dvd_zero _

def grow (ax : Nat → Fin n) : Nat → Nat → (Fin n → Nat) → (Fin n → Nat)
  | _, 0, a => a
  | t, k+1, a => grow ax (t+1) k (putAt a (ax t) (2*a (ax t) - 1))

theorem grow_le (ax : Nat → Fin n) (k : Nat) :
    ∀ (t : Nat) (a : Fin n → Nat), (∀ i, 1 ≤ a i) → ∀ i, a i ≤ grow ax t k a i := by
  induction k with
  | zero => intro t a _ i; exact Nat.le_refl _
  | succ k ih =>
    intro t a pos i
    have step (i) : a i ≤ putAt a (ax t) (2*a (ax t) - 1) i := by
      by_cases c : i = ax t
      · rw [c,at_same]; have := pos (ax t); omega
      · rw [at_other _ _ c]; exact Nat.le_refl _
    exact Nat.le_trans (step i) (ih (t+1) _ (fun i => Nat.le_trans (pos i) (step i)) i)

theorem grow_add (ax : Nat → Fin n) (k m : Nat) :
    ∀ (t : Nat) (a : Fin n → Nat), grow ax t (k+m) a = grow ax (t+k) m (grow ax t k a) := by
  induction k with
  | zero => intro t a; rw [Nat.zero_add]; rfl
  | succ k ih =>
    intro t a
    rw [show k+1+m = (k+m)+1 by omega,grow,ih,grow,show t+1+k = t+(k+1) by omega]

theorem even_zeros (ax : Nat → Fin n) (k : Nat) :
    ∀ (t : Nat) (a : Fin n → Nat) (x : State n), (∀ i, 1 ≤ a i) → Even_ a x →
      Even_ (grow ax t k a) (mfollow ax t (List.replicate k false) x) := by
  induction k with
  | zero => intro t a x _ h; exact h
  | succ k ih =>
    intro t a x pos h
    rw [grow,List.replicate_succ,mfollow]
    apply ih
    · intro i
      by_cases c : i = ax t
      · rw [c,at_same]; have := pos (ax t); omega
      · rw [at_other _ _ c]; exact pos i
    · exact even_cut a _ _ _ (pos _) h

section Periodic
variable (ax : Nat → Fin n) (P : Nat) (per : ∀ t, ax (t+P) = ax t) (all : ∀ i, ∃ t, t < P ∧ ax t = i)

include per in
theorem per_mul (k t : Nat) : ax (t + k*P) = ax t := by
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.succ_mul,← Nat.add_assoc,per,ih]

include per in
theorem per_dvd {L : Nat} (h : P ∣ L) (t : Nat) : ax (L + t) = ax t := by
  obtain ⟨k,rfl⟩ := h
  rw [Nat.add_comm,Nat.mul_comm,per_mul ax P per]

include per in
theorem follow_phase {L : Nat} (h : P ∣ L) (w : List Bool) (s : Cell n) :
    follow ax L w s = follow ax 0 w s := by
  have main : ∀ (w : List Bool) (t : Nat) (s : Cell n), follow ax (L+t) w s = follow ax t w s := by
    intro w
    induction w with
    | nil => intros; rfl
    | cons e w ih =>
      intro t s
      rw [follow,follow,per_dvd ax P per h,Nat.add_assoc,ih]
  simpa using main w 0 s

include per in
theorem mfollow_phase {L : Nat} (h : P ∣ L) (w : List Bool) (x : State n) :
    mfollow ax L w x = mfollow ax 0 w x := by
  have main : ∀ (w : List Bool) (t : Nat) (x : State n), mfollow ax (L+t) w x = mfollow ax t w x := by
    intro w
    induction w with
    | nil => intros; rfl
    | cons e w ih =>
      intro t x
      rw [mfollow,mfollow,per_dvd ax P per h,Nat.add_assoc,ih]
  simpa using main w 0 x

include per all in
/-- After `k` periods of zeros, whatever is even up to order two is even up to order `2+k`. -/
theorem grow_periods (k : Nat) : ∀ i, 2+k ≤ grow ax 0 (k*P) (fun _ => 2) i := by
  induction k with
  | zero => intro i; rw [Nat.zero_mul]; exact Nat.le_refl 2
  | succ k ih =>
    intro i
    obtain ⟨τ,τl,hτ⟩ := all i
    let a := grow ax 0 (k*P) (fun _ => 2)
    have apos (j) : 1 ≤ a j := by have := ih j; show 1 ≤ grow ax 0 (k*P) (fun _ => 2) j; omega
    have split_ : (k+1)*P = k*P + (τ + (1 + (P-τ-1))) := by rw [Nat.succ_mul]; omega
    rw [split_,grow_add,grow_add,grow_add,Nat.zero_add]
    let b := grow ax (k*P) τ a
    have ab (j) : a j ≤ b j := grow_le ax τ _ a apos j
    have at_ : ax (k*P + τ) = i := by rw [Nat.add_comm,per_mul ax P per,hτ]
    have e : grow ax (k*P+τ) 1 b = putAt b i (2*b i - 1) := by rw [grow,at_]; rfl
    show 2+(k+1) ≤ grow ax (k*P+τ+1) (P-τ-1) (grow ax (k*P+τ) 1 b) i
    rw [e]
    have bi : 2+k ≤ b i := Nat.le_trans (ih i) (ab i)
    have bpos (j) : 1 ≤ putAt b i (2*b i - 1) j := by
      by_cases c : j = i
      · rw [c,at_same]; omega
      · rw [at_other _ _ c]; exact Nat.le_trans (apos j) (ab j)
    refine Nat.le_trans ?_ (grow_le ax _ _ _ bpos i)
    rw [at_same]; omega

theorem row_smul (b : Bool) (j : Nat) (e : Bool) (c : Nat) (g : Jet) :
    row b j e (fun r => c * g r) = c * row b j e g := by
  induction c with
  | zero => simp [null]
  | succ c ih =>
    have split_ : (fun r => (c+1) * g r) = plus (fun r => c * g r) g := by
      funext r; unfold plus; rw [Nat.succ_mul]
    rw [split_,additive,ih,Nat.succ_mul]

def comb (c : Nat) (y v : State n) : State n := fun l q => c * y l q + v l q

theorem axis_comb (j : Fin n) (e : Bool) (c : Nat) (y v : State n) :
    axis j e (comb c y v) = comb c (axis j e y) (axis j e v) := by
  funext l q
  have k (b : Bool) (f : Fin n) : row b (q j) e (fun r => comb c y v f (putAt q j r)) =
      c * row b (q j) e (fun r => y f (putAt q j r)) + row b (q j) e (fun r => v f (putAt q j r)) := by
    have split_ : (fun r => comb c y v f (putAt q j r)) =
        plus (fun r => c * y f (putAt q j r)) (fun r => v f (putAt q j r)) := rfl
    rw [split_,additive,row_smul]
  show row false (q j) e (fun r => comb c y v l (putAt q j r)) +
        (if inc n j.val = l.val then row true (q j) e (fun r => comb c y v j (putAt q j r)) else 0) =
      c * axis j e y l q + axis j e v l q
  unfold axis
  rw [k,k]
  by_cases t : inc n j.val = l.val
  · simp only [t,ite_true,Nat.mul_add]; omega
  · simp only [t,ite_false,Nat.add_zero]

theorem mfollow_comb (t : Nat) (w : List Bool) (c : Nat) (y v : State n) :
    mfollow ax t w (comb c y v) = comb c (mfollow ax t w y) (mfollow ax t w v) := by
  induction w generalizing t y v with
  | nil => rfl
  | cons e w ih => rw [mfollow,mfollow,mfollow,axis_comb,ih]

def rep (k : Nat) (u : List Bool) : List Bool := (List.replicate k u).flatten

theorem rep_succ (k : Nat) (u : List Bool) : rep (k+1) u = rep k u ++ u := by
  unfold rep; rw [List.replicate_succ',List.flatten_append]; simp

theorem rep_length (k : Nat) (u : List Bool) : (rep k u).length = k * u.length := by
  induction k with
  | zero => simp [rep]
  | succ k ih => rw [rep_succ,List.length_append,ih,Nat.succ_mul]

include per all in
/-- **One certificate modulo two gives every power of two.** -/
theorem fills (W : List Bool) (hW : P ∣ W.length)
    (cert : ∀ x : State n, Low 2 2 (mfollow ax 0 W x)) (h : Nat) :
    ∃ V : List Bool, P ∣ V.length ∧ ∀ s : Cell n, white ax (2^h) V s := by
  let U := W ++ List.replicate (h*P) false
  have hU : P ∣ U.length := by
    rw [List.length_append,List.length_replicate]
    exact Nat.dvd_add hW (Nat.dvd_mul_left _ _)
  have even_ (x : State n) : Low h 2 (mfollow ax 0 U x) := by
    intro l y hy
    show 2 ∣ mfollow ax 0 (W ++ List.replicate (h*P) false) x l y
    rw [mfollow_append,Nat.zero_add,mfollow_phase ax P per hW]
    have z := even_zeros ax (h*P) 0 (fun _ => 2) (mfollow ax 0 W x) (fun _ => by omega) (cert x)
    apply z l y
    intro i
    have := grow_periods ax P per all h i
    have := hy i
    omega
  have lift : ∀ k, k ≤ h → ∀ x : State n, Low h (2^k) (mfollow ax 0 (rep k U) x) := by
    intro k
    induction k with
    | zero => intro _ x l y _; simp
    | succ k ih =>
      intro kh x l y hy
      have dk : P ∣ (rep k U).length := by
        rw [rep_length]; exact Nat.dvd_trans hU (Nat.dvd_mul_left _ _)
      rw [rep_succ,mfollow_append,Nat.zero_add,mfollow_phase ax P per dk]
      let z := mfollow ax 0 (rep k U) x
      have hz : Low h (2^k) z := ih (by omega) x
      let a : State n := fun f q => if ∀ i, q i ≤ h then z f q / 2^k else 0
      let v : State n := fun f q => if ∀ i, q i ≤ h then 0 else z f q
      have split_ : z = comb (2^k) a v := by
        funext f q
        show z f q = 2^k * a f q + v f q
        by_cases c : ∀ i, q i ≤ h
        · simp only [a,v,c,ite_true,implies_true,Nat.add_zero]
          exact (Nat.mul_div_cancel' (hz f q c)).symm
        · simp only [a,v,ite_eq_right c,Nat.mul_zero,Nat.zero_add]
      change 2^(k+1) ∣ mfollow ax 0 U z l y
      rw [split_,mfollow_comb]
      apply Nat.dvd_add
      · rw [Nat.pow_succ]
        exact Nat.mul_dvd_mul_left _ (even_ a l y hy)
      · have vz : Low h (2^h) v := by
          intro f q c
          simp only [v,c,ite_true,implies_true,Nat.dvd_zero]
        exact Nat.dvd_trans (Nat.pow_dvd_pow 2 kh) (low_follow ax h 0 U v vz l y hy)
  refine ⟨rep h U,by rw [rep_length]; exact Nat.dvd_trans hU (Nat.dvd_mul_left _ _),fun s u => ?_⟩
  rw [color_eq,observe_follow,mfollow_append,Nat.zero_add]
  exact low_follow ax h _ u _ (lift h (Nat.le_refl _) _) _ _ (fun _ => Nat.zero_le _)

/-! ### Filling -/

def words : Nat → List (List Bool)
  | 0 => [[]]
  | m+1 => (words m).map (false :: ·) ++ (words m).map (true :: ·)

theorem words_card (m : Nat) : (words m).length = 2^m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [words,List.length_append,List.length_map,List.length_map,ih,Nat.pow_succ]; omega

theorem words_all (w : List Bool) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons e w ih =>
    rw [List.length_cons,words,List.mem_append]
    cases e
    · exact Or.inl (List.mem_map_of_mem ih)
    · exact Or.inr (List.mem_map_of_mem ih)

open Classical in
noncomputable def dirty (M r : Nat) (s : Cell n) : Nat :=
  ((words r).filter fun w => decide (¬ white ax M w s)).length

theorem words_split (a b : Nat) (p : List Bool → Bool) :
    ((words (a+b)).filter p).length =
      ((words a).map fun u => ((words b).filter fun v => p (u ++ v)).length).sum := by
  induction a generalizing p with
  | zero => simp [words]
  | succ a ih =>
    rw [show a+1+b = (a+b)+1 by omega,words,words,List.filter_append,List.length_append,
      List.filter_map,List.filter_map,List.length_map,List.length_map,ih,ih,List.map_append,
      List.sum_append,List.map_map,List.map_map]
    rfl

theorem one_zero {α : Type} (f : α → Nat) (B : Nat) (l : List α) (a : α) (ha : a ∈ l) (z : f a = 0)
    (le : ∀ x, f x ≤ B) : (l.map f).sum ≤ (l.length - 1) * B := by
  have all_ : ∀ l : List α, (l.map f).sum ≤ l.length * B := by
    intro l
    induction l with
    | nil => simp
    | cons x l ih =>
      rw [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul]
      have := le x; omega
  obtain ⟨u,v,rfl⟩ := List.append_of_mem ha
  rw [List.map_append,List.sum_append,List.map_cons,List.sum_cons,z,Nat.zero_add,
    List.length_append,List.length_cons,show u.length + (v.length+1) - 1 = u.length + v.length by omega,
    Nat.add_mul]
  exact Nat.add_le_add (all_ u) (all_ v)

include per in
theorem white_after (M : Nat) {a : List Bool} (ha : P ∣ a.length) (b : List Bool) (s : Cell n) :
    white ax M (a ++ b) s ↔ white ax M b (follow ax 0 a s) := by
  have e (u : List Bool) : color (follow ax 0 (a ++ b ++ u) s) (ax ((a ++ b).length + u.length)) =
      color (follow ax 0 (b ++ u) (follow ax 0 a s)) (ax (b.length + u.length)) := by
    rw [List.append_assoc,follow_append,Nat.zero_add,follow_phase ax P per ha,List.length_append,
      Nat.add_assoc,per_dvd ax P per ha]
  constructor
  · intro h u; rw [← e]; exact h u
  · intro h u; rw [e]; exact h u

include per in
theorem decay (M : Nat) (V : List Bool) (hV : P ∣ V.length) (univ : ∀ s : Cell n, white ax M V s)
    (k r : Nat) (s : Cell n) :
    dirty ax M (V.length*k + r) s ≤ (2^V.length - 1)^k * 2^r := by
  classical
  induction k generalizing s with
  | zero =>
    rw [Nat.mul_zero,Nat.zero_add,Nat.pow_zero,Nat.one_mul,← words_card]
    exact List.length_filter_le _ _
  | succ k ih =>
    rw [show V.length*(k+1) + r = V.length + (V.length*k + r) by rw [Nat.mul_succ]; omega]
    unfold dirty
    rw [words_split]
    have len (a : List Bool) (h : a ∈ words V.length) : a.length = V.length := by
      have main : ∀ m (a : List Bool), a ∈ words m → a.length = m := by
        intro m
        induction m with
        | zero => intro a h; simp [words] at h; simp [h]
        | succ m ih =>
          intro a h
          rw [words,List.mem_append,List.mem_map,List.mem_map] at h
          rcases h with ⟨b,hb,rfl⟩ | ⟨b,hb,rfl⟩ <;> simp [ih b hb]
      exact main _ _ h
    let g := fun a : List Bool => ((words (V.length*k + r)).filter fun v =>
      decide (¬ white ax M (a ++ v) s)).length
    let f := fun a : List Bool => if a.length = V.length then g a else 0
    have same : (words V.length).map g = (words V.length).map f := by
      apply List.map_congr_left
      intro a h
      simp [f,len a h]
    show ((words V.length).map g).sum ≤ _
    rw [same]
    have zero : f V = 0 := by
      simp only [f,ite_true,g]
      rw [List.length_eq_zero_iff,List.filter_eq_nil_iff]
      intro v _
      simp only [decide_eq_true_eq,Classical.not_not]
      rw [white_after ax P per M hV]
      intro u
      have x := univ s (v ++ u)
      rw [follow_append,Nat.zero_add,follow_phase ax P per hV,List.length_append,
        per_dvd ax P per hV] at x
      exact x
    have le (a : List Bool) : f a ≤ (2^V.length - 1)^k * 2^r := by
      simp only [f]
      split
      case isFalse => exact Nat.zero_le _
      case isTrue h =>
        have d : P ∣ a.length := h ▸ hV
        have e : g a = dirty ax M (V.length*k + r) (follow ax 0 a s) := by
          unfold g dirty
          congr 1
          apply List.filter_congr
          intro v _
          exact decide_eq_decide.mpr (not_congr (white_after ax P per M d v s))
        rw [e]; exact ih _
    have res := one_zero f _ _ V (words_all V) zero le
    rw [words_card] at res
    rw [Nat.pow_succ,Nat.mul_comm ((2^V.length - 1)^k),Nat.mul_assoc]
    exact res

include per in
/-- A word that whitens every cell makes the white cells fill the cube. -/
theorem fills_volume (M : Nat) (V : List Bool) (hV : P ∣ V.length) (ne : 0 < V.length)
    (univ : ∀ s : Cell n, white ax M V s) (s : Cell n) :
    ∀ m : Nat, ∃ N : Nat, ∀ j, N ≤ j → m * dirty ax M j s ≤ 2^j := by
  intro m
  let L := V.length
  let B := 2^L
  have Bpos : 0 < B := Nat.two_pow_pos _
  refine ⟨L*(m*B + 1),fun j hj => ?_⟩
  let k := j / L
  let r := j % L
  have jk : j = L*k + r := (Nat.div_add_mod j L).symm
  have kb : m*B ≤ k := by
    have : m*B + 1 ≤ j / L := (Nat.le_div_iff_mul_le ne).mpr (by rw [Nat.mul_comm]; exact hj)
    show m*B ≤ j / L
    omega
  have d := decay ax P per M V hV univ k r s
  change dirty ax M (L*k + r) s ≤ (B-1)^k * 2^r at d
  rw [← jk] at d
  have key : m * (B-1)^k ≤ B^k := by
    apply Nat.le_of_mul_le_mul_left _ Bpos
    have b := Machine.bernoulli B k Bpos
    have c : B * m ≤ k + B := by rw [Nat.mul_comm]; omega
    rw [← Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_right _ c) b
  have pw : 2^j = B^k * 2^r := by
    rw [jk,Nat.pow_add,Nat.pow_mul]
  rw [pw]
  exact Nat.le_trans (Nat.mul_le_mul_left m d) (by
    rw [← Nat.mul_assoc]; exact Nat.mul_le_mul_right _ key)

end Periodic

/-! ## The certificates -/

def xsum {α : Type} (v : α → Bool) : List α → Bool
  | [] => false
  | a :: l => v a ^^ xsum v l

/-- The sums that feed `(l,y)` modulo two, when all orders are at most two. -/
def srcs (j : Fin n) (e : Bool) (l : Fin n) (y : Orders n) : List (Fin n × Orders n) :=
  (match y j with
   | 0 => [(l,putAt y j 0)]
   | 1 => if e then [(l,putAt y j 0)] else []
   | _ => [(l,putAt y j 1)]) ++
  (if inc n j.val = l.val then
    match y j with
    | 0 => (j,putAt y j 1) :: (if e then [(j,putAt y j 0)] else [])
    | 1 => if e then [] else [(j,putAt y j 1)]
    | _ => (j,putAt y j 2) :: (if e then [(j,putAt y j 1)] else [])
   else [])

theorem srcs_sound (j : Fin n) (e : Bool) (x : State n) (l : Fin n) (y : Orders n) (hy : y j ≤ 2) :
    bit (axis j e x l y) = xsum (fun p => bit (x p.1 p.2)) (srcs j e l y) := by
  have c : y j = 0 ∨ y j = 1 ∨ y j = 2 := by omega
  have num0 : num .zero = 0 := rfl
  have num1 : num .one = 1 := rfl
  have num2 : num .two = 2 := rfl
  have r0 (b : Bool) (g : Jet) : bit (row b 0 e g) =
      (if b then Raw.adv else Raw.copy) e (fun o => bit (g (num o))) .zero := mod_row b e .zero g
  have r1 (b : Bool) (g : Jet) : bit (row b 1 e g) =
      (if b then Raw.adv else Raw.copy) e (fun o => bit (g (num o))) .one := mod_row b e .one g
  have r2 (b : Bool) (g : Jet) : bit (row b 2 e g) =
      (if b then Raw.adv else Raw.copy) e (fun o => bit (g (num o))) .two := mod_row b e .two g
  have z : bit 0 = false := rfl
  unfold axis srcs
  rw [bit_add]
  by_cases t : inc n j.val = l.val <;>
    rcases c with c | c | c <;> cases e <;>
    simp only [t,ite_true,ite_false,c,z,r0,r1,r2,Raw.copy,Raw.adv,num0,num1,num2,Bool.false_eq_true,
      List.cons_append,List.nil_append,List.append_nil,xsum,Bool.xor_false,Bool.false_xor,
      Bool.true_and,Bool.false_and,Bool.not_true,Bool.not_false,Bool.xor_comm,Bool.xor_left_comm]

theorem srcs_low (j : Fin n) (e : Bool) (l : Fin n) (y : Orders n) (hy : ∀ i, y i ≤ 2) :
    ∀ p ∈ srcs j e l y, ∀ i, p.2 i ≤ 2 := by
  have key (f : Fin n) (r : Nat) (hr : r ≤ 2) : ∀ i, (f,putAt y j r).2 i ≤ 2 :=
    put_le y j r (fun _ => 2) (fun i _ => hy i) hr
  intro p hp
  unfold srcs at hp
  rw [List.mem_append] at hp
  rcases hp with hp | hp
  · split at hp
    · rw [List.mem_singleton] at hp; subst hp; exact key _ _ (by omega)
    · split at hp
      · rw [List.mem_singleton] at hp; subst hp; exact key _ _ (by omega)
      · exact absurd hp (by simp)
    · rw [List.mem_singleton] at hp; subst hp; exact key _ _ (by omega)
  · split at hp
    case isFalse => exact absurd hp (by simp)
    case isTrue =>
      split at hp
      · rw [List.mem_cons] at hp
        rcases hp with rfl | hp
        · exact key _ _ (by omega)
        · split at hp
          · rw [List.mem_singleton] at hp; subst hp; exact key _ _ (by omega)
          · exact absurd hp (by simp)
      · split at hp
        · exact absurd hp (by simp)
        · rw [List.mem_singleton] at hp; subst hp; exact key _ _ (by omega)
      · rw [List.mem_cons] at hp
        rcases hp with rfl | hp
        · exact key _ _ (by omega)
        · split at hp
          · rw [List.mem_singleton] at hp; subst hp; exact key _ _ (by omega)
          · exact absurd hp (by simp)

/-- A numbering of the sums of order at most two. -/
structure Numbering (n : Nat) where
  size : Nat
  idx : Fin n → Orders n → Nat
  fld : Nat → Fin n
  ord : Nat → Orders n
  low : ∀ c i, ord c i ≤ 2
  back : ∀ l (y : Orders n), (∀ i, y i ≤ 2) → idx l y < size ∧ fld (idx l y) = l ∧ ord (idx l y) = y

def xorOf (rows : List Nat) (N : Numbering n) : List (Fin n × Orders n) → Nat
  | [] => 0
  | p :: l => rows.getD (N.idx p.1 p.2) 0 ^^^ xorOf rows N l

/-- One cut, on the matrix of the map so far: row `c` is a mask over the starting sums. -/
def cutRows (N : Numbering n) (j : Fin n) (e : Bool) (rows : List Nat) : List Nat :=
  (List.range N.size).map fun c => xorOf rows N (srcs j e (N.fld c) (N.ord c))

def runRows (N : Numbering n) (ax : Nat → Fin n) : Nat → List Bool → List Nat → List Nat
  | _, [], rows => rows
  | t, e :: w, rows => runRows N ax (t+1) w (cutRows N (ax t) e rows)

def startRows (N : Numbering n) : List Nat := (List.range N.size).map fun c => 2^c

def eval (m : Nat) (v : Nat → Bool) (size : Nat) : Bool :=
  xsum (fun i => m.testBit i && v i) (List.range size)

theorem xsum_zero {α : Type} (l : List α) : xsum (fun _ => false) l = false := by
  induction l with
  | nil => rfl
  | cons a l ih => rw [xsum,ih]; rfl

theorem xsum_xor {α : Type} (f g : α → Bool) (l : List α) :
    xsum (fun a => f a ^^ g a) l = (xsum f l ^^ xsum g l) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [xsum,xsum,xsum,ih]
    cases f a <;> cases g a <;> cases xsum f l <;> cases xsum g l <;> rfl

theorem eval_zero (v : Nat → Bool) (size : Nat) : eval 0 v size = false := by
  unfold eval
  simp only [Nat.zero_testBit,Bool.false_and]
  exact xsum_zero _

theorem eval_xor (a b : Nat) (v : Nat → Bool) (size : Nat) :
    eval (a ^^^ b) v size = (eval a v size ^^ eval b v size) := by
  unfold eval
  rw [← xsum_xor]
  congr 1
  funext i
  rw [Nat.testBit_xor]
  cases a.testBit i <;> cases b.testBit i <;> cases v i <;> rfl

theorem xsum_snoc {α : Type} (f : α → Bool) (l : List α) (a : α) :
    xsum f (l ++ [a]) = (xsum f l ^^ f a) := by
  induction l with
  | nil => simp [xsum]
  | cons b l ih => rw [List.cons_append,xsum,xsum,ih,Bool.xor_assoc]

theorem eval_pow (c : Nat) (v : Nat → Bool) (size : Nat) (h : c < size) :
    eval (2^c) v size = v c := by
  have main : ∀ size, eval (2^c) v size = if c < size then v c else false := by
    intro size
    induction size with
    | zero => rfl
    | succ k ih =>
      unfold eval at ih ⊢
      rw [List.range_succ,xsum_snoc,ih,Nat.testBit_two_pow]
      by_cases a : c = k
      · subst a; simp
      · have b : (c < k+1) = (c < k) := by
          apply propext; omega
        simp [a,b]
  rw [main,ite_eq_left h]

theorem getD_range (size c : Nat) (f : Nat → Nat) (h : c < size) :
    ((List.range size).map f).getD c 0 = f c := by
  simp [List.getD,h]

theorem rows_sound (N : Numbering n) (ax : Nat → Fin n) (v : Nat → Bool) (w : List Bool) :
    ∀ (t : Nat) (rows : List Nat) (x : State n),
      (∀ c, c < N.size → eval (rows.getD c 0) v N.size = bit (x (N.fld c) (N.ord c))) →
      (∀ l (y : Orders n), (∀ i, y i ≤ 2) →
        eval ((runRows N ax t w rows).getD (N.idx l y) 0) v N.size = bit (mfollow ax t w x l y)) := by
  induction w with
  | nil =>
    intro t rows x h l y hy
    obtain ⟨a,b,c⟩ := N.back l y hy
    rw [runRows,mfollow,h _ a,b,c]
  | cons e w ih =>
    intro t rows x h
    rw [runRows,mfollow]
    apply ih
    intro c hc
    unfold cutRows
    rw [getD_range _ _ _ hc,srcs_sound _ _ _ _ _ (N.low _ _)]
    have main : ∀ l : List (Fin n × Orders n), (∀ p ∈ l, ∀ i, p.2 i ≤ 2) →
        eval (xorOf rows N l) v N.size = xsum (fun p => bit (x p.1 p.2)) l := by
      intro l
      induction l with
      | nil => intro _; exact eval_zero _ _
      | cons p l ih =>
        intro low
        rw [xorOf,eval_xor,xsum,ih (fun q hq => low q (List.mem_cons_of_mem _ hq))]
        obtain ⟨a,b,d⟩ := N.back p.1 p.2 (low p (by simp))
        rw [h _ a,b,d]
    exact main _ (srcs_low _ _ _ _ (N.low _))

/-- If the matrix after `W` is zero, then `W` makes every sum of order at most two even. -/
theorem cert_of_rows (N : Numbering n) (ax : Nat → Fin n) (W : List Bool)
    (zero : runRows N ax 0 W (startRows N) = List.replicate N.size 0) :
    ∀ x : State n, Low 2 2 (mfollow ax 0 W x) := by
  intro x l y hy
  let v := fun c => bit (x (N.fld c) (N.ord c))
  have start : ∀ c, c < N.size → eval ((startRows N).getD c 0) v N.size = bit (x (N.fld c) (N.ord c)) := by
    intro c hc
    unfold startRows
    rw [getD_range _ _ _ hc,eval_pow _ _ _ hc]
  have h := rows_sound N ax v W 0 _ x start l y hy
  rw [zero] at h
  have z : (List.replicate N.size 0).getD (N.idx l y) 0 = 0 := by
    simp [List.getD,List.getElem?_replicate]
    split <;> rfl
  rw [z,eval_zero] at h
  have : mfollow ax 0 W x l y % 2 ≠ 1 := by
    intro c; unfold bit at h; simp [c] at h
  omega

def two : Numbering 2 where
  size := 18
  idx l y := l.val*9 + (y 0*3 + y 1)
  fld c := ⟨c / 9 % 2,Nat.mod_lt _ (by omega)⟩
  ord c i := if i.val = 0 then c / 3 % 3 else c % 3
  low c i := by split <;> omega
  back l y hy := by
    have a := hy 0
    have b := hy 1
    have c := l.isLt
    refine ⟨by omega,Fin.ext ?_,funext fun i => ?_⟩
    · show (l.val*9 + (y 0*3 + y 1)) / 9 % 2 = l.val
      omega
    · show (if i.val = 0 then (l.val*9 + (y 0*3 + y 1)) / 3 % 3 else (l.val*9 + (y 0*3 + y 1)) % 3) = y i
      have hi := i.isLt
      split
      · rename_i h
        have e : i = 0 := Fin.ext h
        rw [e]; omega
      · have e : i = 1 := Fin.ext (by simp; omega)
        rw [e]; omega

def three : Numbering 3 where
  size := 81
  idx l y := l.val*27 + (y 0*9 + y 1*3 + y 2)
  fld c := ⟨c / 27 % 3,Nat.mod_lt _ (by omega)⟩
  ord c i := if i.val = 0 then c / 9 % 3 else if i.val = 1 then c / 3 % 3 else c % 3
  low c i := by split <;> (try split) <;> omega
  back l y hy := by
    have a := hy 0
    have b := hy 1
    have d := hy 2
    have c := l.isLt
    refine ⟨by omega,Fin.ext ?_,funext fun i => ?_⟩
    · show (l.val*27 + (y 0*9 + y 1*3 + y 2)) / 27 % 3 = l.val
      omega
    · show (if i.val = 0 then (l.val*27 + (y 0*9 + y 1*3 + y 2)) / 9 % 3
        else if i.val = 1 then (l.val*27 + (y 0*9 + y 1*3 + y 2)) / 3 % 3
        else (l.val*27 + (y 0*9 + y 1*3 + y 2)) % 3) = y i
      have hi := i.isLt
      split
      · rename_i h
        have e : i = 0 := Fin.ext h
        rw [e]; omega
      · split
        · rename_i h
          have e : i = 1 := Fin.ext h
          rw [e]; omega
        · have e : i = 2 := Fin.ext (by simp; omega)
          rw [e]; omega

/-- The orders `0,1` and `1,0` in turn. -/
def sched2 (t : Nat) : Fin 2 :=
  match t % 4 with
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | _ => 0

/-- The orders `0,1,2` and `0,2,1` in turn. -/
def sched3 (t : Nat) : Fin 3 :=
  match t % 6 with
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | 3 => 0
  | 4 => 2
  | _ => 1

def digits (l : List Nat) : List Bool := l.map (· == 1)

def word2 : List Bool := digits [0,0,0,0,1,0,1,0,0,0,0,0]
def word3 : List Bool :=
  digits [0,0,0,0,1,0,1,1,0, 1,0,0,1,0,0,0,1,1, 1,0,0,1,0,1,1,1,0, 0,0,0]

theorem zero2 : runRows two sched2 0 word2 (startRows two) = List.replicate 18 0 := by decide
theorem zero3 : runRows three sched3 0 word3 (startRows three) = List.replicate 81 0 := by decide

theorem per2 (t : Nat) : sched2 (t+4) = sched2 t := by unfold sched2; rw [Nat.add_mod_right]
theorem per3 (t : Nat) : sched3 (t+6) = sched3 t := by unfold sched3; rw [Nat.add_mod_right]
theorem all2 (i : Fin 2) : ∃ t, t < 4 ∧ sched2 t = i :=
  match i with
  | 0 => ⟨0,by omega,rfl⟩
  | 1 => ⟨1,by omega,rfl⟩
theorem all3 (i : Fin 3) : ∃ t, t < 6 ∧ sched3 t = i :=
  match i with
  | 0 => ⟨0,by omega,rfl⟩
  | 1 => ⟨1,by omega,rfl⟩
  | 2 => ⟨2,by omega,rfl⟩

theorem both (ax : Nat → Fin n) (P : Nat) (per : ∀ t, ax (t+P) = ax t)
    (all : ∀ i, ∃ t, t < P ∧ ax t = i) (W : List Bool) (hW : P ∣ W.length) (wn : 0 < W.length)
    (cert : ∀ x : State n, Low 2 2 (mfollow ax 0 W x)) (h : Nat) :
    (∃ V : List Bool, P ∣ V.length ∧ ∀ s : Cell n, white ax (2^h) V s) ∧
    (∀ (s : Cell n) (m : Nat), ∃ N : Nat, ∀ j, N ≤ j → m * dirty ax (2^h) j s ≤ 2^j) := by
  obtain ⟨V,hV,univ⟩ := fills ax P per all W hW cert h
  refine ⟨⟨V,hV,univ⟩,fun s m => ?_⟩
  -- a longer universal word of positive length
  have hV' : P ∣ (W ++ V).length := by rw [List.length_append]; exact Nat.dvd_add hW hV
  have univ' (s : Cell n) : white ax (2^h) (W ++ V) s :=
    (white_after ax P per _ hW V s).mpr (univ _)
  exact fills_volume ax P per (2^h) (W ++ V) hV' (by rw [List.length_append]; omega) univ' s m

/-- **Theorem 11.5(b).**  Three dimensions, the orders `0,1,2` and `0,2,1` in turn: for every power
of two of colours one word whitens every cell of every starting board, and the white cells fill. -/
theorem part_b (h : Nat) :
    (∃ V : List Bool, 6 ∣ V.length ∧ ∀ s : Cell 3, white sched3 (2^h) V s) ∧
    (∀ (s : Cell 3) (m : Nat), ∃ N : Nat, ∀ j, N ≤ j → m * dirty sched3 (2^h) j s ≤ 2^j) :=
  both sched3 6 per3 all3 word3 (by decide) (by decide) (cert_of_rows three sched3 word3 zero3) h

/-- **Theorem 11.5(c).**  The plane, the two directions starting in turn. -/
theorem part_c (h : Nat) :
    (∃ V : List Bool, 4 ∣ V.length ∧ ∀ s : Cell 2, white sched2 (2^h) V s) ∧
    (∀ (s : Cell 2) (m : Nat), ∃ N : Nat, ∀ j, N ≤ j → m * dirty sched2 (2^h) j s ≤ 2^j) :=
  both sched2 4 per2 all2 word2 (by decide) (by decide) (cert_of_rows two sched2 word2 zero2) h

/-- The hypotheses of part (a) are met: the order `0,2,1` is not a rotation. -/
def swap : Fin 3 → Fin 3
  | 0 => 0
  | 1 => 2
  | 2 => 1

theorem example_a (M : Nat) (even : 2 ∣ M) (w : List Bool) :
    ¬ white (periodic (by omega : 0 < 3) swap) M w (blank 3) :=
  part_a_never (by omega) swap swap (by decide) (by decide)
    (fun c => by
      have h : c % 3 = 0 ∨ c % 3 = 1 ∨ c % 3 = 2 := by omega
      rcases h with h | h | h
      · exact ⟨1,by simp [swap,Nat.add_mod,h]⟩
      · exact ⟨0,by simp [swap,h]⟩
      · exact ⟨0,by simp [swap,h]⟩) M even w

end Gasket.CutOrder
