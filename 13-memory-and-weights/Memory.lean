import Threshold
namespace Gasket.Predict
open Settlement SeedProof Machine
variable {n : Nat}

def Fate (x : State n) (b : Prop) := ∀ u, bubble (n+1) (play u x) ↔ b

theorem separate (hn : 3 ≤ n) (x y : State n) (a b : Vec n)
    (hx : read x = Raw.constants a) (hy : read y = Raw.constants b) (ne : a ≠ b) :
    ∃ w : Word n, ∀ u v : Word n,
      bubble (n+1) (play (w ++ u) x) ↔ ¬ bubble (n+1) (play (w ++ v) y) := by
  have nz : add a b ≠ nilv := by
    intro h
    apply ne
    funext i
    have e := congrFun h i
    simp [add,nilv] at e
    exact e
  obtain ⟨c,hc,_⟩ := Cyclic.reachConstants hn _ allv nz (all_ne hn)
  obtain ⟨w,lim,_,q,hq⟩ := Cyclic.settlingReachability (n:=n) (by omega)
  obtain ⟨r,hr⟩ := even_force (n:=n) (by omega)
  let t := c ++ (q ++ w)
  have odd : add (read (play t x)) (read (play t y)) = Raw.corner n := by
    rw [read_play,read_play,hx,hy,← linRun Raw.sweep_lin t _ _,← Raw.kLin n _ _]
    unfold t
    rw [Settlement.cat,hc,hq]
  have endp (s : State n) : read (play t s) = nilv ∨ read (play t s) = Raw.corner n := by
    unfold t
    rw [read_play,Settlement.cat,Settlement.cat]
    exact lim _
  have yes (s : State n) (h : read s = nilv) (u : Word n) :
      bubble (n+1) (play u (play r s)) := hereditary (silent (hr s h)) u
  have no (s : State n) (h : read s = Raw.corner n) (u : Word n) :
      ¬bubble (n+1) (play u (play r s)) :=
    excludes (by omega) _ (corner_keep _ (corner_keep _ h _) _)
  refine ⟨t ++ r,fun u v => ?_⟩
  simp only [Machine.cat]
  rcases endp x with ex|ex <;> rcases endp y with ey|ey
  · rw [ex,ey,self_add] at odd
    exact False.elim (Raw.corner_ne n (by omega) odd.symm)
  · exact iff_of_true (yes _ ex u) (no _ ey v)
  · exact iff_of_false (no _ ex u) (not_not_intro (yes _ ey v))
  · rw [ex,ey,self_add] at odd
    exact False.elim (Raw.corner_ne n (by omega) odd.symm)

theorem accessible (hn : 3 ≤ n) (a : Vec n) :
    ∃ w : Word n, read (play w (frame n)) = Raw.constants a := by
  by_cases h : a = nilv
  · obtain ⟨w,_,⟨p,hp⟩,_⟩ := Cyclic.settlingReachability (n:=n) (by omega)
    exact ⟨p ++ w,by rw [read_play,initial,h,(Raw.kLin n).zero,hp]⟩
  obtain ⟨p,hp,_⟩ := Cyclic.reachConstants hn _ _ (all_ne hn) h
  exact ⟨p,by rw [read_play,initial,hp]⟩

theorem memory (hn : 3 ≤ n) {S : Type} (encode : Word n → S)
    (predict : S → Word n → Prop)
    (ok : ∀ a u, predict (encode a) u ↔ bubble (n+1) (play (a ++ u) (frame n))) :
    ∃ f : Vec n → S, ∀ a b, f a = f b → a = b := by
  let p (a : Vec n) := Classical.choose (accessible hn a)
  refine ⟨fun a => encode (p a),fun a b eq => ?_⟩
  change encode (p a) = encode (p b) at eq
  apply Classical.byContradiction
  intro ne
  obtain ⟨w,hw⟩ := separate hn _ _ a b (Classical.choose_spec (accessible hn a))
    (Classical.choose_spec (accessible hn b)) ne
  have h := hw [] []
  rw [← Machine.cat,← Machine.cat,← ok,← ok,eq] at h
  exact (fun z => (h.mp z) z) (h.mpr (fun z => (h.mp z) z))
end Gasket.Predict
