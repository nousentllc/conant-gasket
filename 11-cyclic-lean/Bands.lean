import Settlement

/-! A nonempty advance run visits [nx i,j] and all other axes copy. -/
namespace Gasket.Bands
open Gasket.Settlement
variable {n : Nat} {I L T : Type} {M : Model n I L}

def sumL {A : Type} (f : A → Space L) : List A → Space L
| [] => nilv
| a :: xs => add (f a) (sumL f xs)
def total (f : Fin n → Space L) := sumL f (List.finRange n)
theorem addSwap (a b c d : Space L) :
    add (add a b) (add c d) = add (add a c) (add b d) := by
  funext k; simp only [add, Bool.xor_assoc]; rw [Bool.xor_left_comm (b k)]

theorem hom (f : Space L → Space T) (hf : Linear f) (v : Fin n → Space L) :
    f (total v) = total (fun i => f (v i)) := by
  unfold total
  induction List.finRange n with
  | nil => exact hf.zero
  | cons x xs ih => rw [sumL, hf _ _,ih,sumL]

theorem sum_add (u v : Fin n → Space L) :
    total (fun i => add (u i) (v i)) = add (total u) (total v) := by
  unfold total
  induction List.finRange n with
  | nil => simp [sumL]
  | cons a l ih => simp only [sumL,ih]; apply addSwap

theorem only (f : Fin n → Space L) (j : Fin n) (hf : ∀ i, i ≠ j → f i = nilv) :
    total f = f j := by
  have aux (l : List (Fin n)) (nd : l.Nodup) : sumL f l = if j ∈ l then f j else nilv := by
    induction l with
    | nil => simp [sumL]
    | cons a l ih =>
      obtain ⟨ha,hl⟩ := List.nodup_cons.mp nd
      by_cases e : a = j
      · subst a; simp [sumL, ih hl, ha]
      · simp [sumL,hf a e,ih hl,Ne.symm e]
  simpa [total] using aux (List.finRange n) (List.nodup_finRange n)

theorem units (v : Vec n) : total (fun i => mask (v i) (unit i)) = v := by
  funext j
  let f : Fin n → Space Unit := fun i _ => mask (v i) (unit i) j
  have hh := hom (fun x : Vec n => fun _ : Unit => x j) (by intro a b; rfl)
    (fun i => mask (v i) (unit i))
  have he := only f j (by intro i ne; funext; simp [f,mask,unit,Ne.symm ne,nilv])
  exact (congrFun hh ()).trans ((congrFun he ()).trans (by simp [f,unit,mask]))

def nx (i : Fin n) : Fin n := ⟨(i.val+1)%n,Nat.mod_lt _ (by have := i.isLt; omega)⟩
def upto (j : Fin n) : Vec n := fun i => decide (i.val ≤ j.val)
def interval (i j : Fin n) : Vec n :=
  fun k => decide ((nx i).val ≤ k.val ∧ k.val ≤ j.val)
def allows (i : Fin n) (v d : Vec n) (j : Fin n) : Prop :=
  (nx i).val ≤ j.val ∧ ∀ k : Fin n, (nx i).val ≤ k.val → k.val ≤ j.val → v k ≠ d k

abbrev Atom (n : Nat) (L : Type) := Fin n → Vec n → Space L
open Classical in
noncomputable def extra (B : Atom n L) (i : Fin n) (v d : Vec n) (j : Fin n) :=
  if allows i v d j then B j (add d (interval i j)) else nilv

structure Basis (M : Model n I L) (B : Atom n L) : Prop where
  columns : ∀ i, B i nilv = M.C (unit i)
  circulating : M.H = total (fun i => B i (upto i))
  independent : ∀ x y b c, M.band x b = M.band y c → x = y ∧ b = c
  spans : ∀ s : Space L, ∃ l : List (Fin n × Vec n), s = sumL (fun p => B p.1 p.2) l
  sweep : ∀ i v d, M.qstep d (B i v) = add (B i d) (total (extra B i v d))

variable {B : Atom n L}
theorem next_val (i : Fin n) :
    (nx i).val = if i.val+1 = n then 0 else i.val+1 := by
  unfold nx; dsimp
  split
  · rename_i h; simp [h]
  · rw [Nat.mod_eq_of_lt (by omega)]
theorem nx_ne (hn : 2 ≤ n) (i : Fin n) : nx i ≠ i := by
  intro e; have h := congrArg Fin.val e
  rw [next_val] at h; split at h <;> omega

theorem idle (h : Basis M B) (i : Fin n) (v d : Vec n) (eq : v (nx i) = d (nx i)) :
    M.qstep d (B i v) = B i d := by
  rw [h.sweep]
  have he (j : Fin n) : extra B i v d j = nilv := by
    have no : ¬allows i v d j := fun x => x.2 (nx i) (Nat.le_refl _) x.1 eq
    simp [extra,no]
  rw [only _ i (fun j _ => he j),he,add_nil]


theorem mapC (h : Basis M B) (f : Space L → Space L) (hf : Linear f)
    (acts : ∀ i, f (B i nilv) = B i nilv) (x : Vec n) : f (M.C x) = M.C x := by
  have eq : ∀ i, f (M.C (mask (x i) (unit i))) = M.C (mask (x i) (unit i)) := by
    intro i; rw [M.linC.scale, hf.scale, ← h.columns,acts]
  rw [← units x,hom M.C M.linC,hom f hf]
  exact congrArg total (funext eq)

theorem frame (h : Basis M B) : total (fun i => B i nilv) = M.C allv := by
  conv => rhs; rw [← units allv,hom M.C M.linC]
  apply congrArg total; funext i
  exact h.columns i

def inC (M : Model n I L) (x : Space L) := ∃ v, x = M.C v
theorem nullC : inC M nilv := ⟨nilv,M.linC.zero.symm⟩
theorem atomC (h : Basis M B) (i : Fin n) : inC M (B i nilv) := ⟨_,h.columns i⟩
theorem plusC {a b} (ha : inC M a) (hb : inC M b) : inC M (add a b) := by
  obtain ⟨x,rfl⟩ := ha; obtain ⟨y,rfl⟩ := hb
  exact ⟨_, (M.linC x y).symm⟩
theorem sumC {a : Fin n → Space L} (f : ∀ j, inC M (a j)) : inC M (total a) := by
  unfold total
  induction List.finRange n with
  | nil => exact nullC
  | cons j _ ih => exact plusC (f j) ih

def full (i : Fin n) (v : Vec n) : Prop := i.val+1 = n ∧ v = allv
theorem circ (h : Basis M B) (i : Fin n) (hi : i.val+1=n) :
    M.qstep nilv (B i allv) = add (B i nilv) M.H := by
  rw [h.sweep,h.circulating]
  have m : (nx i).val = 0 := by simp [next_val,hi]
  have eq : extra B i allv nilv = fun j => B j (upto j) := by
    funext j
    have a : allows i allv nilv j := ⟨by omega,by simp [allv,nilv]⟩
    have e : interval i j = upto j := by funext k; simp [interval,m,upto]
    simp [extra,a,e]
  rw [eq]

theorem reduce_atom (h : Basis M B) (i : Fin n) (v : Vec n) (ne : ¬full i v) :
    inC M (run M.qstep zeros (B i v)) := by
  change inC M (M.qstep nilv (M.qstep nilv (B i v)))
  rw [h.sweep i v, M.qLin _ _ _,idle h i nilv nilv rfl, hom _ (M.qLin nilv)]
  apply plusC (atomC h i)
  apply sumC
  intro j
  by_cases a : allows i v nilv j
  · have gap : ¬ ((nx i).val ≤ (nx j).val ∧ (nx j).val ≤ j.val) := by
      intro b
      rw [next_val,next_val] at b
      have l : i.val+1=n ∧ j.val+1=n := by split at b <;> split at b <;> omega
      apply ne
      refine ⟨l.1,?_⟩
      funext k
      have z := a.2 k (by simp [next_val,l.1]) (by omega)
      simp [nilv] at z
      exact z
    have g : interval i j (nx j) = nilv (nx j) := by simp [interval,gap,nilv]
    simp only [extra,ite_eq_left a,nil_add]
    rw [idle h _ _ _ g]; exact atomC h _
  · simp only [extra,ite_eq_right a,(M.qLin nilv).zero]; exact nullC

theorem zeroH (h : Basis M B) (hn : 2 ≤ n) :
    M.qstep nilv M.H = add M.H (M.C allv) := by
  let l : Fin n := ⟨n-1,by omega⟩
  let v := fun i => if i = l then M.H else nilv
  have eq (i : Fin n) : M.qstep nilv (B i (upto i)) = add (v i) (B i nilv) := by
    by_cases e : i = l
    · subst i
      have ml : l.val + 1 = n := by simp [l]; omega
      have al : upto l = allv := by
        funext k; simp [upto,allv]; omega
      rw [al,circ h _ ml]; simp [v]; funext k; exact Bool.xor_comm _ _
    · have ml : i.val + 1 ≠ n := by
        intro m; apply e; apply Fin.ext; simp [l]; omega
      have ne : upto i (nx i) = nilv (nx i) := by simp [upto,next_val,ml,nilv]
      rw [idle h _ _ _ ne]; simp [v,e]
  conv => lhs; rw [h.circulating,hom _ (M.qLin nilv)]
  rw [congrArg total (funext eq),sum_add,frame h,only v l (by intro i he; simp [v,he])]
  simp [v]


theorem full_reduce (h : Basis M B) (hn : 2 ≤ n) (i : Fin n) (hi : i.val+1=n) :
    ∃ x, run M.qstep zeros (B i allv) = M.band x true := by
  refine ⟨add (unit i) allv,?_⟩
  change M.qstep nilv (M.qstep nilv (B i allv)) = _
  rw [circ h i hi,M.qLin _ _ _,idle h i nilv nilv rfl,h.columns,zeroH h hn,
     Model.band,M.linC _ _,mask_yes]
  funext k; simp only [add,Bool.xor_assoc]
  rw [Bool.xor_comm (M.H k)]

theorem reduction (h : Basis M B) (hn : 2 ≤ n) (s : Space L) :
    ∃ x b, run M.qstep zeros s = M.band x b := by
  obtain ⟨l,rfl⟩ := h.spans s
  induction l with
  | nil => exact ⟨nilv,false,by simp [sumL,Model.band,(linRun M.qLin _).zero,M.linC.zero]⟩
  | cons p l ih =>
    obtain ⟨x,b,eq⟩ := ih
    have single : ∃ u c, run M.qstep zeros (B p.1 p.2) = M.band u c := by
      by_cases e : full p.1 p.2
      · rw [e.2]
        obtain ⟨v,hv⟩ := full_reduce h hn p.1 e.1
        exact ⟨v,true,hv⟩
      · obtain ⟨v,hv⟩ := reduce_atom h _ _ e
        exact ⟨v,false,by simp [Model.band,hv]⟩
    obtain ⟨u,c,hu⟩ := single
    exact ⟨add u x,c ^^ b,by rw [sumL,(linRun M.qLin _) _ _,hu,eq,M.bandAdd]⟩

theorem excite (h : Basis M B) (hn : 2 ≤ n) :
    ∃ x y, run M.qstep start (M.C x) = M.band y true := by
  let i : Fin n := ⟨n-1,by omega⟩
  have hi : i.val+1 = n := by simp [i]; omega
  have hl : (nx i).val = 0 := by simp [next_val,hi]
  have he (j : Fin n) : inC M (run M.qstep zeros (extra B i nilv allv j)) := by
    unfold extra
    split
    · apply reduce_atom h
      intro bad
      have e := congrFun bad.2 j
      simp [add,allv,interval,hl] at e
    · rw [(linRun M.qLin _).zero]; exact nullC
  obtain ⟨y,hy⟩ := sumC he
  obtain ⟨x,hx⟩ := full_reduce h hn i hi
  refine ⟨unit i, add x y,?_⟩
  change run M.qstep zeros (M.qstep allv (M.C (unit i))) = _
  rw [← h.columns, h.sweep, (linRun M.qLin _) _ _,hom _ (linRun M.qLin _),hy,hx,
      Model.band,Model.band, M.linC _ _]
  funext k; simp only [add,Bool.xor_assoc]
  rw [Bool.xor_comm (mask true M.H k)]


/-- When only the first available digit differs, exactly one advance is possible. -/
theorem single (h : Basis M B) (i : Fin n) (v d : Vec n) (r : Fin n)
    (e : nx i = r) (a : v r ≠ d r) (rest : ∀ k : Fin n, r.val < k.val → v k = d k) :
    M.qstep d (B i v) = add (B i d) (B r (add d (unit r))) := by
  have ok : allows i v d r := by
    rw [allows,e]
    exact ⟨Nat.le_refl _,fun k h₁ h₂ => by rw [show k = r from Fin.ext (by omega)];exact a⟩
  have no (j : Fin n) (ne : j ≠ r) : extra B i v d j = nilv := by
    have bad : ¬allows i v d j := by
      intro f
      have le := f.1
      rw [e] at le
      exact f.2 j f.1 (Nat.le_refl _) (rest j (by omega))
    simp [extra,bad]
  have cut : interval i r = unit r := by
    funext k
    by_cases same : k = r
    · simp [interval,e,unit,same]
    · have bad : ¬(r.val ≤ k.val ∧ k.val ≤ r.val) := by omega
      simp [interval,e,unit,same,bad]
  rw [h.sweep,only _ r no]
  simp [extra,ok,cut]

def beforeNext (i : Fin n) (v : Vec n) :=
  ∀ k : Fin n, (nx i).val ≤ k.val → v k = false

theorem strip (h : Basis M B) (hn : 2 ≤ n) (i r : Fin n) (v : Vec n) (p : beforeNext i v) :
    run M.qstep zeros (B i (add (unit r) v)) =
      add (B i nilv) (if nx i = r then B r nilv else nilv) := by
  change M.qstep nilv (M.qstep nilv _) = _
  by_cases e : nx i = r
  · have a : add (unit r) v r ≠ nilv r := by
      simp [add,unit,nilv,p r (by rw [e]; exact Nat.le_refl _)]
    have f (k : Fin n) (hk : r.val < k.val) : add (unit r) v k = nilv k := by
      have ne : k ≠ r := by omega
      simp [add,unit,ne,p k (by rw [e];omega),nilv]
    rw [single h i _ _ r e a f, nil_add,M.qLin _ _ _,idle h i nilv nilv rfl,
      idle h r (unit r) nilv (by simp [unit,nx_ne hn,nilv]),ite_eq_left e]
  · have q : add (unit r) v (nx i) = nilv (nx i) := by
      simp [add,unit,e,p _ (Nat.le_refl _),nilv]
    rw [idle h _ _ _ q,idle h i nilv nilv rfl,ite_eq_right e,add_nil]

theorem stripUnit (h : Basis M B) (hn : 2 ≤ n) (i r : Fin n) :
    run M.qstep zeros (B i (unit r)) = add (B i nilv) (if nx i = r then B r nilv else nilv) := by
  simpa using strip h hn i r nilv (fun _ _ => rfl)

theorem erase (h : Basis M B) (hn : 2 ≤ n) (r i : Fin n) (v : Vec n) (p : beforeNext i v) :
    run M.qstep [unit r,nilv,nilv] (B i v) = B i nilv := by
  change run M.qstep zeros (M.qstep (unit r) (B i v)) = _
  by_cases e : nx i = r
  · have a : v r ≠ unit r r := by simp [unit,p r (by rw [e]; exact Nat.le_refl _)]
    have f (k : Fin n) (hk : r.val < k.val) : v k = unit r k := by
      have ne : k ≠ r := by omega
      simp [unit,ne,p k (by rw [e];omega)]
    have z : run M.qstep zeros (B r nilv) = B r nilv := by
      change M.qstep nilv (M.qstep nilv _) = _
      rw [idle h r nilv nilv rfl,idle h r nilv nilv rfl]
    rw [single h _ _ _ r e a f,self_add,(linRun M.qLin _) _ _,stripUnit h hn,z,ite_eq_left e]
    funext k; simp [add]
  · rw [idle h i v (unit r) (by simp [p _ (Nat.le_refl _),unit,e]),stripUnit h hn,
      ite_eq_right e,add_nil]


theorem pulseEnd (h : Basis M B) (hn : 2 ≤ n) (r i : Fin n) (hi : i.val+1=n) :
    run M.qstep [unit r,nilv,nilv] (B i allv) = add (B i nilv) (M.C (upto r)) := by
  have ni : (nx i).val = 0 := by simp [next_val,hi]
  let u : Vec n := fun j => decide (j.val < r.val)
  let v := fun j : Fin n => if j.val+1 = r.val then B r nilv else nilv
  have e (j : Fin n) :
      run M.qstep zeros (extra B i allv (unit r) j) =
      add (M.C (mask (u j) (unit j))) (v j) := by
    by_cases lt : j.val < r.val
    · have a : allows i allv (unit r) j := by
        refine ⟨by omega,?_⟩
        intro k _ le
        simp [allv,unit,show k ≠ r by omega]
      have g : (nx j).val = j.val+1 := by simp [next_val,show j.val+1 ≠ n by omega]
      have b : beforeNext j (interval i j) := by
        intro k hk
        simp [interval,ni,show ¬k.val ≤ j.val by omega]
      have ne : nx j = r ↔ j.val+1 = r.val := by rw [Fin.ext_iff,g]
      rw [extra,ite_eq_left a,strip h hn _ _ _ b,h.columns j]
      simp [u,lt,v,ne]
    · have no : ¬allows i allv (unit r) j := fun a =>
        a.2 r (by omega) (by omega) (by simp [unit,allv])
      simp [extra,no,(linRun M.qLin zeros).zero,v,show j.val+1 ≠ r.val by omega,u,lt,M.linC.zero]
  have correction :
      add (if nx i = r then B r nilv else nilv) (total v) = M.C (unit r) := by
    rw [← h.columns]
    by_cases z : r.val = 0
    · have q : nx i = r := Fin.ext (by omega)
      rw [ite_eq_left q,only v i (by intro j _; simp [v,z])]
      simp [v,z]
    · let k : Fin n := ⟨r.val-1,by omega⟩
      have hk : k.val + 1 = r.val := by simp [k]; omega
      have q : nx i ≠ r := by omega
      have small (j : Fin n) (ne : j ≠ k) : v j = nilv := by
        simp [v,show j.val+1 ≠ r.val by omega]
      rw [ite_eq_right q,only v k small]; simp [v,hk]
  have up : add u (unit r) = upto r := by
    funext j
    by_cases z : j = r
    · simp [z,add,u,unit,upto]
    · have iff : j.val ≤ r.val ↔ j.val < r.val := by omega
      simp [upto,unit,z,add,u,iff]
  change run M.qstep zeros (M.qstep (unit r) (B i allv)) = _
  rw [h.sweep, (linRun M.qLin _) _ _,stripUnit h hn,hom _ (linRun M.qLin _),
     congrArg total (funext e),sum_add,← hom _ M.linC,units,← up,M.linC _ _]
  rw [← correction]
  funext k; simp only [add,Bool.xor_assoc,Bool.xor_left_comm]


theorem pulseH (h : Basis M B) (hn : 2 ≤ n) (r : Fin n) :
    run M.qstep [unit r,nilv,nilv] M.H = M.C (after r) := by
  let l : Fin n := ⟨n-1,by omega⟩
  let tail := fun j => if j = l then M.C (upto r) else nilv
  have ml : l.val+1=n := by simp [l]; omega
  have eq (i : Fin n) : run M.qstep [unit r,nilv,nilv] (B i (upto i)) =
      add (B i nilv) (tail i) := by
    by_cases a : i = l
    · subst i
      have al : upto l = allv := by funext k; simp [upto,allv]; omega
      rw [al,pulseEnd h hn _ _ ml]
      simp [tail]
    · have m : i.val+1 ≠ n := by omega
      have q : beforeNext i (upto i) := by
        intro k hk
        rw [next_val,ite_eq_right m] at hk
        simp [upto,show ¬k.val ≤ i.val by omega]
      rw [erase h hn r i _ q]; simp [tail,a]
  have a : add allv (upto r) = after r := by
    funext i; by_cases e : i.val ≤ r.val <;> simp [add,upto,allv,after,e,show (r.val < i.val) ↔ ¬(i.val ≤ r.val) by omega]
  rw [h.circulating,hom _ (linRun M.qLin _),congrArg total (funext eq),sum_add,
      frame h,only tail l (by intro i hi; simp [tail,hi]),← a,M.linC _ _]
  simp [tail]

/-- Derive every low identity from the binary-interval rule, arbitrary n ≥ 2. -/
theorem laws (hn : 2 ≤ n) (h : Basis M B) : LowLaws M where
  unique := h.independent
  reduce := reduction h hn
  excites := excite h hn
  zeroC := mapC h _ (M.qLin nilv) (fun i => idle h i nilv nilv rfl)
  zeroH := zeroH h hn
  pickC := fun r => mapC h _ (linRun M.qLin _) (fun i => erase h hn r i nilv (fun _ _ => rfl))
  pickH := pulseH h hn

end Gasket.Bands
