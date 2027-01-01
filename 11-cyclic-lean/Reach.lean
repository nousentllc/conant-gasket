import Settlement
import High

/-! From contraction of the quotient to two outcomes from the same frame.
The zero witness is obtained by a three-vector argument. The other witness
uses the protected high term only if every constant goes to zero. -/
namespace Gasket.Settlement
open Gasket
variable {n : Nat} {I L : Type} {M : Model n I L}

def Settled (M : Model n I L) (w : Word n) :=
  run M.step w M.z = M.z ∧ ∀ x, run M.step w x = nilv ∨ run M.step w x = M.z

def FromFrame (M : Model n I L) (w : Word n) (y : Space I) :=
  ∃ p, run M.step (p ++ w) (M.K allv) = y

def Cleanup (M : Model n I L) :=
  ∀ s, M.project s = nilv → run M.step finish s = nilv ∨ run M.step finish s = M.z

theorem settling (hn : 3 ≤ n) (h : LowLaws M) (g : Gates M) (c : Cleanup M) :
    ∃ w, Settled M (w ++ finish) := by
  obtain ⟨w,hw⟩ := quotientWord hn h g
  refine ⟨w,M.keeps _,?_⟩
  intro s
  rw [cat]
  apply c
  rw [M.factors,hw]

theorem all_ne (hn : 3 ≤ n) : (allv : Vec n) ≠ nilv := by
  intro e
  have := congrFun e ⟨0,by omega⟩
  contradiction

theorem viaConstant (hn : 3 ≤ n) (g : Gates M) (w : Word n) {x : Vec n}
    (hx : x ≠ nilv) : FromFrame M w (run M.step w (M.K x)) := by
  obtain ⟨p,hit,_⟩ := route hn g allv x (all_ne hn) hx
  exact ⟨p,by rw [cat,hit]⟩

theorem evenFrame (hn : 3 ≤ n) (g : Gates M) (w : Word n) (s : Settled M w) :
    FromFrame M w nilv := by
  let i : Fin n := ⟨0,by omega⟩
  let j : Fin n := ⟨1,by omega⟩
  have h₁ : unit i ≠ nilv := fun h => by
    have := congrFun h i
    simp [nilv,unit] at this
  have h₂ : unit j ≠ nilv := fun h => by
    have := congrFun h j
    simp [nilv,unit] at this
  have h₃ : add (unit i) (unit j) ≠ nilv := by
    intro h
    have ne : i ≠ j := by intro a; have := congrArg Fin.val a; simp [i,j] at this
    have := congrFun h i
    simp [nilv,add,unit,ne] at this
  rcases s.2 (M.K (unit i)) with a|a
  · exact a ▸ viaConstant hn g w h₁
  rcases s.2 (M.K (unit j)) with b|b
  · exact b ▸ viaConstant hn g w h₂
  have k := viaConstant hn g w h₃
  rw [M.kLin _ _,(linRun M.stepLin w) _ _,a,b,self_add] at k
  exact k

/-- A local test. The input is one nonzero pure constant. After ones
and padding by zeros its residual can include tails whose next step
is zero for every digit, as well as a single ready term. -/
def Seed (M : Model n I L) (enc : High.State → Space I) :=
  ∃ (x y : Vec n) (k : Nat) (s : High.State) (u : Space I),
    x ≠ nilv ∧ s.axes.length = n ∧ High.Ready s ∧
    (∀ e, M.step e u = nilv) ∧
    run M.step (allv :: List.replicate k nilv) (M.K x) = add (M.K y) (add (enc s) u)

theorem dies {u : Space I} (h : ∀ e, M.step e u = nilv) (w : Word n) :
    run M.step (w ++ finish) u = nilv := by
  have aux (d : Vec n) (ds : Word n) : run M.step (d :: ds) u = nilv := by
    change run M.step ds (M.step d u) = nilv
    rw [h,(linRun M.stepLin ds).zero]
  cases w with
  | nil => exact aux nilv [nilv,allv,allv]
  | cons d ds => exact aux d (ds ++ finish)

def Protected (M : Model n I L) (enc : High.State → Space I) :=
  ∀ s, s.axes.length = n → High.Ready s → ∀ w : Word n,
      run M.step (w ++ finish) (enc s) = M.z

theorem oddFrame (hn : 3 ≤ n) (g : Gates M) (w : Word n)
    (s : Settled M (w ++ finish)) {enc : High.State → Space I}
    (seed : Seed M enc) (live : Protected M enc) :
    FromFrame M (w ++ finish) M.z := by
  classical
  by_cases some : ∃ x : Vec n, run M.step (w ++ finish) (M.K x) = M.z
  · obtain ⟨x,hx⟩ := some
    have nz : x ≠ nilv := by
      intro e
      rw [e,M.kLin.zero,(linRun M.stepLin _).zero] at hx
      exact M.nz hx.symm
    exact hx ▸ viaConstant hn g (w ++ finish) nz
  have van (x : Vec n) : run M.step (w ++ finish) (M.K x) = nilv :=
    (s.2 _).resolve_right (fun h => some ⟨x,h⟩)
  obtain ⟨x,y,k,a,u,nx,dim,ha,hu,eq⟩ := seed
  obtain ⟨p,hp,_⟩ := route hn g allv x (all_ne hn) nx
  refine ⟨p ++ (allv :: List.replicate k nilv),?_⟩
  rw [cat,cat _ p,hp,eq,(linRun M.stepLin _) _ _,van,
      (linRun M.stepLin _) _ _,live a dim ha,dies hu w,nil_add,add_nil]

/-- One common suffix works on *every* state. Two prefixes start at
the same frame. The two outputs differ by the model's nz field. -/
theorem twoOutcomes (hn : 3 ≤ n) (h : LowLaws M) (g : Gates M)
    (c : Cleanup M) {enc : High.State → Space I}
    (seed : Seed M enc) (live : Protected M enc) :
    ∃ w : Word n, Settled M w ∧ FromFrame M w nilv ∧ FromFrame M w M.z ∧ M.z ≠ nilv := by
  obtain ⟨w,hw⟩ := settling hn h g c
  exact ⟨_,hw,evenFrame hn g _ hw,oddFrame hn g w hw seed live,M.nz⟩

end Gasket.Settlement
