import WideTail

/-!
# The blank page with integer colours

Every cell has a colour sum `P` between 1 and `b^(n²+n)` at level `n`.  So the size of its state is never 0,
and the coefficients of full size have indices at most linear in `n`.
-/

open Reach CutNorm Conant
open Six hiding pair digit
namespace Wide

theorem grow (b : ℕ) (hb : 2 ≤ b) (n : ℕ) : ∀ x < b^n, ∀ y < b^n,
    (0 ≤ (levels b (blank ℤ) n).v x y ∧ (levels b (blank ℤ) n).v x y ≤ (b:ℤ)^(n*n)) ∧
    (0 ≤ (levels b (blank ℤ) n).h x y ∧ (levels b (blank ℤ) n).h x y ≤ (b:ℤ)^(n*n)) := by
  have b0 : 0 < b := by omega
  induction n with
  | zero =>
    intro x hx y hy
    have : x = 0 := by simpa using hx
    have : y = 0 := by simpa using hy
    subst x y
    simp [blank]
  | succ n ih =>
    have sum (N : ℕ) (g : ℕ → ℤ) (B : ℤ) (hB : ∀ i < N, 0 ≤ g i ∧ g i ≤ B) : 0 ≤ ∑ i ∈ Finset.range N, g i ∧
        ∑ i ∈ Finset.range N, g i ≤ N*B := by
      refine ⟨Finset.sum_nonneg fun i hi => (hB i (Finset.mem_range.mp hi)).1,?_⟩
      have := Finset.sum_le_card_nsmul (Finset.range N) g B fun i hi => (hB i (Finset.mem_range.mp hi)).2
      simpa using this
    have bz : (1:ℤ) ≤ b := by exact_mod_cast b0
    have stage : ∀ x < b^(n+1), ∀ r < b^n, 0 ≤ stageV b (levels b (blank ℤ) n) x r ∧
        stageV b (levels b (blank ℤ) n) x r ≤ (b:ℤ)^(n*n+n) := by
      intro x hx r hr
      have hx' : x/b < b^n := Nat.div_lt_of_lt_mul (by rw [← pow_succ']; exact hx)
      unfold stageV; split
      · have a := (ih (x/b) hx' r hr).1
        exact ⟨a.1,a.2.trans (pow_le_pow_right₀ bz (by omega))⟩
      · have a := sum (r+1) (fun k => (levels b (blank ℤ) n).h (x/b) k) _ fun k hk => (ih (x/b) hx' k (by omega)).2
        refine ⟨a.1,a.2.trans ?_⟩
        rw [pow_add,mul_comm]
        exact mul_le_mul_of_nonneg_left (by exact_mod_cast hr) (by positivity)
    intro x hx y hy
    have hy' : y/b < b^n := Nat.div_lt_of_lt_mul (by rw [← pow_succ']; exact hy)
    have hx' : x/b < b^n := Nat.div_lt_of_lt_mul (by rw [← pow_succ']; exact hx)
    rw [levels_succ]
    constructor
    · have a := stage x hx (y/b) hy'
      exact ⟨a.1,a.2.trans (pow_le_pow_right₀ bz (by nlinarith))⟩
    · change 0 ≤ (if y % b = 0 then _ else _) ∧ (if y % b = 0 then _ else _) ≤ _
      split
      · have a := (ih (x/b) hx' (y/b) hy').2
        exact ⟨a.1,a.2.trans (pow_le_pow_right₀ bz (by nlinarith))⟩
      · have a := sum (x+1) (fun l => stageV b (levels b (blank ℤ) n) l (y/b)) _ fun l hl => stage l (by omega) _ hy'
        refine ⟨a.1,a.2.trans ?_⟩
        rw [show (b:ℤ)^((n+1)*(n+1)) = (b:ℤ)^(n+1)*(b:ℤ)^(n*n+n) by rw [← pow_add]; congr 1; ring]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast hx) (by positivity)

theorem colourBound (b : ℕ) (hb : 2 ≤ b) (n x y : ℕ) (hx : x < b^n) (hy : y < b^n) :
    1 ≤ (levels b (blank ℤ) n).P x y ∧ (levels b (blank ℤ) n).P x y ≤ (b:ℤ)^(n*n+n) := by
  have g := grow b hb n x hx
  unfold Pic.P
  constructor
  · have := Finset.single_le_sum (f:=fun k => (levels b (blank ℤ) n).h x k) (s:=Finset.range (y+1))
      (fun k hk => (g k (by have := Finset.mem_range.mp hk; omega)).2.1) (Finset.mem_range.mpr (Nat.succ_pos y))
    rwa [blank_top b (by omega)] at this
  · have := Finset.sum_le_card_nsmul (Finset.range (y+1)) (fun k => (levels b (blank ℤ) n).h x k) ((b:ℤ)^(n*n))
      fun k hk => (g k (by have := Finset.mem_range.mp hk; omega)).2.2
    refine this.trans ?_
    rw [Finset.card_range,nsmul_eq_mul,pow_add,mul_comm]
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast hy) (by positivity)

noncomputable section
/-! ### The sizes of the coefficients -/
theorem priceMono (a b c d : ℕ) (h : a ≤ c) (g : b ≤ d) : Cut.price a b ≤ Cut.price c d := by
  have e := Nat.mul_le_mul h g
  unfold Cut.price; omega
theorem stateBound (q : ℕ) (v : St ℤ) (k : Grid) (t : ℕ) (h : Cut.price k.1 k.2 + t ≤ wt k) :
    ‖CutCells.state q v k‖ ≤ dy t := by
  change ‖CutCells.pack (Ink.pArr v) k + C q (CutCells.pack (Ink.rArr v)) k‖ ≤ _
  apply addB
  · change ‖((Ink.pArr v k : ℤ):K)*2^wt k‖ ≤ _
    rw [norm_mul,norm_pow,normTwo]
    exact (mul_le_of_le_one_left (by positivity) (Padic.norm_int_le_one _)).trans (down (by omega))
  change ‖(convolution (Cut.tau q) (Cut.unit q)).run (CutCells.pack (Ink.rArr v)) k‖ ≤ _
  apply sumBound _ _ _ (dypos _).le
  intro i hi
  have hi' : i ≤ k := by
    obtain ⟨a,b⟩ := Finset.mem_product.mp hi
    exact ⟨Nat.le_of_lt_succ (Finset.mem_range.mp a),Nat.le_of_lt_succ (Finset.mem_range.mp b)⟩
  let m := Cut.price (k-i).1 (k-i).2
  have ml : m ≤ Cut.price k.1 k.2 := priceMono _ _ _ _ (Nat.sub_le _ _) (Nat.sub_le _ _)
  change ‖convEntry (Cut.tau q) k i * (((Ink.rArr v i : ℤ):K)*2^wt i)‖ ≤ _
  have eq : Cut.tau q (k-i) = Cut.coeff q (k-i) * 2^wt (k-i) := rfl
  rw [convEntry,ite_eq_left hi',eq]
  simp only [norm_mul,norm_pow,normTwo]
  have z : ‖Cut.coeff q (k-i)‖ * ‖((Ink.rArr v i : ℤ):K)‖ ≤ (2:ℝ)^m :=
    (mul_le_of_le_one_right (norm_nonneg _) (Padic.norm_int_le_one _)).trans (Cut.rawTau q _ _)
  calc
    _ = ‖Cut.coeff q (k-i)‖ * ‖((Ink.rArr v i : ℤ):K)‖ * dy (wt k) := by
      unfold dy
      rw [← Ink.splitWt k i hi',pow_add,pow_add]; ring
    _ ≤ (2:ℝ)^m * dy (m+t) := mul_le_mul z (down (by omega)) (dypos _).le (by positivity)
    _ = dy t := by unfold dy; rw [pow_add,← mul_assoc,← mul_pow]; norm_num
theorem stateOne (q : ℕ) (v : St ℤ) : ‖CutCells.state q v‖ ≤ 1 := by
  have packOne (p : Page.Pens) : ‖CutCells.pack p‖ ≤ 1 := (bound _ _ zero_le_one).mpr fun k => by
    change ‖((p k : ℤ):K)*2^wt k‖ ≤ _
    rw [norm_mul,norm_pow,normTwo]
    exact (mul_le_of_le_one_left (by positivity) (Padic.norm_int_le_one _)).trans (pow_le_one₀ (by norm_num) (by norm_num))
  exact addBound _ _ _ (packOne _) (((convolution (Cut.tau q) (Cut.unit q)).contraction _).trans (packOne _))

/-! ### Cells and words -/
def goX (b : ℕ) (p : ℕ) : Word → ℕ
  | [] => p
  | d::w => goX b (b*p+d.1) w
def goY (b : ℕ) (p : ℕ) : Word → ℕ
  | [] => p
  | d::w => goY b (b*p+d.2) w
theorem goLt (b p n : ℕ) (w : Word) (hw : Below b w) (hp : p < b^n) : goX b p w < b^(n+w.length) ∧ goY b p w < b^(n+w.length) := by
  induction w generalizing p n with
  | nil => exact ⟨hp,hp⟩
  | cons d w ih =>
    have hd := hw d (by simp)
    have hw' : Below b w := fun x hx => hw x (by simp [hx])
    have l (e : ℕ) (he : e < b) : b*p+e < b^(n+1) := by
      rw [pow_succ']; exact (by nlinarith : b*p+e < b*(p+1)).trans_le (Nat.mul_le_mul_left b hp)
    rw [List.length_cons,show n+(w.length+1) = n+1+w.length by ring]
    exact ⟨(ih _ _ hw' (l _ hd.1)).1,(ih _ _ hw' (l _ hd.2)).2⟩
theorem walkCells (q : ℕ) (s : Pic ℤ) (w : Word) (hw : Below (4*q+2) w) (x y : ℕ) :
    walk q (CutCells.state q (st s x y)) w =
      CutCells.state q (st (levels (4*q+2) s w.length) (goX (4*q+2) x w) (goY (4*q+2) y w)) := by
  induction w generalizing s x y with
  | nil => rfl
  | cons d w ih =>
    have hd := hw d (by simp)
    have c := CutCells.weightedChild (q:=q) hd.1 hd.2 s x y
    rw [walk]
    change walk q (CutNorm.T q d.1 d.2 _) w = _
    rw [← c]
    refine (ih (Conant.step (4*q+2) s) (fun x hx => hw x (by simp [hx])) _ _).trans ?_
    rw [List.length_cons,show w.length+1 = 1+w.length by ring,levels_add]; rfl

/-- The start: the cell of the blank page. -/
def x0 (q : ℕ) : F := CutCells.state q (st (blank ℤ) 0 0)
abbrev X (q : ℕ) (u : Word) : F := walk q (x0 q) u
theorem xCell (q : ℕ) (u : Word) (hu : Below (4*q+2) u) :
    X q u = CutCells.state q (st (levels (4*q+2) (blank ℤ) u.length) (goX (4*q+2) 0 u) (goY (4*q+2) 0 u)) := walkCells q _ u hu 0 0
theorem xOne (q : ℕ) (u : Word) : ‖X q u‖ ≤ 1 := (walkNorm q u _).trans (stateOne q _)

theorem xBig (q : ℕ) (u : Word) (hu : Below (4*q+2) u) :
    dy ((4*q+2)*(u.length*u.length+u.length)+1) < ‖X q u‖ := by
  let n := u.length
  have lt := goLt (4*q+2) 0 0 u hu (by simp)
  rw [Nat.zero_add] at lt
  have c := colourBound (4*q+2) (by omega) n _ _ lt.1 lt.2
  let P := (levels (4*q+2) (blank ℤ) n).P (goX (4*q+2) 0 u) (goY (4*q+2) 0 u)
  have val : X q u (0,0) = (P : K) := by rw [xCell q u hu]; exact CutCells.weightedColour q _ _ _
  by_contra! no
  have small := (coord (X q u) (0,0)).trans no
  rw [val] at small
  let N := (4*q+2)*(n*n+n)+1
  have dv : ((2^N : ℕ):ℤ) ∣ P := by
    rw [Nat.cast_pow,← Padic.norm_int_le_pow_iff_dvd]
    refine small.trans (le_of_eq ?_)
    change dy N = _
    rw [zpow_neg,zpow_natCast,dy,one_div,inv_pow,Nat.cast_ofNat]
  have le := Int.le_of_dvd (by have := c.1; change 0 < P; omega) dv
  have up : (((4*q+2 : ℕ):ℤ))^(n*n+n) < ((2^N : ℕ):ℤ) := by
    have h : (4*q+2)^(n*n+n) < 2^N := by
      calc (4*q+2)^(n*n+n) ≤ (2^(4*q+2))^(n*n+n) := Nat.pow_le_pow_left Nat.lt_two_pow_self.le _
        _ = 2^((4*q+2)*(n*n+n)) := (pow_mul _ _ _).symm
        _ < 2^N := Nat.pow_lt_pow_right (by decide) (Nat.lt_succ_self _)
    exact_mod_cast h
  have := c.2
  change P ≤ _ at this
  omega
end
end Wide
