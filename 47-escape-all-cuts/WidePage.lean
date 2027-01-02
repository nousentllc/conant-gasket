import WideGrowth

/-!
# Theorem 8.23 for the blank page

`b = 4q+2` with `q ≥ 1`, that is `b = 6, 10, 14, ...`.  The statements count bubbles among the cells of
each level.
-/

open Reach CutNorm Conant
open Six hiding pair digit
namespace Wide
noncomputable section

/-! ### The size as a whole number -/
theorem tighten (a : K) (n : ℕ) (h : ‖a‖ < dy n) : ‖a‖ ≤ dy (n+1) := by
  have e (i : ℕ) : dy i = (↑(2:ℕ):ℝ)^(-(i:ℤ)) := by simp [dy,zpow_neg,inv_pow]
  rw [e] at h ⊢
  rw [show -((↑(n+1:ℕ)):ℤ) = -(n:ℤ)-1 by omega]
  exact (Padic.norm_lt_pow_iff_norm_le_pow_sub_one _ _).mp h
theorem strict {n m : ℕ} (h : dy m < dy n) : n < m := by
  by_contra! g; exact absurd (down g) (not_le.mpr h)
theorem normEq (x : F) (n : ℕ) (h1 : dy (n+1) < ‖x‖) (h2 : ‖x‖ ≤ dy n) : ‖x‖ = dy n := by
  have ne : x ≠ 0 := by rintro rfl; rw [norm_zero] at h1; exact absurd h1 (not_lt.mpr (dypos _).le)
  obtain ⟨p,_,hp⟩ := attained x ne
  refine le_antisymm h2 ?_
  by_contra! lt
  rw [← hp] at lt h1
  exact absurd (tighten _ n lt) (not_le.mpr h1)

open Classical in
def val (q : ℕ) (u : Word) : ℕ := if h : ∃ v, dy (v+1) < ‖X q u‖ then Nat.find h else 0
variable {q : ℕ}
theorem valLe (u : Word) (v : ℕ) (h : dy (v+1) < ‖X q u‖) : val q u ≤ v := by
  classical
  rw [val,dite_eq_left ⟨v,h⟩]; exact Nat.find_min' _ h
theorem valUp (u : Word) (hu : Below (4*q+2) u) : val q u ≤ (4*q+2)*(u.length*u.length+u.length) := valLe u _ (xBig q u hu)
theorem value (u : Word) (hu : Below (4*q+2) u) : ‖X q u‖ = dy (val q u) := by
  classical
  have ex : ∃ v, dy (v+1) < ‖X q u‖ := ⟨_,xBig q u hu⟩
  have e : val q u = Nat.find ex := by rw [val,dite_eq_left ex]
  rw [e]
  refine normEq _ _ (Nat.find_spec ex) ?_
  rcases Nat.eq_zero_or_pos (Nat.find ex) with z|z
  · rw [z]; exact xOne q u
  · have := Nat.find_min ex (Nat.sub_lt z one_pos)
    rw [show Nat.find ex - 1 + 1 = Nat.find ex by omega] at this
    exact not_lt.mp this
theorem xAppend (u w : Word) : X q (u++w) = walk q (X q u) w := join q u w _
theorem valMono (u w : Word) (hu : Below (4*q+2) u) (hw : Below (4*q+2) w) : val q u ≤ val q (u++w) := by
  by_contra! g
  have := walkNorm q w (X q u)
  rw [← xAppend,value _ hu,value _ (below_append hu hw)] at this
  exact absurd (strict (lt_of_le_of_ne this fun e => by
    have h1 := down (show val q (u++w) + 1 ≤ val q u from g)
    have h2 : dy (val q (u++w)+1) < dy (val q (u++w)) := by
      have p := dypos (val q (u++w)); unfold dy at *; rw [pow_succ]; linarith
    linarith)) (by omega)

/-! ### The floor -/
theorem motion (hq : 1 ≤ q) : Motion (4*q+2) (val q) (share q) where
  big := by omega
  cpos := sharePos q
  mono := valMono
  floor := by
    intro u n hu
    have b0 : 0 < 4*q+2 := by omega
    have ne : X q u ≠ 0 := by
      intro z; have := xBig q u hu; rw [z,norm_zero] at this; exact absurd this (not_lt.mpr (dypos _).le)
    have h := escape hq (X q u) ne n
    have g : share q ≤ Fr (4*q+2) n (fun w => live q (‖X q u‖/16) (X q u) (w.drop u.length)) u := by
      rw [Fr,le_div_iff₀ (apos b0 n)]
      simpa [hits] using h
    have s : Fr (4*q+2) n (fun w => ind (val q u+4 ≤ val q w) + live q (‖X q u‖/16) (X q u) (w.drop u.length)) u ≤ 1 := by
      refine frLe b0 n _ 1 u fun w _ hw => ?_
      rw [List.drop_left]
      by_cases a : val q u+4 ≤ val q (u++w)
      · rw [indT a,live,ite_eq_right]
        · norm_num
        · rw [not_lt,← xAppend,value _ (below_append hu hw),value _ hu]
          refine (down a).trans (le_of_eq ?_)
          unfold dy; rw [pow_add]; norm_num; ring
      · rw [indF a,zero_add]; exact live1 _ _ _ _
    rw [frAdd] at s
    unfold reach; linarith

/-! ### The potential -/
open Classical in
def pot (q : ℕ) (u : Word) : ℕ := if h : ∃ s, Tail (X q u) s then Nat.find h else 0
theorem potLe (u : Word) (s : ℕ) (h : Tail (X q u) s) : pot q u ≤ s := by
  classical
  rw [pot,dite_eq_left ⟨s,h⟩]; exact Nat.find_min' _ h
theorem quad (a b : ℕ) (ha : 1 ≤ a) :
    3*a*a + 7 + 8*Cut.price a b ≤ 8*(ReachBudget.tri a+ReachBudget.tri b) + 26*a := by
  have triEq (n : ℕ) : 2*ReachBudget.tri n + n = n*n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [ReachBudget.tri]; nlinarith
  have e : 2*(a*b/2) ≤ a*b := by omega
  have s : (2*(b:ℤ) - a - 3)^2 ≥ 0 := sq_nonneg _
  unfold Cut.price
  have t : 2*a+b-2+2 = 2*a+b := by omega
  zify at e t ⊢
  have f := triEq a
  have g := triEq b
  zify at f g
  nlinarith
theorem quadRad (k : Grid) (h : 1 ≤ rad k) : 3*rad k*rad k + 7 + 8*Cut.price k.1 k.2 ≤ 8*wt k + 26*rad k := by
  rcases k with ⟨a,b⟩
  simp only [rad,wt] at *
  rcases le_total b a with l|l
  · rw [max_eq_left l] at *; exact quad a b h
  · rw [max_eq_right l] at *
    have m := quad b a h
    unfold Cut.price at *
    rw [Nat.mul_comm b a] at m
    omega
/-- The slope of the potential. -/
def slope (q : ℕ) := 4*(4*q+2)+30
theorem tailBound (u : Word) (hu : Below (4*q+2) u) (hn : 1 ≤ u.length) : Tail (X q u) (slope q*u.length) := by
  intro k
  let n := u.length
  rw [value u hu]
  by_cases g : rad k ≤ slope q*n+3
  · rw [show rad k - 3 - slope q*u.length = 0 by change rad k-3-slope q*n = 0; omega,show dy 0 = 1 from pow_zero _,mul_one,← value u hu]
    exact coord _ _
  have e : dy (val q u) * dy (rad k - 3 - slope q*u.length) = dy (val q u + (rad k - 3 - slope q*n)) := (pow_add _ _ _).symm
  rw [e,xCell q u hu]
  apply stateBound
  have v : val q u ≤ 2*(4*q+2)*(n*n) := by
    have := valUp u hu
    have h : n ≤ n*n := Nat.le_mul_of_pos_left _ hn
    have := Nat.mul_le_mul_left (4*q+2) (show n*n+n ≤ 2*(n*n) by omega)
    change val q u ≤ (4*q+2)*(n*n+n) at *
    calc val q u ≤ (4*q+2)*(2*(n*n)) := by omega
      _ = _ := by ring
  have j := quadRad k (by omega)
  have key : 8*(val q u) + 34*rad k ≤ 3*rad k*rad k := by
    have r : (4*(4*q+2)+30)*n + 4 ≤ rad k := by unfold slope at g; omega
    have r0 : 4*(4*q+2)+30 ≤ (4*(4*q+2)+30)*n := Nat.le_mul_of_pos_right _ hn
    have r1 : 34 ≤ rad k := by omega
    have r2 : (4*(4*q+2)*n)*(4*(4*q+2)*n) ≤ rad k*rad k := Nat.mul_le_mul (by nlinarith) (by nlinarith)
    have r3 : 8*(2*(4*q+2)*(n*n)) ≤ 2*(rad k*rad k) := by nlinarith [Nat.zero_le (q*(n*n)),Nat.zero_le (q*q*(n*n)),Nat.zero_le (n*n)]
    have r4 : 34*rad k ≤ rad k*rad k := Nat.mul_le_mul_right _ r1
    have : 3*rad k*rad k = 3*(rad k*rad k) := by ring
    omega
  omega

theorem tailFind (u : Word) (hu : Below (4*q+2) u) : Tail (X q u) (pot q u) := by
  classical
  have ex : ∃ s, Tail (X q u) s := by
    rcases Nat.eq_zero_or_pos u.length with z|z
    · have : u = [] := List.length_eq_zero_iff.mp z
      subst this
      refine ⟨34,fun k => ?_⟩
      have v0 : val q [] = 0 := Nat.le_zero.mp (by simpa using valUp (q:=q) [] hu)
      rw [value [] hu,v0,show dy 0 = 1 from pow_zero _,one_mul]
      by_cases g : rad k ≤ 37
      · rw [show rad k-3-34 = 0 by omega,show dy 0 = 1 from pow_zero _]; exact (coord _ _).trans (xOne q _)
      · refine stateBound q _ k _ ?_
        have j := quadRad k (by omega)
        have : 34*rad k ≤ 3*rad k*rad k := by nlinarith
        omega
    · exact ⟨_,tailBound u hu z⟩
  rw [pot,dite_eq_left ex]; exact Nat.find_spec ex

/-- The state brought to size 1. -/
def unit (q : ℕ) (u : Word) : F := ((2:K)^val q u)⁻¹ • X q u
theorem scaleNorm (q : ℕ) (u w : Word) (hu : Below (4*q+2) u) (hw : Below (4*q+2) w) :
    dy (val q u) * ‖walk q (unit q u) w‖ = dy (val q (u++w)) := by
  rw [unit,walkScale,norm_smul,norm_inv,norm_pow,normTwo,← xAppend,value _ (below_append hu hw),← mul_assoc]
  change dy (val q u) * (dy (val q u))⁻¹ * _ = _
  rw [mul_inv_cancel₀ (dypos _).ne',one_mul]
def lock (q : ℕ) (u : Word) : Prop := OddPar (unit q u)

theorem clock (hq : 1 ≤ q) : Clock (4*q+2) (val q) (pot q) (lock q) (share q) where
  toMotion := motion hq
  half := by
    unfold share
    have b2 : (2:ℝ) ≤ ((4*q+2 : ℕ):ℝ) := by exact_mod_cast (by omega : 2 ≤ 4*q+2)
    have : (2:ℝ) ≤ ((4*q+2 : ℕ):ℝ)^51 := b2.trans (le_self_pow₀ (by linarith) (by decide))
    rw [inv_le_comm₀ (by positivity) (by norm_num)]; linarith
  drift := by
    intro u d hu h1 h2
    have hd : Below (4*q+2) [d] := by intro x hx; rw [List.mem_singleton.mp hx]; exact ⟨h1,h2⟩
    have hv := below_append hu hd
    have mo := valMono u [d] hu hd
    apply potLe
    intro p
    have m := moveTail q d.1 d.2 (X q u) (pot q u) (tailFind u hu) p
    have e : X q (u++[d]) = T q d.1 d.2 (X q u) := xAppend u [d]
    by_cases g : rad p - 3 ≤ pot q u - 1 + (val q (u++[d]) - val q u)
    · rw [Nat.sub_eq_zero_of_le g,show dy 0 = 1 from pow_zero _,mul_one]; exact coord _ _
    · rw [value _ hv]
      rw [e]
      refine m.trans (le_of_eq ?_)
      rw [value u hu]
      change dy _ * dy _ = dy _ * dy _
      unfold dy; rw [← pow_add,← pow_add]; congr 1; omega
  settle := by
    intro u hu p0
    have t := tailFind u hu
    rw [p0] at t
    have full : ‖unit q u‖ = 1 := by
      rw [unit,norm_smul,norm_inv,norm_pow,normTwo,value u hu]
      change (dy (val q u))⁻¹ * _ = 1
      exact inv_mul_cancel₀ (dypos _).ne'
    have tu (p : Grid) : ‖unit q u p‖ ≤ dy (rad p - 3) := by
      have := t p
      rw [value u hu,Nat.sub_zero] at this
      change ‖((2:K)^val q u)⁻¹ * X q u p‖ ≤ _
      rw [norm_mul,norm_inv,norm_pow,normTwo]
      change (dy (val q u))⁻¹ * _ ≤ _
      rw [inv_mul_le_iff₀ (dypos _)]; exact this
    choose z hz using fun p : Grid => R.exist ((tu p).trans (pow_le_one₀ (by norm_num) (by norm_num)))
    let Y : Arr := fun i j => if rad (i,j) < 6 then z (i,j) else 0
    have rel : Rel 6 (unit q u) Y := by
      refine ⟨fun i j => ?_,fun i j h => ite_eq_right (by unfold rad; simp only; omega)⟩
      simp only [Y]; split
      · exact hz (i,j)
      · rename_i g; exact R.zero_iff.mpr ((tu _).trans (down (by omega)))
    have core : Core Y := fun i j h => (rel.rel i j).four.mpr ((tu _).trans (by
      have : 1 ≤ rad (i,j) - 3 := by unfold rad; simp only; omega
      simpa [dy] using down this))
    by_cases par : 4*Φ 6 Y = 0
    · right
      have kb : Below (4*q+2) killer := by
        have : ∀ d ∈ killer, d.1 < 2 ∧ d.2 < 2 := by decide
        intro d hd; have := this d hd; exact ⟨by omega,by omega⟩
      refine ⟨killer,rfl,kb,?_⟩
      have k := kill (q:=q) (by decide) rel core par
      have e := scaleNorm q u killer hu kb
      apply strict
      rw [← e]
      have := mul_le_mul_of_nonneg_left k (dypos (val q u)).le
      have := dypos (val q u)
      linarith
    · exact Or.inl ⟨6,Y,by decide,rel,par⟩
  keep := by
    intro u w hu l hw
    have big := (l.walk q w).full
    have e := scaleNorm q u w hu hw
    have mo := valMono u w hu hw
    refine le_antisymm ?_ mo
    have : dy (val q u + 1) < dy (val q (u++w)) := by
      rw [← e]
      have := mul_lt_mul_of_pos_left big (dypos (val q u))
      unfold dy at *; rw [pow_succ]; linarith
    have := strict this; omega

theorem valStart : val q [] = 0 := Nat.le_zero.mp (by simpa using valUp (q:=q) [] (by simp [Below]))
theorem scaleHere : Scale (4*q+2) (val q) (pot q) (slope q) (2*(4*q+2)) where
  pot := fun u hu hn => potLe u _ (tailBound u hu hn)
  val := fun u hu hn => by
    have := valUp u hu
    have h : u.length ≤ u.length*u.length := Nat.le_mul_of_pos_left _ hn
    have := Nat.mul_le_mul_left (4*q+2) (show u.length*u.length+u.length ≤ 2*(u.length*u.length) by omega)
    calc val q u ≤ (4*q+2)*(2*(u.length*u.length)) := by omega
      _ = _ := by ring

/-- Sizes are powers of 2, so more than a sixteenth means at least an eighth. -/
theorem eighth (x y : F) (h : ‖x‖/16 < ‖y‖) : ‖x‖/8 ≤ ‖y‖ := by
  by_cases zx : x = 0
  · rw [zx,norm_zero,zero_div]; exact norm_nonneg _
  have pos : 0 < ‖x‖ := norm_pos_iff.mpr zx
  have zy : y ≠ 0 := by rintro rfl; rw [norm_zero] at h; linarith
  obtain ⟨p,hp,ep⟩ := attained x zx
  obtain ⟨r,_,er⟩ := attained y zy
  let a : K := y r/(x p*2^2)
  have na : ‖a‖ = ‖y‖/(‖x‖/4) := by
    simp only [a]; rw [norm_div,norm_mul,norm_pow,normTwo,ep,er]; norm_num; ring_nf
  have big : 1/4 < ‖a‖ := by rw [na,lt_div_iff₀ (by linarith)]; linarith
  have := quarter big
  rw [na,le_div_iff₀ (by linarith)] at this; linarith

open Classical in
/-- **Theorem 8.23(a).** For every state `x ≠ 0` and every `n`, at least the share `b^(-51)` of all addresses of
`n` digit pairs leads only through states of size at least `‖x‖/8`. -/
theorem size823 {q : ℕ} (hq : 1 ≤ q) (x : F) (ne : x ≠ 0) (n : ℕ) :
    (((4*q+2 : ℕ):ℝ)^51)⁻¹ ≤ sumW (4*q+2) n (fun w => if ∀ i ≤ n, ‖x‖/8 ≤ ‖walk q x (w.take i)‖ then 1 else 0) /
      (((4*q+2 : ℕ):ℝ)^2)^n := by
  rw [le_div_iff₀ (apos (by omega) n)]
  refine (escape hq x ne n).trans (sumMono n _ _ fun w _ _ => ?_)
  unfold live
  by_cases g : ‖x‖/16 < ‖walk q x w‖
  · rw [ite_eq_left g,ite_eq_left]
    intro i _
    apply eighth
    refine g.trans_le ?_
    conv_lhs => rw [← List.take_append_drop i w,join]
    exact walkNorm q _ _
  · rw [ite_eq_right g]; split <;> norm_num

/-! ### Bubbles -/
open Classical in
/-- The bubbles for `2^k` colours among the cells of level `n`. -/
def bubbles (b k n : ℕ) : Finset (ℕ × ℕ) := (Finset.range (b^n) ×ˢ Finset.range (b^n)).filter fun c =>
  Bubble b (levels b (blank (ZMod (2^k))) n) c.1 c.2

theorem insideGo (b : ℕ) (x y : ℕ) (w : Word) (hw : Below b w) : Inside b w.length x y (goX b x w) (goY b y w) := by
  induction w generalizing x y with
  | nil => exact inside_zero b x y
  | cons d w ih =>
    have hd := hw d (by simp)
    have a := (inside_zero b x y).child hd.1 hd.2
    have := a.trans (ih _ _ fun z hz => hw z (by simp [hz]))
    rw [List.length_cons,show w.length+1 = 0+1+w.length by ring]; exact this

theorem bubbleSmall (k : ℕ) (u : Word) (hu : Below (4*q+2) u)
    (h : Bubble (4*q+2) (levels (4*q+2) (blank (ZMod (2^k))) u.length) (goX (4*q+2) 0 u) (goY (4*q+2) 0 u)) : k ≤ val q u := by
  have quiet' := (bubble_iff_quiet (by omega) _ _ _).mp h
  have small : ‖X q u‖ ≤ dy k := by
    refine (bound _ _ (dypos _).le).mpr fun p => ?_
    obtain ⟨w,_,hw,up⟩ := witness q (X q u) (max p.1 p.2) p.1 p.2 (le_max_left _ _) (le_max_right _ _)
    have hw' : Below (4*q+2) w := fun d hd => by have := hw d hd; exact ⟨by omega,by omega⟩
    refine up.trans ?_
    have z := (quiet' w.length _ _ (insideGo (4*q+2) _ _ w hw')).1
    have e : walk q (X q u) w (0,0) = ((levels (4*q+2) (levels (4*q+2) (blank ℤ) u.length) w.length).P
        (goX (4*q+2) (goX (4*q+2) 0 u) w) (goY (4*q+2) (goY (4*q+2) 0 u) w) : K) := by
      rw [xCell q u hu,walkCells q _ w hw']; exact CutCells.weightedColour q _ _ _
    rw [e]
    have c : ((levels (4*q+2) (levels (4*q+2) (blank ℤ) u.length) w.length).P
        (goX (4*q+2) (goX (4*q+2) 0 u) w) (goY (4*q+2) (goY (4*q+2) 0 u) w) : ZMod (2^k)) = 0 := by
      rw [← z,← blank_map (Int.castRingHom (ZMod (2^k))),levels_map,levels_map]
      simp [Pic.P,Pic.map]
    have dv := (ZMod.intCast_zmod_eq_zero_iff_dvd _ (2^k)).mp c
    rw [Nat.cast_pow,← Padic.norm_int_le_pow_iff_dvd] at dv
    refine dv.trans (le_of_eq ?_)
    change _ = dy k
    rw [zpow_neg,zpow_natCast,dy,one_div,inv_pow,Nat.cast_ofNat]
  rw [value u hu] at small
  by_contra! g
  have h1 := down (show val q u + 1 ≤ k from g)
  have p := dypos (val q u)
  unfold dy at *; rw [pow_succ] at h1; linarith

theorem sumBlock (f : ℕ → ℝ) (b m : ℕ) :
    ∑ i ∈ Finset.range (b * m), f i = ∑ e ∈ Finset.range b, ∑ i ∈ Finset.range m, f (m * e + i) := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.succ_mul, Finset.sum_range_add, ih, Finset.sum_range_succ]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [mul_comm]
theorem sumCells (b n : ℕ) (φ : ℕ → ℕ → ℝ) : ∀ x y, sumW b n (fun w => φ (goX b x w) (goY b y w)) =
    ∑ i ∈ Finset.range (b^n), ∑ j ∈ Finset.range (b^n), φ (b^n*x+i) (b^n*y+j) := by
  induction n with
  | zero => intro x y; simp [sumW,goX,goY]
  | succ n ih =>
    intro x y
    change ∑ e ∈ Finset.range b, ∑ f ∈ Finset.range b, sumW b n (fun w => φ (goX b (b*x+e) w) (goY b (b*y+f) w)) = _
    simp only [ih]
    rw [show Finset.range (b ^ (n + 1)) = Finset.range (b * b ^ n) by rw [pow_succ']]
    rw [sumBlock]
    refine Finset.sum_congr rfl fun e _ => ?_
    refine Eq.trans ?_ (Finset.sum_congr rfl fun i _ => (sumBlock _ b (b ^ n)).symm)
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun f _ => Finset.sum_congr rfl fun j _ => ?_
    congr 1 <;> ring

theorem countLe (k n : ℕ) : ((bubbles (4*q+2) k n).card : ℝ) ≤ reach (4*q+2) (val q) k n [] * (((4*q+2 : ℕ):ℝ)^2)^n := by
  classical
  have b0 : 0 < 4*q+2 := by omega
  let φ : ℕ → ℕ → ℝ := fun x y => ind (Bubble (4*q+2) (levels (4*q+2) (blank (ZMod (2^k))) n) x y)
  have e : ((bubbles (4*q+2) k n).card : ℝ) = sumW (4*q+2) n (fun w => φ (goX (4*q+2) 0 w) (goY (4*q+2) 0 w)) := by
    rw [sumCells,bubbles,Finset.card_filter,Nat.cast_sum,Finset.sum_product]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    simp only [mul_zero,zero_add,φ,ind]
    split <;> simp
  rw [e,reach,Fr,div_mul_cancel₀ _ (apos b0 n).ne']
  refine sumMono n _ _ fun w hw hl => ?_
  rw [List.nil_append]
  refine indMono fun h => bubbleSmall k w hl ?_
  rw [hw]; exact h

theorem enough (q : ℕ) : ∃ A : ℕ, 2*((slope q+4*(8*(4*q+2)^16+1) : ℕ):ℝ) ≤ share q*A ∧ 2*(4*q+2)+4 ≤ (1+A)^2 := by
  have h1 : 2*(4*q+2)+4 ≤ 2*(slope q+4*(8*(4*q+2)^16+1)) := by
    have : 2*(4*q+2)+4 ≤ 2*slope q := by unfold slope; omega
    exact this.trans (Nat.mul_le_mul_left 2 (Nat.le_add_right _ _))
  generalize slope q+4*(8*(4*q+2)^16+1) = E at *
  have pos : 0 < (4*q+2)^51 := by positivity
  refine ⟨2*E*(4*q+2)^51,?_,?_⟩
  · refine le_of_eq ?_
    unfold share
    have b0 : ((4*q+2 : ℕ):ℝ)^51 ≠ 0 := by positivity
    rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,mul_comm (2*(E:ℝ)),inv_mul_cancel_left₀ b0]
  · have h2 : 2*E ≤ 2*E*(4*q+2)^51 := Nat.le_mul_of_pos_right _ pos
    generalize 2*E*(4*q+2)^51 = A at *
    nlinarith

/-- **Theorem 8.23(b).** For every cut `b = 6, 10, 14, ...` there is `δ > 0` so that on the blank page, at every
level, at most the share `2·k^(-δ)` of all cells are bubbles for `2^k` colours. -/
theorem power823 {b : ℕ} (hb : b % 4 = 2) (h6 : 6 ≤ b) : ∃ δ : ℝ, 0 < δ ∧ ∀ k, 1 ≤ k → ∀ n,
    ((bubbles b k n).card : ℝ) / (b:ℝ)^(2*n) ≤ 2*(k:ℝ)^(-δ) := by
  obtain ⟨q,rfl⟩ : ∃ q, b = 4*q+2 := ⟨b/4,by omega⟩
  have hq : 1 ≤ q := by omega
  obtain ⟨A,hA,hL⟩ := enough q
  refine ⟨_,((clock hq).power scaleHere valStart hA hL 1 0 le_rfl).2,fun k hk n => ?_⟩
  have p := ((clock hq).power scaleHere valStart hA hL k n hk).1
  have b0 : (0:ℝ) < (((4*q+2 : ℕ):ℝ)^2)^n := by positivity
  rw [pow_mul,div_le_iff₀ b0]
  exact (countLe k n).trans (mul_le_mul_of_nonneg_right p b0.le)

/-- **Theorem 8.23(c).** If on the blank page the exponent never rises by more than `J` in one level, the share
falls exponentially. -/
theorem exponential823 (hq : 1 ≤ q) (J : ℕ) (hJ : 1 ≤ J)
    (jump : ∀ u d, Below (4*q+2) u → d.1 < 4*q+2 → d.2 < 4*q+2 → val q (u++[d]) ≤ val q u + J) (k n : ℕ) :
    ((bubbles (4*q+2) k n).card : ℝ) / ((4*q+2 : ℕ):ℝ)^(2*n) ≤ (1 - (((4*q+2 : ℕ):ℝ)^51)⁻¹)^(k/(J+4)) := by
  have b0 : (0:ℝ) < (((4*q+2 : ℕ):ℝ)^2)^n := by positivity
  rw [pow_mul,div_le_iff₀ b0]
  exact (countLe k n).trans (mul_le_mul_of_nonneg_right ((motion hq).exponential valStart J hJ jump k n) b0.le)
end
end Wide
#print axioms Wide.size823
