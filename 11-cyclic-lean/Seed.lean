import Reach

/-! The all-ones, zero, zero, zero seed in every dimension ≥ 2.
Axes are numbered starting at zero. The field is named by the next
eligible axis, so field D has name 0 and field 1 has name 1. -/
namespace Gasket.SeedProof
open Gasket Gasket.Settlement Gasket.High Gasket.High.Face

abbrev Faces := Nat → Face
abbrev EndVal (I : Type) := Nat → Faces → Space I
variable {n : Nat} {I L : Type} {M : Model n I L} {enc : State → Space I}

def put (x : Faces) (j : Nat) (u : Face) : Faces := fun i => if i = j then u else x i

def pack (n k : Nat) (x : Faces) : State := ⟨k, (List.range n).map x⟩
def E (enc : State → Space I) (n : Nat) : EndVal I := fun k x => enc (pack n k x)

def inc (n j : Nat) := if j+1 = n then 0 else j+1

/-- Forward branching, followed by an arbitrary linear readout on basis states.
The recursion visits r successive axes starting at j. -/
def walk (n : Nat) (e : Nat → Bool) (f : EndVal I) :
    Nat → Nat → Nat → Faces → Space I
  | 0, _, k, x => f k x
  | r+1, j, k, x =>
    let next := walk n e f r (j+1)
    let c := next k (put x j (if e j then v else a))
    let b := next (inc n j)
    match x j with
    | a => add c (if k = j ∧ e j then b x else nilv)
    | v => add (add c (next k (put x j t)))
        (if k = j then b (if e j then put x j t else x) else nilv)
    | t => if k = j then b x else nilv

/-- Only the identification of the constant basis and the one-sweep
expansion of a basis tensor are required from the underlying model. -/
structure Rules (M : Model n I L) (enc : State → Space I) : Prop where
  const : ∀ k, k < n → E enc n k (fun _ => a) =
    M.K (fun i => decide (inc n i.val = k))
  expand : ∀ (d : Nat → Bool) k, k < n → ∀ x, M.step (fun i => d i.val) (E enc n k x) =
    walk n d (E enc n) n 0 k x

theorem linear_walk {g : Space I → Space I} (lin : Linear g) (d : Nat → Bool)
    (f : EndVal I) (r j k : Nat) (x : Faces) :
    g (walk n d f r j k x) = walk n d (fun l y => g (f l y)) r j k x := by
  induction r generalizing j k x with
  | zero => rfl
  | succ r ih =>
    cases hx : x j <;> simp only [walk, hx, lin _ _, apply_ite g, lin.zero, ih]

def Pure (M : Model n I L) (z : Space I) := ∃ y, z = M.K y
theorem pure_zero : Pure M nilv := ⟨nilv,M.kLin.zero.symm⟩
theorem pure_add {x y : Space I} (p : Pure M x) (q : Pure M y) : Pure M (add x y) := by
  obtain ⟨u,rfl⟩ := p
  obtain ⟨w,rfl⟩ := q
  exact ⟨_,(M.kLin u w).symm⟩

/-- Surviving summands under consecutive zero visits. -/
inductive Z (n : Nat) : Nat → Nat → Nat → Faces → Nat → Faces → Prop where
  | done {j k x} : Z n 0 j k x k x
  | copy {r j k x l y u} : Copy (x j) false u →
      Z n r (j+1) k (put x j u) l y → Z n (r+1) j k x l y
  | adv {r j x l y} : x j ≠ a →
      Z n r (j+1) (inc n j) x l y → Z n (r+1) j j x l y

theorem pure_walk {f : EndVal I} {r j k : Nat} {x : Faces}
    (p : ∀ l y, Z n r j k x l y → Pure M (f l y)) :
    Pure M (walk n (fun _ => false) f r j k x) := by
  induction r generalizing j k x with
  | zero => exact p _ _ .done
  | succ r ih =>
    have ca (h : x j ≠ t) := ih (j:=j+1) (k:=k) (x:=put x j a)
      (fun l y z => p l y (.copy ⟨h, Or.inl rfl⟩ z))
    have ct (h : x j = v) := ih (j:=j+1) (k:=k) (x:=put x j t)
      (fun l y z => p l y (.copy ⟨by simp [h],Or.inr ⟨h,rfl⟩⟩ z))
    have b (h : x j ≠ a) (w : k = j) :
        Pure M (walk n (fun _ => false) f r (j+1) (inc n j) x) := by
      subst k
      exact ih (fun l y z => p l y (Z.adv h z))
    cases hx : x j with
    | a => simpa [walk,hx] using ca (by simp [hx])
    | v =>
      simp [walk,hx]
      split
      · exact pure_add (pure_add (ca (by simp [hx])) (ct hx)) (b (by simp [hx]) ‹_›)
      · exact pure_add (pure_add (ca (by simp [hx])) (ct hx)) pure_zero
    | t =>
      simp [walk,hx]
      split
      · exact b (by simp [hx]) ‹_›
      · exact pure_zero

def pos (n h k : Nat) := if k ≤ h then k+n else k

theorem advances {h j : Nat} (a₁ : h < n) (a₂ : j < n) (ne : j ≠ h) :
    pos n h j < pos n h (inc n j) ∧ inc n j < n := by
  unfold pos inc
  repeat
    first | split | omega

def Change (n h k l i : Nat) (u w : Face) :=
  Copy u false w ∨ (u ≠ a ∧ w = u ∧ pos n h k ≤ pos n h i ∧ pos n h i < pos n h l)

theorem wider {h k k' l i : Nat} {u w : Face} (le : pos n h k ≤ pos n h k')
    (c : Change n h k' l i u w) : Change n h k l i u w := by
  rcases c with c|⟨p,q,r,s⟩
  · exact .inl c
  · exact .inr ⟨p,q,Nat.le_trans le r,s⟩

/-- The blocked axis h cuts the circle. Each advance increases pos.
At any visited axis i there is a copy or the sweep crosses position i. -/
theorem progress {r j k l h : Nat} {x y : Faces}
    (z : Z n r j k x l y) (len : j + r = n) (hk : k < n) (hh : h < n) (bx : x h = a) :
    l < n ∧ y h = a ∧ pos n h k ≤ pos n h l ∧
      ∀ i, i < n → (i < j → y i = x i) ∧ (j ≤ i → Change n h k l i (x i) (y i)) := by
  induction z with
  | done => exact ⟨hk,bx,Nat.le_refl _,fun i hi => ⟨fun _ => rfl,by omega⟩⟩
  | @copy r j k x l y u c z ih =>
    have b : put x j u h = a := by
      by_cases e : h = j
      · subst j; simp [Copy,bx] at c; simp [put,c]
      · simp [put,e,bx]
    obtain ⟨hl,by',le,f⟩ := ih (by omega) hk b
    refine ⟨hl,by',le,fun i hi => ⟨?_,?_⟩⟩
    · intro lt
      rw [(f i hi).1 (by omega)]
      simp [put, Nat.ne_of_lt lt]
    · intro ge
      by_cases e : i = j
      · subst i
        rw [(f j hi).1 (by omega)]
        exact .inl (by simpa [put] using c)
      · simpa [put,e] using (f i hi).2 (by omega)
  | @adv r j x l y na z ih =>
    obtain ⟨lt,hi⟩ := advances hh hk (by intro e; subst j; contradiction)
    obtain ⟨hl,by',le,f⟩ := ih (by omega) hi bx
    have jl := Nat.lt_of_lt_of_le lt le
    refine ⟨hl,by',Nat.le_of_lt jl,fun i hi => ⟨fun _ => (f i hi).1 (by omega),?_⟩⟩
    intro ge
    by_cases e : i = j
    · subst i
      exact .inr ⟨na,(f j hi).1 (by omega),Nat.le_refl _,jl⟩
    · exact wider (Nat.le_of_lt lt) ((f i hi).2 (by omega))

theorem three {h k l m p i : Nat} {u w x y : Face}
    (lm : pos n h l ≤ pos n h m)
    (d₁ : Change n h k l i u w) (d₂ : Change n h l m i w x)
    (d₃ : Change n h m p i x y) : y = a := by
  simp [Change,Copy] at d₁ d₂ d₃
  grind

theorem zeros_pure (R : Rules M enc) {k h : Nat} {x : Faces}
    (hk : k < n) (hh : h < n) (b : x h = a) :
    M.step nilv (M.step nilv (M.step nilv (E enc n k x))) |> Pure M := by
  have zero (j : Nat) (hj : j < n) (u : Faces) :
      M.step nilv (E enc n j u) = walk n (fun _ => false) (E enc n) n 0 j u :=
    R.expand (fun _ => false) j hj u
  rw [zero k hk,linear_walk (M.stepLin _),linear_walk (M.stepLin _)]
  apply pure_walk
  intro l y p
  obtain ⟨hl,by',_,f⟩ := progress p (by omega) hk hh b
  rw [zero l hl,linear_walk (M.stepLin _)]
  apply pure_walk
  intro m z q
  obtain ⟨hm,bz,lm,g⟩ := progress q (by omega) hl hh by'
  rw [zero m hm]
  apply pure_walk
  intro s w r
  obtain ⟨hs,_,_,u⟩ := progress r (by omega) hm hh bz
  have eq : pack n s w = pack n s (fun _ => a) := by
    unfold pack
    congr 1
    apply List.map_congr_left
    intro i hi
    have lt := List.mem_range.mp hi
    exact three lm ((f i lt).2 (by omega)) ((g i lt).2 (by omega)) ((u i lt).2 (by omega))
  unfold E
  rw [eq]
  exact ⟨_, R.const s hs⟩

def Tail (M : Model n I L) (x : Space I) := ∀ e, M.step e x = nilv
theorem tail_add {x y : Space I} (p : Tail M x) (q : Tail M y) : Tail M (add x y) := by
  intro e
  rw [M.stepLin e _ _,p e,q e,self_add]

def tv : Faces := fun i => if i = 0 then t else v
def live (n : Nat) : State := pack n 0 tv

theorem dead (R : Rules M enc) {k : Nat} {x : Faces} (hk : k < n)
    (ne : k ≠ 0) (b : x 0 = t) : Tail M (E enc n k x) := by
  intro e
  let d : Nat → Bool := fun i => if h : i < n then e ⟨i,h⟩ else false
  have he : e = (fun i => d i.val) := by funext i; simp [d,i.isLt]
  rw [he,R.expand d k hk]
  cases n with
  | zero => omega
  | succ n => simp [walk,b,ne]

theorem stopped (R : Rules M enc) {r j k : Nat} {x : Faces} (hk : k < n)
    (ne : k ≠ 0) (b : x 0 = t) (lt : k < j) :
    Tail M (walk n (fun _ => false) (E enc n) r j k x) := by
  induction r generalizing j x with
  | zero => exact dead R hk ne b
  | succ r ih =>
    have c (u : Face) := ih (j:=j+1) (x:=put x j u)
      (by simp [put,show 0 ≠ j by omega,b]) (by omega)
    cases hx : x j with
    | a => simpa [walk,hx] using c a
    | v => simpa [walk,hx,Nat.ne_of_lt lt] using tail_add (c a) (c t)
    | t => simp [walk,hx,Nat.ne_of_lt lt,Tail,(M.stepLin _).zero]

theorem chain (R : Rules M enc) (r j : Nat) (len : j + r = n) (posj : 0 < j) :
    ∃ u, Tail M u ∧ walk n (fun _ => false) (E enc n) r j (if j = n then 0 else j) tv =
      add (enc (live n)) u := by
  induction r generalizing j with
  | zero =>
    refine ⟨nilv,fun d => (M.stepLin d).zero,?_⟩
    rw [add_nil,ite_eq_left (show j = n by omega)]
    rfl
  | succ r ih =>
    obtain ⟨u,hu,eq⟩ := ih (j+1) (by omega) (by omega)
    have c (z : Face) := stopped R (r:=r) (j:=j+1) (k:=j) (x:=put tv j z)
      (by omega) (by omega) (by simp [put,show 0 ≠ j by omega,tv]) (by omega)
    refine ⟨_,tail_add (tail_add (c a) (c t)) hu,?_⟩
    have hv : tv j = v := by simp [tv,Nat.ne_of_gt posj]
    simp only [walk,hv,ite_eq_right (show j ≠ n by omega),ite_true,Bool.false_eq_true,
      ite_false,inc,eq]
    funext i
    simp [add,Bool.xor_comm,Bool.xor_left_comm]

def av : Faces := fun i => if i = 0 then a else v

theorem keep (R : Rules M enc) (hn : 1 < n) :
    ∃ u, Tail M u ∧ M.step nilv (enc (live n)) = add (enc (live n)) u := by
  obtain ⟨u,h,eq⟩ := chain R (n-1) 1 (by omega) (by omega)
  refine ⟨u,h,?_⟩
  change M.step (fun i => (fun _ : Nat => false) i.val) (E enc n 0 tv) = _
  rw [R.expand (fun _ => false) 0 (by omega)]
  cases n with
  | zero => omega
  | succ m =>
    simp only [walk,show tv 0 = t from rfl, ite_true,inc]
    exact eq

theorem first_split (R : Rules M enc) (hn : 1 < n) :
    ∃ u, Tail M u ∧ M.step nilv (E enc n 1 (fun _ => v)) =
      add (M.step nilv (E enc n 1 av)) (add (enc (live n)) u) := by
  obtain ⟨u,h,eq⟩ := chain R (n-1) 1 (by omega) (by omega)
  refine ⟨u,h,?_⟩
  have zero (x : Faces) : M.step nilv (E enc n 1 x) =
      walk n (fun _ => false) (E enc n) n 0 1 x :=
    R.expand (fun _ => false) 1 hn x
  rw [zero,zero,← eq]
  have ha : put av 0 a = av := by funext i; simp [put,av]
  cases n with
  | zero => omega
  | succ m =>
    have ne : m ≠ 0 := by omega
    simp [walk,show av 0 = a from rfl,ha,ne]
    <;> rfl

def pad (M : Model n I L) (x : Space I) := M.step nilv (M.step nilv (M.step nilv x))

theorem circulating (R : Rules M enc) (hn : 1 < n) :
    ∃ c u, Pure M c ∧ Tail M u ∧ pad M (E enc n 1 (fun _ => v)) =
      add c (add (enc (live n)) u) := by
  obtain ⟨w,hw,eq⟩ := first_split R hn
  obtain ⟨u,hu,loop⟩ := keep R hn
  refine ⟨pad M (E enc n 1 av),u,zeros_pure R hn (h:=0) (by omega) rfl,hu,?_⟩
  unfold pad
  rw [eq,M.stepLin _ _ _,M.stepLin _ (enc _) _,hw nilv,add_nil,loop,
    M.stepLin _ _ _,M.stepLin _ (enc _) _,hu nilv,add_nil,loop]

/-- Once the first advance was taken in the ones sweep, the second
axis has value a. Later visits in that sweep cannot touch it. -/
theorem blocked (R : Rules M enc) (hn : 1 < n) {r j k : Nat} {x : Faces}
    (len : j + r = n) (hj : 1 < j) (hk : k < n) (bx : x 1 = a) :
    Pure M (walk n (fun _ => true) (fun l y => pad M (E enc n l y)) r j k x) := by
  induction r generalizing j k x with
  | zero => exact zeros_pure R hk hn bx
  | succ r ih =>
    have hi : inc n j < n := by unfold inc; split <;> omega
    have c (u : Face) := ih (j:=j+1) (k:=k) (x:=put x j u)
      (by omega) (by omega) hk (by simp [put,Nat.ne_of_lt hj,bx])
    have b := ih (j:=j+1) (k:=inc n j) (x:=x) (by omega) (by omega) hi bx
    have bt := ih (j:=j+1) (k:=inc n j) (x:=put x j t)
      (by omega) (by omega) hi (by simp [put,Nat.ne_of_lt hj,bx])
    cases hx : x j <;> simp [walk,hx] <;> split
    · exact pure_add (c v) b
    · exact pure_add (c v) pure_zero
    · exact pure_add (pure_add (c v) (c t)) bt
    · exact pure_add (pure_add (c v) (c t)) pure_zero
    · exact b
    · exact pure_zero

def front (j : Nat) : Faces := fun i => if i < j then v else a

theorem no_adv (r j : Nat) (len : j + r = n) (hj : 1 < j) :
    walk n (fun _ => true) (fun l y => pad M (E enc n l y)) r j 1 (front j) =
      pad M (E enc n 1 (fun _ => v)) := by
  induction r generalizing j with
  | zero =>
    have e : pack n 1 (front j) = pack n 1 (fun _ => v) := by
      unfold pack
      congr 1
      apply List.map_congr_left
      intro i hi
      have lt := List.mem_range.mp hi
      simp [front,show i < j by omega]
    simp [walk,E,e]
  | succ r ih =>
    have e : put (front j) j v = front (j+1) := by
      funext i
      unfold put front
      grind
    simp [walk,show front j j = a by simp [front],Nat.ne_of_lt hj,e,
      ih (j+1) (by omega) (by omega)]

theorem seed_word (R : Rules M enc) (hn : 1 < n) :
    ∃ y u, Tail M u ∧ pad M (M.step allv (E enc n 1 (fun _ => a))) =
      add (M.K y) (add (enc (live n)) u) := by
  have one : M.step allv (E enc n 1 (fun _ => a)) =
      walk n (fun _ => true) (E enc n) n 0 1 (fun _ => a) :=
    R.expand (fun _ => true) 1 hn _
  have lin : Linear (pad M) := by
    intro x y
    unfold pad
    rw [M.stepLin _ x y,M.stepLin _ _ _,M.stepLin _ _ _]
  rw [one,linear_walk lin]
  obtain ⟨c,u,⟨y,hc⟩,hu,eq⟩ := circulating R hn
  have hi : inc n 1 < n := by unfold inc; split <;> omega
  obtain ⟨z,hz⟩ := blocked R hn (r:=n-2) (j:=2) (k:=inc n 1)
    (x:=front 1) (by omega) (by omega) hi rfl
  have first := no_adv (M:=M) (enc:=enc) (n-2) 2 (by omega) (by omega)
  have e₁ : put (fun _ => a) 0 v = front 1 := by
    funext i
    simp [put,front,Nat.lt_one_iff]
  have e₂ : put (front 1) 1 v = front 2 := by
    funext i
    unfold put front
    grind
  refine ⟨add y z,u,hu,?_⟩
  match n with
  | m+2 =>
    simp only [Nat.add_sub_cancel] at hz first
    simp only [walk,e₁,e₂,show front 1 1 = a from rfl,ite_true]
    rw [first,hz,eq,hc,M.kLin _ _]
    funext i
    simp [add,nilv,Bool.xor_comm]
  | 0 | 1 => omega

theorem seed (R : Rules M enc) (hn : 1 < n) : Seed M enc := by
  obtain ⟨y,u,hu,eq⟩ := seed_word R hn
  rw [R.const 1 hn] at eq
  refine ⟨_,y,3,live n,u,?_,?_,?_,hu,eq⟩
  · intro contra
    have e := congrFun contra ⟨0,by omega⟩
    simp [inc,nilv,show 1 ≠ n by omega] at e
  · simp [live,pack]
  · refine ⟨rfl,?_,?_⟩
    · have e : List.range n = 0 :: List.range' 1 (n-1) := by
        cases n with
        | zero => omega
        | succ m => simp [List.range_eq_range',List.range']
      simp [live,pack,e,tv]
    · intro z hz
      simp [live,pack] at hz
      obtain ⟨i,_,rfl⟩ := hz
      unfold tv
      split <;> decide


/-! Reducing the one-sweep identity to single visits. -/
abbrev AxisMap (I : Type) := Nat → Bool → Space I → Space I

def visitRun (A : AxisMap I) (d : Nat → Bool) : Nat → Nat → Space I → Space I
  | 0, _, x => x
  | r+1, j, x => visitRun A d r (j+1) (A j (d j) x)

/-- An alternative interface with one local equation per tensor and visit.
Only valid field and axis indices need to satisfy the equations. -/
structure Local (M : Model n I L) (enc : State → Space I) (A : AxisMap I) : Prop where
  const : ∀ k, k < n → E enc n k (fun _ => a) =
    M.K (fun i => decide (inc n i.val = k))
  lin : ∀ j, j < n → ∀ b, Linear (A j b)
  visit : ∀ j, j < n → ∀ b k, k < n → ∀ x,
    A j b (E enc n k x) = walk n (fun _ => b) (E enc n) 1 j k x
  sweep : ∀ (d : Nat → Bool) u,
    M.step (fun i => d i.val) u = visitRun A d n 0 u

variable {A : AxisMap I}

theorem Local.run_lin (H : Local M enc A) (d : Nat → Bool)
    (r j : Nat) (len : j+r ≤ n) : Linear (visitRun A d r j) := by
  induction r generalizing j with
  | zero => intro x y; rfl
  | succ r ih =>
    intro x y
    simp only [visitRun,H.lin j (by omega) (d j) x y,ih (j+1) (by omega) _ _]

theorem Local.forward (H : Local M enc A) (d : Nat → Bool)
    (r j : Nat) (len : j+r ≤ n) (k : Nat) (hk : k < n) (x : Faces) :
    visitRun A d r j (E enc n k x) = walk n d (E enc n) r j k x := by
  induction r generalizing j k x with
  | zero => rfl
  | succ r ih =>
    have il : inc n j < n := by unfold inc; split <;> omega
    rw [visitRun,H.visit j (by omega) _ k hk,linear_walk (H.run_lin d r (j+1) (by omega))]
    cases hx : x j <;> simp only [walk,hx,ih (j+1) (by omega) k hk,
      ih (j+1) (by omega) (inc n j) il]

theorem Local.rules (H : Local M enc A) : Rules M enc := by
  refine ⟨H.const,?_⟩
  intro d k hk x
  rw [H.sweep d,H.forward d n 0 (by omega) k hk]

theorem Local.seed (H : Local M enc A) (hn : 1 < n) : Seed M enc :=
  SeedProof.seed H.rules hn

/-! The same blocker argument applies to arbitrary pulse schedules. -/
theorem omit_walk {r j k h : Nat} {x : Faces} {f : EndVal I} {d : Nat → Bool}
    (len : j+r ≤ n) (hk : k < n) (bx : x h = a) (off : d h = false)
    (ends : ∀ l, l < n → ∀ y, y h = a → Pure M (f l y)) :
    Pure M (walk n d f r j k x) := by
  induction r generalizing j k x with
  | zero => exact ends k hk x bx
  | succ r ih =>
    have il : inc n j < n := by unfold inc; split <;> omega
    have c := ih (j:=j+1) (k:=k) (x:=put x j (if d j then v else a))
      (by omega) hk (by
        by_cases e : h = j
        · subst j; simp [put,off]
        · simp [put,e,bx])
    have b := ih (j:=j+1) (k:=inc n j) (x:=x) (by omega) il bx
    cases hx : x j with
    | a =>
      simp only [walk,hx]
      refine pure_add c ?_
      split
      · exact b
      · exact pure_zero
    | v =>
      have ne : h ≠ j := by intro e; subst j; simp [bx] at hx
      have ct := ih (j:=j+1) (k:=k) (x:=put x j t) (by omega) hk (by simp [put,ne,bx])
      have bt := ih (j:=j+1) (k:=inc n j) (x:=if d j then put x j t else x)
        (by omega) il (by split <;> simp [put,ne,bx])
      simp only [walk,hx]
      refine pure_add (pure_add c ct) ?_
      by_cases e : k = j
      · rw [ite_eq_left e]; exact bt
      · rw [ite_eq_right e]; exact pure_zero
    | t =>
      simp only [walk,hx]
      split
      · exact b
      · exact pure_zero

def threeZeros : Word n := [nilv,nilv,nilv]

theorem omitted (R : Rules M enc) (h : Fin n) (w : Word n) (off : ∀ e ∈ w, e h = false)
    {k : Nat} {x : Faces} (hk : k < n) (bx : x h.val = a) :
    Pure M (run M.step (w ++ threeZeros) (E enc n k x)) := by
  induction w generalizing k x with
  | nil => exact zeros_pure R hk h.isLt bx
  | cons e w ih =>
    obtain ⟨he,hw⟩ := List.forall_mem_cons.mp off
    let d : Nat → Bool := fun i => if hz : i < n then e ⟨i,hz⟩ else false
    have eq : e = (fun i => d i.val) := by funext i; simp [d,i.isLt]
    change Pure M (run M.step (w ++ threeZeros) (M.step e (E enc n k x)))
    rw [eq,R.expand d k hk,linear_walk (linRun M.stepLin _)]
    exact omit_walk (by omega) hk bx (by simp [d,h.isLt,he]) (fun _ hl _ by' => ih hw hl by')

/-- This supplies the pure-constant conclusion for any pulse word with a
spare axis, after the same three zero sweeps. Fields here use Fin n. -/
theorem padded_basis (R : Rules M enc) (h : Fin n) (w : Word n)
    (off : ∀ e ∈ w, e h = false) (i : Fin n) :
    ∃ y, run M.step (w ++ threeZeros) (M.K (unit i)) = M.K y := by
  have hi : inc n i.val < n := by unfold inc; split <;> omega
  have eq : (fun j : Fin n => decide (inc n j.val = inc n i.val)) = unit i := by
    funext j
    have iff : inc n j.val = inc n i.val ↔ j = i := by
      constructor
      · intro e
        apply Fin.ext
        unfold inc at e
        split at e <;> split at e <;> omega
      · intro e; rw [e]
    simp [unit,iff]
  have u := omitted R h w off (x:=fun _ => a) hi rfl
  rw [R.const _ hi,eq] at u
  exact u


/-! Concrete order-0,1,2 coordinates. The digit matrices act on moments,
whereas the walk above uses the a,v,t tensor basis. -/

namespace Raw

inductive Order where
  | zero | one | two
  deriving DecidableEq

def entry (u : Face) : Order → Bool
  | .zero => decide (u ≠ t)
  | .one => decide (u = v)
  | .two => decide (u = t)

def copy (d : Bool) (z : Order → Bool) : Order → Bool
  | .zero => z .zero
  | .one => d && z .zero
  | .two => z .one

def adv (d : Bool) (z : Order → Bool) : Order → Bool
  | .zero => (d && z .zero) ^^ z .one
  | .one => !d && z .one
  | .two => (d && z .one) ^^ z .two

abbrev Coord (n : Nat) := Fin n × (Fin n → Order)

def tensor (n : Nat) (s : State) (q : Coord n) : Bool :=
  decide (s.wait = q.1.val ∧ ∀ i : Fin n, entry (s.axes[i.val]?.getD a) (q.2 i) = true)

def stamp (y : Fin n → Order) (j : Fin n) (p : Order) : Fin n → Order :=
  fun i => if i = j then p else y i

def axis (n : Nat) : AxisMap (Coord n) := fun j d z q =>
  if hj : j < n then
    let i : Fin n := ⟨j,hj⟩
    let col := fun k p => z (k,stamp q.2 i p)
    copy d (col q.1) (q.2 i) ^^
      (if inc n j = q.1.val then adv d (col i) (q.2 i) else false)
  else z q

theorem axis_lin (j : Nat) (hj : j < n) (d : Bool) : Linear (axis n j d) := by
  intro z w
  funext q
  simp only [axis, hj, dite_true, add]
  cases d <;> cases q.2 ⟨j,hj⟩ <;> by_cases e : inc n j = q.1.val <;>
    simp [copy,adv,e,Bool.xor_comm,Bool.xor_left_comm]

def rest (j : Fin n) (x : Faces) (y : Fin n → Order) : Bool :=
  decide (∀ i : Fin n, i ≠ j → entry (x i.val) (y i) = true)

theorem val (k : Nat) (x : Faces) (l : Fin n) (y : Fin n → Order) :
    E (tensor n) n k x (l,y) =
      decide (k = l.val ∧ ∀ i : Fin n, entry (x i.val) (y i) = true) := by
  simp [E,pack,tensor]

theorem factor (k : Nat) (x : Faces) (l j : Fin n) (y : Fin n → Order) :
    E (tensor n) n k x (l,y) =
      (decide (k = l.val) && rest j x y && entry (x j.val) (y j)) := by
  rw [val]
  apply Bool.eq_iff_iff.mpr
  simp only [rest,decide_eq_true_eq,Bool.and_eq_true]
  grind

theorem input (k : Nat) (x : Faces) (l j : Fin n) (y : Fin n → Order) (p : Order) :
    E (tensor n) n k x (l,stamp y j p) =
      (decide (k = l.val) && rest j x y && entry (x j.val) p) := by
  rw [factor k x l j]
  have eq : rest j x (stamp y j p) = rest j x y := by
    unfold rest stamp
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq]
    grind
  simp [eq,show stamp y j p j = p by simp [stamp]]

theorem output (k : Nat) (x : Faces) (l j : Fin n) (y : Fin n → Order) (p : Face) :
    E (tensor n) n k (put x j.val p) (l,y) =
      (decide (k = l.val) && rest j x y && entry p (y j)) := by
  rw [factor k _ l j]
  have eq : rest j (put x j.val p) y = rest j x y := by
    unfold rest put
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq,Fin.val_inj]
    grind
  rw [eq]
  simp [put]

set_option maxHeartbeats 1200000 in
theorem axis_tensor (j : Nat) (hj : j < n) (b : Bool) (k : Nat) (x : Faces) :
    axis n j b (E (tensor n) n k x) =
      walk n (fun _ => b) (E (tensor n) n) 1 j k x := by
  funext ⟨l,y⟩
  let i : Fin n := ⟨j,hj⟩
  have out (k : Nat) (z : Face) := output k x l i y z
  have same (k : Nat) := factor k x l i y
  simp only [axis,hj,dite_true,walk]
  change (copy b (fun p => E (tensor n) n k x (l, stamp y i p)) (y i) ^^
    (if inc n j = l.val then adv b (fun p => E (tensor n) n k x (i,stamp y i p)) (y i)
      else false)) = _
  have iv : i.val = j := rfl
  simp only [input,iv]
  simp only [iv] at out same
  cases hx : x j <;> cases b <;>
    simp only [add, apply_ite (fun z : Space (Coord n) => z (l,y)),nilv,
      ite_true,ite_false,Bool.false_eq_true,out,same,hx] <;>
    cases y i <;> by_cases h : k = j <;> by_cases e : inc n j = l.val <;>
    simp [copy,adv,entry,h,e]


def pred (k : Fin n) : Fin n :=
  ⟨if k.val = 0 then n-1 else k.val-1, by split <;> omega⟩

def constants (c : Vec n) (q : Coord n) :=
  c (pred q.1) && decide (∀ j : Fin n, q.2 j = .zero)

def sweep (e : Vec n) := visitRun (axis n)
  (fun i => if h : i < n then e ⟨i,h⟩ else false) n 0

theorem const (k : Nat) : E (tensor n) n k (fun _ => a) =
    constants (fun i => decide (inc n i.val = k)) := by
  funext ⟨l,y⟩
  have e : inc n (pred l).val = l.val := by
    unfold inc pred
    simp only
    split <;> split <;> omega
  have g (j : Fin n) : entry a (y j) = true ↔ y j = .zero := by
    cases y j <;> decide
  rw [val]
  simp [constants,e,g,eq_comm]

theorem sweep_ext (d f : Nat → Bool) (h : ∀ i, i < n → d i = f i)
    (r j : Nat) (l : j+r ≤ n) (x : Space (Coord n)) :
    visitRun (axis n) d r j x = visitRun (axis n) f r j x := by
  induction r generalizing j x with
  | zero => rfl
  | succ r ih => rw [visitRun,visitRun,h j (by omega),ih _ (by omega)]

/-- In concrete coordinates the local expansion is a theorem. Identifying
the model's two operations suffices to instantiate the seed result. -/
theorem local_rules {M : Model n (Coord n) L} (K : M.K = constants) (S : M.step = sweep) :
    Local M (tensor n) (axis n) := by
  refine ⟨fun k _ => by rw [K]; exact const k,axis_lin,fun j hj b k _ x =>
    axis_tensor j hj b k x,?_⟩
  intro d u
  rw [S]
  exact sweep_ext _ d (fun i hi => by simp [hi]) n 0 (by omega) u

theorem seed {M : Model n (Coord n) L} (K : M.K = constants) (S : M.step = sweep)
    (hn : 1 < n) : Seed M (tensor n) :=
  (local_rules K S).seed hn


theorem linear_run (d : Nat → Bool) (r j : Nat) (l : j+r ≤ n) :
    Linear (visitRun (axis n) d r j) := by
  induction r generalizing j with
  | zero => intro x y; rfl
  | succ r ih =>
    intro x y
    simp only [visitRun,axis_lin j (by omega) (d j) x y,ih (j+1) (by omega) _ _]

def corner (n : Nat) := E (tensor n) n 0 (fun _ => t)

theorem fixed (d : Nat → Bool) (r j : Nat) (len : j+r = n) :
    visitRun (axis n) d r j (E (tensor n) n (if j = n then 0 else j) (fun _ => t)) =
      corner n := by
  induction r generalizing j with
  | zero => rw [ite_eq_left (show j = n by omega)]; rfl
  | succ r ih =>
    rw [visitRun,ite_eq_right (show j ≠ n by omega),axis_tensor j (by omega)]
    simp only [walk,ite_true]
    exact ih (j+1) (by omega)

theorem corner_ne (n : Nat) (hn : 0 < n) : corner n ≠ nilv := by
  intro h
  have he := congrFun h (⟨0,hn⟩, fun _ => Order.two)
  unfold corner at he
  rw [val] at he
  simp [entry,nilv] at he

theorem sweep_lin (e : Vec n) : Linear (sweep e) :=
  linear_run _ n 0 (by omega)

theorem kLin (n : Nat) : Linear (@constants n) := by
  intro x y
  funext q
  simp only [constants,add]
  cases decide (∀ j : Fin n, q.2 j = .zero) <;> simp

theorem fixes (e : Vec n) : sweep e (corner n) = corner n := by
  unfold sweep
  have h := fixed (n:=n) (fun i => if hi : i < n then e ⟨i,hi⟩ else false) n 0 (by omega)
  simp only [ite_self] at h
  exact h

end Raw
end Gasket.SeedProof
