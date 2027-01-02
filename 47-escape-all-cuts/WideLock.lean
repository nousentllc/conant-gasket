import WideFinite

/-!
# Locked states

If every coefficient of a state is divisible by 4 and the sum of those with both indices at least 2 is
`4` modulo 8, the same holds after every digit pair.  So the size never falls below `1/4` again.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide

/-- The conserved parity, as a sum in `ZMod 8`. -/
def Φ (M : ℕ) (X : Arr) : ZMod 8 := ∑ i ∈ Finset.Ico 2 M, ∑ j ∈ Finset.Ico 2 M, X i j

theorem four (n : ℕ) : 4*(n : ZMod 8) = if n % 2 = 1 then 4 else 0 := by
  have h : ((n%2 : ℕ) : ZMod 8)*4 = (n : ZMod 8)*4 := by
    have : ((n/2*8 : ℕ) : ZMod 8) = 0 := by
      rw [Nat.cast_mul]; exact mul_eq_zero_of_right _ (by decide)
    have e := congrArg (Nat.cast : ℕ → ZMod 8) (show n*4 = n/2*8 + n%2*4 by omega)
    rw [Nat.cast_add,this,zero_add] at e
    push_cast at e ⊢; exact e.symm
  rw [mul_comm,← h]
  rcases Nat.mod_two_eq_zero_or_one n with g|g <;> rw [g] <;> decide

theorem jPar (q e a k : ℕ) (ha : 2 ≤ a) : 4*Jm q e a k = if k = a+1 ∨ a = 2 ∧ k = 2 then 4 else 0 := by
  rw [Jm,four]
  congr 1
  apply propext
  by_cases h2 : a = 2
  · subst h2
    have := AllCuts.rowTwo q e (CutOps.ht q) (CutOps.et e) k
    change jn q e 2 k % 2 = _ at this
    rw [this]; split <;> omega
  rcases lt_trichotomy k (a+1) with h|h|h
  · have : 2 ∣ jn q e a k := by
      rcases (show k = a ∨ k < a by omega) with g|g
      · subst g; exact (dvd_pow_self 2 (by omega)).trans (AllCuts.diagonal q e (CutOps.ht q) (CutOps.et e) k)
      · exact (dvd_pow_self 2 (by omega)).trans (AllCuts.lower q e (CutOps.ht q) (CutOps.et e) a k g)
    omega
  · subst h
    have := AllCuts.superOdd q e (CutOps.ht q) (CutOps.et e) a
    change jn q e a (a+1) % 2 = 1 at this
    omega
  · rw [jn,AllCuts.band _ _ _ _ _ _ h]; omega

theorem sPar (q e a k : ℕ) (ha : 2 ≤ a) : 4*Sm q e a k = 0 := by
  by_cases h3 : 3 ≤ a
  · by_cases h : k ≤ a
    · rw [sHigh _ _ _ _ h3 h,mul_zero]
    · rw [sBand _ _ _ _ (by omega),mul_zero]
  have : a = 2 := by omega
  subst this
  rw [Sm,four,ite_eq_right]
  have : 2 ∣ sn q e 2 k := by
    by_cases h : k ≤ 2
    · rw [sn,AllCuts.S,ite_eq_left h]
      by_cases g : k = 2
      · subst g
        rw [Nat.sub_self,AllCuts.zeroCoeff]
        exact Dvd.dvd.mul_left (dvd_pow ⟨2*q+1,by unfold AllCuts.width; omega⟩ two_ne_zero) _
      · refine Dvd.dvd.mul_right (dvd_pow_self 2 ?_) _
        interval_cases k <;> first | omega | decide
    · rw [sn,AllCuts.S,ite_eq_right h]; exact dvd_zero _
  omega

theorem colJ (q e M k : ℕ) (hk : k < M) :
    4*∑ a ∈ Finset.Ico 2 M, Jm q e a k = 4*(if 2 ≤ k then 1 else 0) := by
  rw [Finset.mul_sum,Finset.sum_congr rfl fun a ha => jPar q e a k (Finset.mem_Ico.mp ha).1]
  by_cases h : 2 ≤ k
  · rw [Finset.sum_eq_single (max 2 (k-1))]
    · rw [ite_eq_left (by omega),ite_eq_left h]; decide
    · intro a ha ne
      have := Finset.mem_Ico.mp ha
      exact ite_eq_right (by omega)
    · intro no; exact absurd (Finset.mem_Ico.mpr ⟨by omega,by omega⟩) no
  · rw [ite_eq_right h,mul_zero]
    exact Finset.sum_eq_zero fun a ha => ite_eq_right (by have := Finset.mem_Ico.mp ha; omega)
theorem colS (q e M k : ℕ) : 4*∑ a ∈ Finset.Ico 2 M, Sm q e a k = 0 := by
  rw [Finset.mul_sum]
  exact Finset.sum_eq_zero fun a ha => sPar q e a k (Finset.mem_Ico.mp ha).1

theorem swap4 {α β : Type} (s : Finset α) (t : Finset β) (f : α → α → β → β → ZMod 8) :
    ∑ a ∈ s, ∑ c ∈ s, ∑ i ∈ t, ∑ j ∈ t, f a c i j = ∑ i ∈ t, ∑ j ∈ t, ∑ a ∈ s, ∑ c ∈ s, f a c i j := by
  have h (g : α → α → β → ZMod 8) : ∑ a ∈ s, ∑ c ∈ s, ∑ i ∈ t, g a c i = ∑ i ∈ t, ∑ a ∈ s, ∑ c ∈ s, g a c i := by
    rw [Finset.sum_congr rfl fun a _ => Finset.sum_comm]
    exact Finset.sum_comm
  rw [h]
  exact Finset.sum_congr rfl fun i _ => h _

theorem phiMm (M : ℕ) (A B X : Arr) : Φ M (mm M A B X) = ∑ i ∈ Finset.range M, ∑ j ∈ Finset.range M,
    (∑ a ∈ Finset.Ico 2 M, A a i) * (∑ c ∈ Finset.Ico 2 M, B c j) * X i j := by
  unfold Φ mm
  rw [swap4]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro j _
  rw [Finset.sum_mul_sum,Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => (Finset.sum_mul _ _ _).symm

theorem tauEven : ∀ c : Fin 4, ∀ i j : Fin 6, 2 ≤ i.val → 2 ≤ j.val → tauN c i j % 2 = 0 := by decide +kernel
theorem tautEven (q i j : ℕ) (hi : 2 ≤ i) (hj : 2 ≤ j) : tauT q i j % 2 = 0 := by
  unfold tauT; split
  · rename_i g; exact tauEven ⟨q%4,Nat.mod_lt _ (by decide)⟩ ⟨i,g.1⟩ ⟨j,g.2⟩ hi hj
  · rfl
theorem fourPow {n : ℕ} (h : 1 ≤ n) : 4*(2:ZMod 8)^n = 0 := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [pow_add,← mul_assoc,show (4:ZMod 8)*2^1 = 0 by decide,zero_mul]

theorem cwEven (q a c i j : ℕ) (ha : 2 ≤ a) (hc : 2 ≤ c) (hj : j ≤ 1) : 4*cw q a c i j = 0 := by
  unfold cw; split
  · rename_i h
    by_cases p : 1 ≤ i*(a-i)+j*(c-j)
    · rw [mul_left_comm,fourPow p,mul_zero]
    · have hj0 : j = 0 := by
        by_contra n
        have : j = 1 := by omega
        subst this; omega
      subst hj0
      by_cases hi : i = 0
      · subst hi
        rw [← mul_assoc,four,ite_eq_right (by have := tautEven q a c ha hc; simpa using this),zero_mul]
      · have : a-i = 0 := by
          by_contra n
          exact p ((Nat.mul_pos (by omega) (by omega)).trans_le (Nat.le_add_right _ _))
        rw [this,tautZero q 0 _ (Or.inl rfl)]; simp
  · rw [mul_zero]

abbrev next (q e f M : ℕ) (X : Arr) : Arr := tt q M (Jm q e) (Sm q e) (Jm q f) (Sm q f) X

theorem conserve (q e f M : ℕ) (X : Arr) (h : ∀ i j, 2*X i j = 0) :
    (∀ i j, 2*next q e f M X i j = 0) ∧ Φ M (next q e f M X) = Φ M X := by
  let χ : Arr := fun i j => if X i j = 0 then 0 else 1
  have hX : ∀ i j, X i j = 4*χ i j := by
    have key : ∀ x : ZMod 8, 2*x = 0 → x = 4*(if x = 0 then 0 else 1) := by decide
    exact fun i j => key _ (h i j)
  have lin (A B : Arr) (a c : ℕ) : mm M A B X a c = 4*mm M A B χ a c := by
    unfold mm
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _
    rw [hX]; ring
  have clin (Y Z : Arr) (hY : ∀ i j, Y i j = 4*Z i j) (a c : ℕ) : cv q M Y a c = 4*cv q M Z a c := by
    unfold cv
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _
    rw [hY]; ring
  have z8 : ∀ x : ZMod 8, 2*(4*x) = 0 := by decide
  constructor
  · intro a c
    unfold next tt
    rw [lin,lin,clin _ _ (lin _ _),mul_add,mul_add,z8,z8,z8]; ring
  · have s1 : Φ M (mm M (Jm q e) (Jm q f) X) = Φ M X := by
      rw [phiMm]
      have e1 : ∀ i ∈ Finset.range M, ∑ j ∈ Finset.range M,
          (∑ a ∈ Finset.Ico 2 M, Jm q e a i) * (∑ c ∈ Finset.Ico 2 M, Jm q f c j) * X i j =
          if 2 ≤ i then ∑ j ∈ Finset.range M, (if 2 ≤ j then X i j else 0) else 0 := by
        intro i hi
        have t : ∀ j ∈ Finset.range M, (∑ a ∈ Finset.Ico 2 M, Jm q e a i) * (∑ c ∈ Finset.Ico 2 M, Jm q f c j) * X i j =
            (if 2 ≤ i then 1 else 0) * (if 2 ≤ j then X i j else 0) := by
          intro j hj
          have u := colJ q e M i (Finset.mem_range.mp hi)
          have v := colJ q f M j (Finset.mem_range.mp hj)
          rw [hX i j]
          generalize (∑ a ∈ Finset.Ico 2 M, Jm q e a i) = x at *
          generalize (∑ c ∈ Finset.Ico 2 M, Jm q f c j) = y at *
          calc x*y*(4*χ i j) = (4*x)*y*χ i j := by ring
            _ = (if 2 ≤ i then 1 else 0)*(4*y)*χ i j := by rw [u]; ring
            _ = _ := by rw [v]; split <;> split <;> ring
        rw [Finset.sum_congr rfl t]
        split <;> simp
      rw [Finset.sum_congr rfl e1]
      unfold Φ
      have sub : Finset.Ico 2 M ⊆ Finset.range M := fun x hx => by
        have := Finset.mem_Ico.mp hx; exact Finset.mem_range.mpr this.2
      have out : ∀ x ∈ Finset.range M, x ∉ Finset.Ico 2 M → ¬2 ≤ x := fun x hx no g =>
        no (Finset.mem_Ico.mpr ⟨g,Finset.mem_range.mp hx⟩)
      rw [← Finset.sum_subset sub fun x hx no => ite_eq_right (out x hx no)]
      apply Finset.sum_congr rfl
      intro i hi
      rw [ite_eq_left (Finset.mem_Ico.mp hi).1,← Finset.sum_subset sub fun x hx no => ite_eq_right (out x hx no)]
      exact Finset.sum_congr rfl fun j hj => ite_eq_left (Finset.mem_Ico.mp hj).1
    have s2 : Φ M (mm M (Sm q e) (Sm q f) X) = 0 := by
      rw [phiMm]
      refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
      rw [hX,show ∀ x y z : ZMod 8, x*y*(4*z) = 4*x*(y*z) by intros; ring,colS,zero_mul]
    have s3 : Φ M (cv q M (mm M (Jm q e) (Sm q f) X)) = 0 := by
      refine Finset.sum_eq_zero fun a ha => Finset.sum_eq_zero fun c hc =>
        Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
      have ha := (Finset.mem_Ico.mp ha).1
      have hc := (Finset.mem_Ico.mp hc).1
      rw [lin]
      by_cases hj : j ≤ 1
      · rw [mul_left_comm,← mul_assoc,cwEven q a c i j ha hc hj,zero_mul]
      · rw [show 4*mm M (Jm q e) (Sm q f) χ i j = 0 by
          unfold mm
          rw [Finset.mul_sum]
          refine Finset.sum_eq_zero fun u _ => ?_
          rw [Finset.mul_sum]
          refine Finset.sum_eq_zero fun v _ => ?_
          rw [show ∀ x y z : ZMod 8, 4*(x*y*z) = x*(4*y)*z by intros; ring,sPar q f j v (by omega)]; ring,mul_zero]
    have split : Φ M (next q e f M X) = Φ M (mm M (Jm q e) (Jm q f) X) + Φ M (mm M (Sm q e) (Sm q f) X) +
        Φ M (cv q M (mm M (Jm q e) (Sm q f) X)) := by
      unfold Φ next tt
      simp only [Finset.sum_add_distrib]
    rw [split,s1,s2,s3]; ring

theorem nextRel {M q : ℕ} (hM : 5 ≤ M) (e f : ℕ) {x : F} {X : Arr} (h : Rel M x X) :
    Rel M (T q e f x) (next q e f M X) := by
  rw [split]
  exact levelRel hM (jEntries q e) (sEntries q e) (jEntries q f) (sEntries q f) (sBand q f) h

def Locked (x : F) := ∃ M X, 5 ≤ M ∧ Rel M x X ∧ (∀ i j, 2*X i j = 0) ∧ Φ M X = 4
theorem Locked.step {x : F} (h : Locked x) (q e f : ℕ) : Locked (T q e f x) := by
  obtain ⟨M,X,hM,r,z,p⟩ := h
  have c := conserve q e f M X z
  exact ⟨M,_,hM,nextRel hM e f r,c.1,c.2.trans p⟩
theorem Locked.walk {x : F} (h : Locked x) (q : ℕ) (w : Word) : Locked (walk q x w) := by
  induction w generalizing x with
  | nil => exact h
  | cons d w ih => exact ih (h.step q d.1 d.2)
theorem Locked.big {x : F} (h : Locked x) : dy 3 < ‖x‖ := by
  obtain ⟨M,X,_,r,_,p⟩ := h
  by_contra! no
  have : ∀ i j, X i j = 0 := fun i j => (r.rel i j).only (R.zero_iff.mpr ((coord x _).trans no))
  have : Φ M X = 0 := Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => this i j
  rw [this] at p
  exact absurd p (by decide)

/-! ### The filter ends in a locked state -/
theorem castMod (q : ℕ) : ((q%8 : ℕ) : ZMod 8) = q := ZMod.natCast_mod q 8
theorem cwMod (q : ℕ) : cw (q%8) = cw q := by
  funext a c i j
  have : tauT (q%8) (a-i) (c-j) = tauT q (a-i) (c-j) := by unfold tauT; rw [show q%8%4 = q%4 by omega]
  rw [cw,cw,this]

theorem good.at {q n : ℕ} {A B A' B' : Arr} (h : good q n A B A' B') (a c : ℕ) (x : a < 5) (y : c < 5) :
    mm 5 A B' (lit q n) a c = lit q (n+1) a c ∧
    mm 5 A A' (lit q n) a c + mm 5 B B' (lit q n) a c + cv q 5 (lit q (n+1)) a c = lit q (n+2) a c :=
  h ⟨a,x⟩ ⟨c,y⟩
attribute [local irreducible] lit mm cw

theorem advance (q n : ℕ) (A B A' B' : Arr) {E G E' G' : Arr} (h : good (q%8) n A B A' B')
    (ha : ∀ a k, a < 5 → k < 5 → E a k = A a k) (hb : ∀ a k, a < 5 → k < 5 → G a k = B a k)
    (ha' : ∀ a k, a < 5 → k < 5 → E' a k = A' a k) (hb' : ∀ a k, a < 5 → k < 5 → G' a k = B' a k)
    (a c : ℕ) (x : a < 5) (y : c < 5) : tt q 5 E G E' G' (lit (q%8) n) a c = lit (q%8) (n+2) a c := by
  have cm (U V U' V' : Arr) (hu : ∀ a k, a < 5 → k < 5 → U a k = U' a k) (hv : ∀ a k, a < 5 → k < 5 → V a k = V' a k)
      (X : Arr) (a c : ℕ) (x : a < 5) (y : c < 5) : mm 5 U V X a c = mm 5 U' V' X a c := by
    unfold mm
    exact Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj => by
      rw [hu a i x (Finset.mem_range.mp hi),hv c j y (Finset.mem_range.mp hj)]
  have v : cv q 5 (mm 5 E G' (lit (q%8) n)) a c = cv (q%8) 5 (lit (q%8) (n+1)) a c := by
    unfold cv
    rw [cwMod]
    exact Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj => by
      rw [cm _ _ _ _ ha hb' _ i j (Finset.mem_range.mp hi) (Finset.mem_range.mp hj),
        (h.at i j (Finset.mem_range.mp hi) (Finset.mem_range.mp hj)).1]
  rw [← (h.at a c x y).2,tt,cm _ _ _ _ ha ha' _ a c x y,cm _ _ _ _ hb hb' _ a c x y,v]

theorem Rel.replace {M : ℕ} {x : F} {X Y : Arr} (h : Rel M x X) (hy : Out M Y) (e : ∀ i j, i < M → j < M → X i j = Y i j) :
    Rel M x Y := by
  have : X = Y := by
    funext i j
    by_cases g : i < M ∧ j < M
    · exact e i j g.1 g.2
    · rw [h.out i j (by omega),hy i j (by omega)]
  exact this ▸ h

theorem spikeRel (q : ℕ) : Rel 5 spike (lit (q%8) 0) := by
  refine ⟨fun i j => ?_,litOut _ _⟩
  rw [spikeAt]
  by_cases g : i < 5 ∧ j < 5
  · have := stage0 ⟨q%8,Nat.mod_lt _ (by decide)⟩ ⟨i,g.1⟩ ⟨j,g.2⟩
    simp only at this
    rw [this]
    by_cases h : i = 1 ∧ j = 1
    · rw [ite_eq_left h,ite_eq_left (by rw [h.1,h.2])]; simpa using R.nat 1
    · rw [ite_eq_right h,ite_eq_right (by rintro e; exact h ⟨congrArg Prod.fst e,congrArg Prod.snd e⟩)]; exact R.zero
  · rw [litOut _ _ i j (by omega),ite_eq_right (by rintro e; have a := congrArg Prod.fst e; have b := congrArg Prod.snd e; simp only at a b; omega)]
    exact R.zero

theorem filterRel (q n : ℕ) (hn : n ≤ 4) : Rel 5 (pow q spike n) (lit (q%8) (2*n)) := by
  induction n with
  | zero => exact spikeRel q
  | succ n ih =>
    have h := ih (by omega)
    have l := levelRel (q:=q) le_rfl (djEntries q 1) (dsEntries q 1) (djEntries q 1) (dsEntries q 1)
      (fun a k g => by rw [sBand _ _ _ _ g,sBand _ _ _ _ g,sub_self]) h
    rw [← ddFormula] at l
    refine l.replace (litOut _ _) fun i j hi hj => ?_
    have g := stageD ⟨q%8,Nat.mod_lt _ (by decide)⟩ ⟨n,by omega⟩
    simp only at g
    rw [castMod] at g
    exact advance q (2*n) _ _ _ _ g
      (fun a k ha hk => by rw [jForm _ _ _ _ (by decide) ha hk,jForm _ _ _ _ (by decide) ha hk]; rfl)
      (fun a k ha hk => by rw [sForm _ _ _ _ (by decide) ha hk,sForm _ _ _ _ (by decide) ha hk]; rfl)
      (fun a k ha hk => by rw [jForm _ _ _ _ (by decide) ha hk,jForm _ _ _ _ (by decide) ha hk]; rfl)
      (fun a k ha hk => by rw [sForm _ _ _ _ (by decide) ha hk,sForm _ _ _ _ (by decide) ha hk]; rfl) i j hi hj

theorem wordLen (q : ℕ) : (word q).length = 5 := by unfold word; split <;> rfl
theorem wordBelow (q : ℕ) : Below 2 (word q) := by unfold word; split <;> (unfold Below; decide)

theorem lockedFilter (q : ℕ) : Locked (walk q (pow q spike 4) (word (q%8))) := by
  have step : ∀ n ≤ 5, Rel 5 (walk q (pow q spike 4) ((word (q%8)).take n)) (lit (q%8) (8+2*n)) := by
    intro n hn
    induction n with
    | zero => exact filterRel q 4 le_rfl
    | succ n ih =>
      have h := ih (by omega)
      have len := wordLen (q%8)
      have e : (word (q%8)).take (n+1) = (word (q%8)).take n ++ [(word (q%8)).getD n (0,0)] := by
        rw [List.take_add_one,List.getElem?_eq_getElem (by omega),List.getD_eq_getElem _ _ (by omega)]; rfl
      have b := wordBelow (q%8) ((word (q%8)).getD n (0,0)) (by
        rw [List.getD_eq_getElem _ _ (by omega)]; exact List.getElem_mem _)
      rw [e,join]
      change Rel 5 (T q _ _ _) _
      refine (nextRel le_rfl _ _ h).replace (litOut _ _) fun i j hi hj => ?_
      have g := stageW ⟨q%8,Nat.mod_lt _ (by decide)⟩ ⟨n,by omega⟩
      simp only at g
      rw [castMod] at g
      exact advance q (8+2*n) _ _ _ _ g (fun a k ha hk => jForm _ _ _ _ (by have := b.1; omega) ha hk)
        (fun a k ha hk => sForm _ _ _ _ b.1 ha hk) (fun a k ha hk => jForm _ _ _ _ (by have := b.2; omega) ha hk)
        (fun a k ha hk => sForm _ _ _ _ b.2 ha hk) i j hi hj
  have h := step 5 le_rfl
  rw [List.take_of_length_le (wordLen _).le] at h
  have s := stage18 ⟨q%8,Nat.mod_lt _ (by decide)⟩
  refine ⟨5,_,le_rfl,h,fun i j => ?_,s.2⟩
  by_cases g : i < 5 ∧ j < 5
  · exact s.1 ⟨i,g.1⟩ ⟨j,g.2⟩
  · rw [litOut _ _ i j (by omega),mul_zero]
end Wide
