import Seed
import Lift

/-! The high parity laws follow directly from the visit expansion.
No hypothesis on the list of sweep successors is needed. -/
namespace Gasket.Direct
open Gasket Gasket.High Gasket.High.Face Gasket.Settlement Gasket.SeedProof

variable {n : Nat} {I L : Type} {M : Model n I L} {enc : State → Space I}
variable {r j k h : Nat} {x : Faces} {d : Nat → Bool} {g : Space I → Space I}

/-- A t cannot be copied. If the cursor has passed the field, or the
field lies beyond the t, the rest of the sweep is zero. -/
theorem blocked_t (f : EndVal I) (len : j+r = n) (hh : h < n) (before : j ≤ h)
    (miss : k < j ∨ h < k) (ht : x h = t) :
    walk n d f r j k x = nilv := by
  induction r generalizing j x with
  | zero => omega
  | succ r ih =>
    have ne : k ≠ j := by omega
    by_cases eq : h = j
    · subst h
      simp [walk,ht,ne]
    have c (u : Face) := ih (j:=j+1) (x:=put x j u) (by omega) (by omega)
      (by omega) (by simp [put,eq,ht])
    cases hx : x j <;> simp [walk,hx,ne,c]

/-- Stopped summands containing a t before the field are erased on
the next sweep. -/
theorem stopped_t (R : Rules M enc) (len : j+r = n) (hk : h < k) (lt : k < j)
    (ht : x h = t) : Tail M (walk n d (E enc n) r j k x) := by
  induction r generalizing j x with
  | zero =>
    intro e
    let b : Nat → Bool := fun i => if hz : i < n then e ⟨i,hz⟩ else false
    have eq : e = (fun i => b i.val) := by funext i; simp [b,i.isLt]
    rw [walk,eq,R.expand b k (by omega)]
    exact blocked_t _ (by omega) (by omega) (by omega) (.inr hk) ht
  | succ r ih =>
    have c (u : Face) := ih (j:=j+1) (x:=put x j u) (by omega) (by omega)
      (by simp [put,show h ≠ j by omega,ht])
    cases hx : x j with
    | a => simpa [walk,hx,Nat.ne_of_lt lt] using c (if d j then v else a)
    | v => simpa [walk,hx,Nat.ne_of_lt lt] using tail_add (c (if d j then v else a)) (c t)
    | t => simp [walk,hx,Nat.ne_of_lt lt,Tail,(M.stepLin _).zero]

def Kills (M : Model n I L) (g : Space I → Space I) :=
  ∀ u, Tail M u → g u = nilv

theorem kills_run (e : Vec n) (w : Word n) : Kills M (run M.step (e :: w)) := by
  intro u hu
  change run M.step w (M.step e u) = nilv
  rw [hu e,(linRun M.stepLin w).zero]

/-- In an aligned suffix with t present, only the uninterrupted chain
of advances contributes to a readout after at least one further sweep. -/
theorem follow (R : Rules M enc) (lin : Linear g) (kill : Kills M g)
    {P : Space I → Prop} (len : j+r = n) (hh : h < n) (ht : x h = t)
    (fail : ∀ i, j ≤ i → i < n → x i = a → d i = false → P nilv)
    (ok : ∀ y, (∀ i, i < n → (i < j → y i = x i) ∧
       (j ≤ i → Advance (x i) (d i) (y i))) → P (g (E enc n 0 y))) :
    P (g (walk n d (E enc n) r j (if j = n then 0 else j) x)) := by
  induction r generalizing j x with
  | zero =>
    rw [walk,ite_eq_left (show j = n by omega)]
    exact ok x fun i hi => ⟨fun _ => rfl,by omega⟩
  | succ r ih =>
    have c (u : Face) (ne : h ≠ j) :
        g (walk n d (E enc n) r (j+1) j (put x j u)) = nilv := by
      have eq : put x j u h = t := by simp [put,ne,ht]
      by_cases b : h < j
      · exact kill _ (stopped_t R (by omega) b (by omega) eq)
      rw [blocked_t _ (by omega) hh (by omega) (.inl (by omega)) eq,lin.zero]
    have next (z : Faces) (here : Advance (x j) (d j) (z j))
        (away : ∀ i, i ≠ j → z i = x i) :
        P (g (walk n d (E enc n) r (j+1) (inc n j) z)) := by
      have bz : z h = t := by
        by_cases ne : h = j
        · subst h; rw [ht] at here; exact here
        rw [away _ ne,ht]
      apply ih (by omega) bz
      · intro i ge hi eq
        rw [away i (by omega)] at eq
        exact fail i (by omega) hi eq
      · intro y hy
        apply ok
        intro i hi
        by_cases ne : i = j
        · subst i
          rw [(hy j hi).1 (by omega)]
          exact ⟨by omega,fun _ => here⟩
        constructor
        · intro lt; rw [(hy i hi).1 (by omega),away _ ne]
        · intro ge; rw [← away _ ne]; exact (hy i hi).2 (by omega)
    rw [ite_eq_right (show j ≠ n by omega)]
    cases hx : x j with
    | a =>
      have ne : h ≠ j := by intro e; subst h; simp [hx] at ht
      simp only [walk,hx,lin _ _,c _ ne,nil_add,true_and]
      cases hd : d j with
      | false => simpa [lin.zero] using fail j (by omega) (by omega) hx hd
      | true => exact next x (by simp [Advance,hx,hd]) (fun _ _ => rfl)
    | v =>
      have ne : h ≠ j := by intro e; subst h; simp [hx] at ht
      simp only [walk,hx,lin _ _,c _ ne,nil_add,ite_true]
      apply next
      · cases hd : d j <;> simp [Advance,hx,put]
      · intro i hi; split <;> simp [put,hi]
    | t =>
      simp only [walk,hx,ite_true]
      exact next x (by simp [Advance,hx]) (fun _ _ => rfl)

def Clean (n : Nat) (x : Faces) := ∀ i, i < n → x i ≠ a

theorem aligned (R : Rules M enc) (lin : Linear g) (kill : Kills M g)
    {P : Space I → Prop} (hh : h < n) (ht : x h = t)
    (ha : ∀ i, i < n → x i = a → d i = false ∧ P nilv)
    (ok : ∀ y, y h = t → Clean n y → (∀ i, i < n → d i = true → y i = t) →
       P (g (E enc n 0 y))) :
    P (g (M.step (fun i => d i.val) (E enc n 0 x))) := by
  rw [R.expand d 0 (by omega)]
  suffices p : P (g (walk n d (E enc n) n 0 (if 0=n then 0 else 0) x)) from by simpa using p
  apply follow R lin kill (by omega) hh ht
  · exact fun i _ hi e _ => (ha i hi e).2
  intro y hy
  have adv (i : Nat) (hi : i < n) := (hy i hi).2 (by omega)
  have good (i : Nat) (hi : i < n) : y i ≠ a ∧ (d i = true → y i = t) := by
    have hq := adv i hi
    cases hx : x i with
    | a => simp [hx,Advance,(ha i hi hx).1] at hq
    | v =>
      simp [hx,Advance] at hq
      cases hd : d i <;> simp [hq,hd]
    | t =>
      simp [hx,Advance] at hq
      simp [hq]
  have hh' := adv h hh
  rw [ht] at hh'
  exact ok y hh' (fun i hi => (good i hi).1) (fun i hi => (good i hi).2)

theorem kills_app (w : Word n) : Kills M (run M.step (w ++ [allv,allv])) := by
  cases w with
  | nil => exact kills_run _ _
  | cons _ _ => exact kills_run _ _

/-- Any aligned chain with t and no a survives all prefixes. -/
theorem hit (R : Rules M enc) (corner : enc (pole n) = M.z)
    (hh : h < n) (ht : x h = t) (clean : Clean n x) (w : Word n) :
    run M.step (w ++ [allv,allv]) (E enc n 0 x) = M.z := by
  induction w generalizing x with
  | nil =>
    apply aligned (d:=fun _ => true) R (M.stepLin allv)
      (fun u hu => hu allv) (P:=fun z => z = M.z) hh ht
      (fun i hi e => False.elim (clean i hi e))
    intro y _ _ all
    have eq : pack n 0 y = pole n := by
      unfold pack pole
      congr 1
      apply List.ext_getElem
      · simp
      · intro i hi _
        simp at hi
        simp [all i hi rfl]
    unfold E
    rw [eq,corner,M.fixes]
  | cons e w ih =>
    let b : Nat → Bool := fun i => if hz : i < n then e ⟨i,hz⟩ else false
    have eq : e = (fun i => b i.val) := by funext i; simp [b,i.isLt]
    rw [eq]
    exact aligned (d:=b) R (linRun M.stepLin _) (kills_app w) (P:=fun z => z = M.z)
      hh ht (fun i hi e => False.elim (clean i hi e)) (fun y ty cy _ => ih ty cy)

/-- A zero sweep on an aligned generator either kills it or removes
all a factors on the surviving branch. -/
theorem clear (R : Rules M enc) (corner : enc (pole n) = M.z)
    (hh : h < n) (ht : x h = t) :
    run M.step [nilv,allv,allv] (E enc n 0 x) = nilv ∨
    run M.step [nilv,allv,allv] (E enc n 0 x) = M.z := by
  exact aligned (d:=fun _ => false) R (linRun M.stepLin [allv,allv]) (kills_run _ _)
    (P:=fun z => z = nilv ∨ z = M.z) hh ht (fun _ _ _ => ⟨rfl,.inl rfl⟩)
    (fun y ty cy _ => .inr (hit R corner hh ty cy []))

def Line (M : Model n I L) (u : Space I) := u = nilv ∨ u = M.z
theorem line_add {u z : Space I} (p : Line M u) (q : Line M z) : Line M (add u z) := by
  unfold Line at *
  rcases p with rfl | rfl <;> rcases q with rfl | rfl <;> simp

/-- Initially the field may be unaligned. Expand the copy prefix up
to the field. Each remaining summand is handled by the aligned lemma. -/
theorem first (R : Rules M enc) (corner : enc (pole n) = M.z)
    (len : j+r = n) (hh : h < n) (ht : x h = t) (jk : j ≤ k) (kh : k ≤ h) :
    Line M (run M.step [nilv,allv,allv]
      (walk n (fun _ => false) (E enc n) r j k x)) := by
  induction r generalizing j x with
  | zero => omega
  | succ r ih =>
    by_cases eq : j = k
    · subst k
      have p := follow (d:=fun _ => false) (j:=j) (r:=r+1) R
        (linRun M.stepLin [nilv,allv,allv]) (kills_run _ _) (P:=Line M)
        len hh ht (fun _ _ _ _ _ => .inl rfl)
      rw [ite_eq_right (show j ≠ n by omega)] at p
      apply p
      intro y hy
      have ty := (hy h hh).2 kh
      rw [ht] at ty
      exact clear R corner hh ty
    have c (u : Face) := ih (j:=j+1) (x:=put x j u)
      (by omega) (by simp [put,show h ≠ j by omega,ht]) (by omega)
    have lin := linRun M.stepLin [nilv,allv,allv]
    cases hx : x j with
    | a => simpa [walk,hx] using c a
    | v =>
      simp only [walk,hx,ite_eq_right (Ne.symm eq),Bool.false_eq_true,ite_false,add_nil,lin _ _]
      exact line_add (c a) (c t)
    | t =>
      rw [walk,hx]
      simp only [ite_eq_right (Ne.symm eq),lin.zero]
      exact .inl rfl

theorem unpack (s : State) (len : s.axes.length = n) :
    ∃ x, s = pack n s.wait x := by
  let f : Faces := fun i => s.axes[i]?.getD a
  refine ⟨f,?_⟩
  have eq : (List.range n).map f = s.axes := by
    apply List.ext_getElem
    · simp [len]
    · intro i hi hj
      simp [f,hj]
  unfold pack
  rw [eq]

theorem generator (R : Rules M enc) (corner : enc (pole n) = M.z)
    (s : State) (hs : Mixed n s) : Line M (run M.step finish (enc s)) := by
  obtain ⟨x,eq⟩ := unpack s hs.2.1
  have mem := hs.1
  rw [eq] at mem
  simp [pack] at mem
  obtain ⟨h,hh,ht⟩ := mem
  rw [eq]
  change Line M (run M.step [nilv,allv,allv] (M.step nilv (E enc n s.wait x)))
  have zero := R.expand (fun _ => false) s.wait hs.2.2 x
  change M.step nilv _ = _ at zero
  rw [zero]
  by_cases le : s.wait ≤ h
  · exact first R corner (by omega) hh ht (by omega) le
  rw [blocked_t _ (by omega) hh (by omega) (.inr (by omega)) ht,(linRun M.stepLin _).zero]
  exact .inl rfl

theorem cleanup (R : Rules M enc) (corner : enc (pole n) = M.z)
    (kernel : ∀ x, M.project x = nilv →
      ∃ xs, (∀ s ∈ xs, Mixed n s) ∧ x = xorList enc xs) : Cleanup M := by
  intro x hx
  obtain ⟨xs,all,rfl⟩ := kernel x hx
  clear hx
  have lin := linRun M.stepLin finish
  induction xs with
  | nil => exact .inl lin.zero
  | cons s xs ih =>
    obtain ⟨m,rest⟩ := List.forall_mem_cons.mp all
    rw [xorList,lin _ _]
    exact line_add (generator R corner s m) (ih rest)

theorem protect (R : Rules M enc) (corner : enc (pole n) = M.z) :
    Protected M enc := by
  intro s len hs w
  obtain ⟨x,eq⟩ := unpack s len
  obtain ⟨hw,⟨tail,head⟩,clean⟩ := hs
  rw [eq,hw] at head clean ⊢
  have hp : 0 < n := by
    have l := congrArg List.length head
    simp [pack] at l
    omega
  have ht : x 0 = t := by
    have e := congrArg (fun l : List Face => l[0]?) head
    simpa [pack,hp] using e
  have ok : Clean n x := by
    intro i hi
    exact clean _ (by simp [pack]; exact ⟨i,hi,rfl⟩)
  have cat' : w ++ finish = (w ++ [nilv,nilv]) ++ [allv,allv] := by
    simp [finish]
  rw [cat']
  exact hit R corner hp ht ok _

end Gasket.Direct
