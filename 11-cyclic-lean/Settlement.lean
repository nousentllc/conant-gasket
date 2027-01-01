import Control
import Drop

/-! Every digit here is a whole sweep. The local sweep identities are
explicit hypotheses. Neither a settling word nor accessibility is assumed. -/
namespace Gasket.Settlement
open Gasket
abbrev Space (ι : Type) := ι → Bool
abbrev Word (n : Nat) := List (Vec n)
variable {n : Nat} {I L : Type}

def nilv {ι : Type} : Space ι := fun _ => false
def allv : Vec n := fun _ => true
def unit (i : Fin n) : Vec n := fun j => decide (j = i)
def add {ι : Type} (u v : Space ι) : Space ι := fun k => u k ^^ v k
def mask {ι : Type} (b : Bool) (x : Space ι) : Space ι := fun i => b && x i
def after (r : Fin n) : Vec n := fun i => decide (r.val < i.val)

@[simp] theorem self_add (x : Space I) : add x x = nilv := by
  funext j; simp [add, nilv]
@[simp] theorem add_nil (x : Space I) : add x nilv = x := by
  funext j; simp [add, nilv]
@[simp] theorem nil_add (x : Space I) : add nilv x = x := by
  funext j; simp [add, nilv]
@[simp] theorem mask_no (x : Space I) : mask false x = nilv := rfl
@[simp] theorem mask_yes (x : Space I) : mask true x = x := rfl

def Linear {α β : Type} (f : Space α → Space β) : Prop :=
  ∀ x y, f (add x y) = add (f x) (f y)
theorem Linear.zero {f : Space I → Space L} (h : Linear f) : f nilv = nilv := by
  simpa using h nilv nilv
theorem Linear.scale {f : Space I → Space L} (h : Linear f) (b : Bool) (s : Space I) :
    f (mask b s) = mask b (f s) := by cases b <;> simp [h.zero]

def run (step : Vec n → Space I → Space I) (w : Word n) (s : Space I) : Space I :=
  w.foldl (fun a e => step e a) s
theorem cat (f : Vec n → Space I → Space I) (u v : Word n) (s : Space I) :
    run f (u ++ v) s = run f v (run f u s) := List.foldl_append
theorem linRun {f : Vec n → Space I → Space I} (lin : ∀ d, Linear (f d)) (w : Word n) :
    Linear (run f w) := by
  induction w with
  | nil => intro a b; rfl
  | cons d w ih =>
    intro a b
    change run f w (f d (add a b)) = add (run f w (f d a)) (run f w (f d b))
    rw [lin d a b, ih _ _]

/-- Project forgets tensors with a second-order factor, K represents
pure constants, H the circulating quotient vector and z the corner. -/
structure Model (n : Nat) (I L : Type) where
  step : Vec n → Space I → Space I
  qstep : Vec n → Space L → Space L
  project : Space I → Space L
  K : Vec n → Space I
  H : Space L
  z : Space I
  stepLin : ∀ d, Linear (step d)
  qLin : ∀ d, Linear (qstep d)
  pLin : Linear project
  kLin : Linear K
  factor : ∀ d x, project (step d x) = qstep d (project x)
  nz : z ≠ nilv
  fixes : ∀ d, step d z = z

namespace Model
variable (M : Model n I L)
def C (x : Vec n) := M.project (M.K x)
def band (x : Vec n) (b : Bool) := add (M.C x) (mask b M.H)
theorem linC : Linear M.C := by
  intro x y; unfold C; rw [M.kLin x y, M.pLin _ _]
theorem factors (w : Word n) (s : Space I) :
    M.project (run M.step w s) = run M.qstep w (M.project s) := by
  induction w generalizing s with
  | nil => rfl
  | cons d w ih =>
    change M.project (run M.step w (M.step d s)) = run M.qstep w (M.qstep d (M.project s))
    rw [ih, M.factor]
theorem keeps (w : Word n) : run M.step w M.z = M.z := by
  induction w with
  | nil => rfl
  | cons e w ih => change run M.step w (M.step e M.z) = M.z; rw [M.fixes, ih]
theorem bandAdd (x y : Vec n) (b c : Bool) :
    M.band (add x y) (b ^^ c) = add (M.band x b) (M.band y c) := by
  unfold band
  rw [M.linC x y]
  funext i
  simp only [add, mask]
  cases b <;> cases c <;> cases M.C x i <;> cases M.C y i <;> cases M.H i <;> rfl
end Model

def zeros : Word n := [nilv, nilv]
def pick (r : Fin n) (b : Bool) : Word n :=
  (if b then [nilv] else []) ++ [unit r, nilv, nilv]
def start : Word n := [allv,nilv,nilv]
def finish : Word n := [nilv,nilv,allv,allv]

structure LowLaws (M : Model n I L) : Prop where
  unique : ∀ x y b c, M.band x b = M.band y c → x = y ∧ b = c
  reduce : ∀ s, ∃ x b, run M.qstep zeros s = M.band x b
  excites : ∃ x y, run M.qstep start (M.C x) = M.band y true
  zeroC : ∀ x, M.qstep nilv (M.C x) = M.C x
  zeroH : M.qstep nilv M.H = add M.H (M.C allv)
  pickC : ∀ r x, run M.qstep [unit r,nilv,nilv] (M.C x) = M.C x
  pickH : ∀ r, run M.qstep [unit r,nilv,nilv] M.H = M.C (after r)

structure Gates (M : Model n I L) : Prop where
  two : ∀ (i j : Fin n), j.val = (i.val+2)%n →
    ∃ w, ∀ x, run M.step w (M.K x) = M.K (gate i j x)
  three : 4 ≤ n → n % 2 = 0 → ∀ (i j : Fin n), j.val = (i.val+3)%n →
    ∃ w, ∀ x, run M.step w (M.K x) = M.K (gate i j x)

variable {M : Model n I L}

theorem selector (h : LowLaws M) (r : Fin n) (b : Bool) (x : Vec n) (t : Bool) :
    run M.qstep (pick r b) (M.band x t) =
    M.C (add x (mask t (add (after r) (mask b allv)))) := by
  have a : run M.qstep (pick r b) (M.C x) = M.C x := by
    cases b
    · exact h.pickC r x
    · change run M.qstep [unit r,nilv,nilv] (M.qstep nilv (M.C x)) = M.C x
      rw [h.zeroC,h.pickC]
  have c : run M.qstep (pick r b) M.H = M.C (add (after r) (mask b allv)) := by
    cases b
    · simp only [mask_no,add_nil]; exact h.pickH r
    · change run M.qstep [unit r,nilv,nilv] (M.qstep nilv M.H) = _
      rw [h.zeroH, (linRun M.qLin _) _ _, h.pickH,h.pickC,mask_yes,M.linC _ _]
  unfold Model.band
  rw [(linRun M.qLin _) _ _,a,(linRun M.qLin _).scale,c,M.linC x _,M.linC.scale]

theorem launch (h : LowLaws M) :
    ∃ (F : Vec n → Vec n) (t : Vec n → Bool), Linear F ∧
      (∀ x y, t (add x y) = (t x ^^ t y)) ∧ (∃ x, t x = true) ∧
      ∀ x, run M.qstep start (M.C x) = M.band (F x) (t x) := by
  have hv (x : Vec n) : ∃ p : Vec n × Bool, run M.qstep start (M.C x) = M.band p.1 p.2 := by
    obtain ⟨u,b,e⟩ := h.reduce (M.qstep allv (M.C x))
    exact ⟨(u,b),e⟩
  let f := fun x => Classical.choose (hv x)
  have hf (x) : run M.qstep start (M.C x) = M.band (f x).1 (f x).2 :=
    Classical.choose_spec (hv x)
  have ha (x y : Vec n) : (f (add x y)).1 = add (f x).1 (f y).1 ∧
        (f (add x y)).2 = ((f x).2 ^^ (f y).2) := by
    apply h.unique
    rw [← hf, M.linC _ _,(linRun M.qLin _) _ _,hf x,hf y,M.bandAdd]
  obtain ⟨x,y,hy⟩ := h.excites
  exact ⟨fun v => (f v).1, fun v => (f v).2, fun x y => (ha x y).1,
    fun x y => (ha x y).2, ⟨x,(h.unique _ _ _ _ ((hf x).symm.trans hy)).2⟩,hf⟩

theorem dropWord (hn : 2 ≤ n) (h : LowLaws M) :
    ∃ (w : Word n) (x : Vec n), x ≠ nilv ∧ run M.qstep w (M.C x) = nilv ∧
      ∀ y, ∃ z, run M.qstep w (M.C y) = M.C z := by
  obtain ⟨F,t,lin,ht,ne,s⟩ := launch h
  obtain ⟨x,hx,r,b,eh⟩ := rankDrop hn F t (fun x y => congrFun (lin x y)) ht ne
  have eq : F x = mask (t x) (add (after r) (mask b allv)) := by
    funext i
    simpa [mask,add,after,allv] using eh i
  refine ⟨start ++ pick r b,x,hx,?_,?_⟩
  · rw [cat,s,selector h,eq,self_add,M.linC.zero]
  · intro y
    rw [cat,s,selector h]
    exact ⟨_,rfl⟩

def Move (M : Model n I L) (x y : Vec n) :=
  ∃ w, run M.step w (M.K x) = M.K y ∧ ∀ u, ∃ v, run M.step w (M.K u) = M.K v

theorem route (hn : 3 ≤ n) (g : Gates M) (x y : Vec n) (hx : x ≠ nilv) (hy : y ≠ nilv) :
    Move M x y := by
  have hr : ∀ z, Move M z z := fun _ => ⟨[],rfl,fun _ => ⟨_,rfl⟩⟩
  have ht : ∀ a b c, Move M a b → Move M b c → Move M a c := by
    rintro a b c ⟨v,f,fv⟩ ⟨w,k,kw⟩
    refine ⟨v ++ w,by rw [cat,f,k],?_⟩
    intro z
    obtain ⟨v',e⟩ := fv z
    rw [cat,e]; exact kw v'
  have h₂ : ∀ (z : Vec n) (i j : Fin n), j.val = (i.val+2)%n → Move M z (gate i j z) := by
    intro z i j e
    obtain ⟨w,a⟩ := g.two i j e
    exact ⟨w,a z,fun u => ⟨_, a u⟩⟩
  by_cases odd : n % 2 = 1
  · exact control_odd hn _ hr ht h₂ odd x y hx hy
  apply control hn _ hr ht h₂ _ x y hx hy
  intro hn' z i j e
  obtain ⟨w,a⟩ := g.three hn' (by omega) i j e
  exact ⟨w,a z,fun u => ⟨_, a u⟩⟩

theorem Move.low {x y : Vec n} (m : Move M x y) :
    ∃ w, run M.qstep w (M.C x) = M.C y ∧ ∀ u, ∃ v, run M.qstep w (M.C u) = M.C v := by
  obtain ⟨w,e,all⟩ := m
  refine ⟨w,?_,?_⟩
  · unfold Model.C; rw [← M.factors,e]
  · intro u
    obtain ⟨v,f⟩ := all u
    exact ⟨v, (M.factors w (M.K u)).symm.trans (congrArg M.project f)⟩

/-- Eliminate the current image of one vector. Previously cleared vectors
cannot reappear, as every sweep preserves zero. -/
theorem annihilate (hn : 3 ≤ n) (h : LowLaws M) (g : Gates M) (targets : List (Vec n)) :
    ∃ w, (∀ x ∈ targets, run M.qstep w (M.C x) = nilv) ∧
      ∀ y, ∃ z, run M.qstep w (M.C y) = M.C z := by
  classical
  induction targets with
  | nil => exact ⟨[], by simp, fun y => ⟨y,rfl⟩⟩
  | cons x xs ih =>
    obtain ⟨w,kill,into⟩ := ih
    obtain ⟨y,q⟩ := into x
    by_cases e : y = nilv
    · refine ⟨w,?_,into⟩
      intro s hs
      rcases List.mem_cons.mp hs with rfl | h'
      · rw [q,e,M.linC.zero]
      · exact kill _ h'
    obtain ⟨v,a,ha,dead,within⟩ := dropWord (by omega) h
    obtain ⟨u,p,acts⟩ := (route hn g y a e ha).low
    refine ⟨w ++ u ++ v,?_,?_⟩
    · intro s hs
      rw [cat,cat]
      rcases List.mem_cons.mp hs with rfl | h'
      · rw [q,p,dead]
      · rw [kill _ h',(linRun M.qLin u).zero,(linRun M.qLin v).zero]
    · intro z
      obtain ⟨l,el⟩ := into z
      obtain ⟨m,em⟩ := acts l
      rw [cat,cat,el,em]
      exact within m

theorem quotientWord (hn : 3 ≤ n) (h : LowLaws M) (g : Gates M) :
    ∃ w, ∀ s, run M.qstep w s = nilv := by
  obtain ⟨w,k,_⟩ := annihilate hn h g (bitTable n)
  let r : Fin n := ⟨0,by omega⟩
  refine ⟨zeros ++ pick r false ++ w,?_⟩
  intro s
  obtain ⟨x,t,eq⟩ := h.reduce s
  rw [cat,cat,eq,selector h]
  exact k _ (in_bitTable _)


end Gasket.Settlement
