import RiseWindowData
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult R18
namespace UnitStep
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
def jT (e : Bool) (k i : ℕ) : ℤ := ((jL.getD e.toNat []).getD k []).getD i 0
def pT (e : Bool) (k i : ℕ) : ℤ := ((pL.getD e.toNat []).getD k []).getD i 0
def mat : Bool → Bool → List (List ℤ)
  | false, false => m0 | false, true => m1 | true, false => m2 | true, true => m3
def lam : Bool → Bool → List (List ℕ)
  | false, false => lam0 | false, true => lam1 | true, false => lam2 | true, true => lam3
def M (e f : Bool) (k c : ℕ) : ℤ := ((mat e f).getD k []).getD c 0
def pw (c : ℕ) : ℕ := (small.getD (c/7) []).getD (c%7) 0
/-- the exact integer coefficient of one level -/
def coef (e f : Bool) (k i : Grid) : ℤ := jT e k.1 i.1 * jT f k.2 i.2 + pT e k.1 i.1 * pT f k.2 i.2 +
  ∑ a ∈ Finset.range (k.1+1), ∑ b ∈ Finset.range (k.2+1),
    Val.tauZ (k.1-a) (k.2-b) * 2^(a*(k.1-a)+b*(k.2-b)) * (jT e a i.1 * pT f b i.2)
def coefC (e f : Bool) (k i : Grid) : ℤ := jT e k.1 i.1 * jT f k.2 i.2 + pT e k.1 i.1 * pT f k.2 i.2 +
  Cal.total (fun a => if jT e a i.1 = 0 then 0 else Cal.total (fun b => if pT f b i.2 = 0 then 0 else
    Val.tauZ (k.1-a) (k.2-b) * 2^(a*(k.1-a)+b*(k.2-b)) * (jT e a i.1 * pT f b i.2)) (k.2+1)) (k.1+1)
theorem coefEq (e f : Bool) (k i : Grid) : coefC e f k i = coef e f k i := by
  unfold coefC coef
  congr 1
  rw [Cal.totalEq]
  apply Finset.sum_congr rfl
  intro a _
  split
  · rename_i z; symm; apply Finset.sum_eq_zero; intro b _; rw [z]; ring
  rw [Cal.totalEq]
  apply Finset.sum_congr rfl
  intro b _
  split
  · rename_i z; rw [z]; ring
  · rfl

theorem bandJ : ∀ e : Bool, ∀ k : Fin 7, ∀ i : Fin 8, Cal.ji e k.val i.val = jT e k.val i.val := by decide +kernel
theorem bandP : ∀ e : Bool, ∀ k : Fin 7, ∀ i : Fin 8, Cal.pi e k.val i.val = pT e k.val i.val := by decide +kernel
theorem offJ : ∀ e : Bool, ∀ k : Fin 7, ∀ i : Fin 8, k.val+2 ≤ i.val → jT e k.val i.val = 0 := by decide +kernel
theorem offP : ∀ e : Bool, ∀ k : Fin 7, ∀ i : Fin 8, k.val+2 ≤ i.val → pT e k.val i.val = 0 := by decide +kernel
def fits (e f : Bool) : Bool := (List.range 49).all fun k => (List.range 49).all fun c =>
  (coefC e f (k/7,k%7) (c/7,c%7) - M e f k c) % 256 == 0
theorem fitsAll : ∀ e f : Bool, fits e f = true := by decide +kernel
def keeps (e f : Bool) : Bool := (List.range 49).all fun k => let s := (lam e f).getD k []
  (s.all fun o => decide (o < 49 ∧ pw o = 0)) && (List.range 49).all fun c =>
  ((M e f k c - 2^pw k * (s.map fun o => M e f o c).sum) * 2^pw c) % 2^(pw k+1) == 0
theorem keepsAll : ∀ e f : Bool, keeps e f = true := by decide +kernel
theorem pwSmall : ∀ c : Fin 49, pw c.val ≤ 7 := by decide

noncomputable section
theorem tensorSum {A B : Band} {a b : ℕ → ℕ → ℤ} (ha : ∀ k i, k < 7 → i < 8 → A.coeff k i = (a k i : K))
    (hb : ∀ k i, k < 7 → i < 8 → B.coeff k i = (b k i : K))
    (oa : ∀ k i, k < 7 → i < 8 → k+2 ≤ i → a k i = 0) (ob : ∀ k i, k < 7 → i < 8 → k+2 ≤ i → b k i = 0)
    (x : F) (k : Grid) (h1 : k.1 < 7) (h2 : k.2 < 7) :
    (tensor A B).op x k = ∑ i ∈ Finset.range 8 ×ˢ Finset.range 8, ((a k.1 i.1 * b k.2 i.2 : ℤ) : K) * x i := by
  change ∑ i ∈ Finset.range (k.1+2) ×ˢ Finset.range (k.2+2), A.coeff k.1 i.1 * B.coeff k.2 i.2 * x i = _
  have sub : Finset.range (k.1+2) ×ˢ Finset.range (k.2+2) ⊆ Finset.range 8 ×ˢ Finset.range 8 := by
    intro i hi
    simp only [Finset.mem_product,Finset.mem_range] at hi ⊢; omega
  have e := Finset.sum_subset sub (f := fun i => ((a k.1 i.1 * b k.2 i.2 : ℤ) : K) * x i) (by
    intro i hi no
    simp only [Finset.mem_product,Finset.mem_range] at hi no
    by_cases s : k.1+2 ≤ i.1
    · rw [oa _ _ h1 (by omega) s]; simp
    · rw [ob _ _ h2 (by omega) (by omega)]; simp)
  rw [← e]
  apply Finset.sum_congr rfl
  intro i hi
  have hi := Finset.mem_product.mp hi
  simp only [Finset.mem_range] at hi
  rw [ha _ _ h1 (by omega),hb _ _ h2 (by omega),Int.cast_mul]

theorem castJ (e : Bool) (k i : ℕ) (hk : k < 7) (hi : i < 8) : (J e).coeff k i = (jT e k i : K) := by
  change j e k i = _; rw [Cal.jEq,bandJ e ⟨k,hk⟩ ⟨i,hi⟩]
theorem castP (e : Bool) (k i : ℕ) (hk : k < 7) (hi : i < 8) : (P e).coeff k i = (pT e k i : K) := by
  change Reach.pull e k i = _; rw [Cal.pEq,bandP e ⟨k,hk⟩ ⟨i,hi⟩]

theorem opSum (e f : Bool) (x : F) (k : Grid) (h1 : k.1 < 7) (h2 : k.2 < 7) :
    op e f x k = ∑ i ∈ Finset.range 8 ×ˢ Finset.range 8, (coef e f k i : K) * x i := by
  have oj := fun (e : Bool) k i (hk : k < 7) (hi : i < 8) (h : k+2 ≤ i) => offJ e ⟨k,hk⟩ ⟨i,hi⟩ h
  have op' := fun (e : Bool) k i (hk : k < 7) (hi : i < 8) (h : k+2 ≤ i) => offP e ⟨k,hk⟩ ⟨i,hi⟩ h
  have a := tensorSum (castJ e) (castJ f) (oj e) (oj f) x k h1 h2
  have b := tensorSum (castP e) (castP f) (op' e) (op' f) x k h1 h2
  have c : (convolution tau Mult.unit).op ((tensor (J e) (P f)).op x) k =
      ∑ i ∈ Finset.range 8 ×ˢ Finset.range 8, ((∑ a ∈ Finset.range (k.1+1), ∑ b ∈ Finset.range (k.2+1),
        Val.tauZ (k.1-a) (k.2-b) * 2^(a*(k.1-a)+b*(k.2-b)) * (jT e a i.1 * pT f b i.2) : ℤ) : K) * x i := by
    change ∑ l ∈ Finset.range (k.1+1) ×ˢ Finset.range (k.2+1),
      convEntry tau k l * (tensor (J e) (P f)).op x l = _
    have s (l : Grid) (hl : l ∈ Finset.range (k.1+1) ×ˢ Finset.range (k.2+1)) :
        convEntry tau k l * (tensor (J e) (P f)).op x l =
        ∑ i ∈ Finset.range 8 ×ˢ Finset.range 8, ((Val.tauZ (k.1-l.1) (k.2-l.2) *
          2^(l.1*(k.1-l.1)+l.2*(k.2-l.2)) * (jT e l.1 i.1 * pT f l.2 i.2) : ℤ) : K) * x i := by
      have hl := Finset.mem_product.mp hl
      simp only [Finset.mem_range] at hl
      have le : l ≤ k := ⟨by omega,by omega⟩
      rw [tensorSum (castJ e) (castP f) (oj e) (op' f) x l (by omega) (by omega),convEntry,
        ite_eq_left le,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      change tau (k.1-l.1,k.2-l.2) * 2^(l.1*(k.1-l.1)+l.2*(k.2-l.2)) * _ = _
      rw [Val.tauIs _ _ (by omega) (by omega)]
      push_cast; ring
    rw [Finset.sum_congr rfl s,Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [← Finset.sum_mul,Finset.sum_product]
    push_cast; rfl
  change (tensor (J e) (J f)).op x k + (tensor (P e) (P f)).op x k +
    (convolution tau Mult.unit).op ((tensor (J e) (P f)).op x) k = _
  rw [a,b,c,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  unfold coef; push_cast; ring

/-- integers that agree with the 49 coefficients up to radius 6 modulo 256 -/
def Tracks (x : F) (n : ℕ → ℤ) := ∀ c, c < 49 → ‖x (c/7,c%7) - (n c : K)‖ ≤ dy 8
def row (e f : Bool) (n : ℕ → ℤ) (k : ℕ) : ℤ := ∑ c ∈ Finset.range 49, M e f k c * n c

theorem nearInt (a : K) (h : ‖a‖ ≤ 1) (m : ℕ) : ∃ n : ℤ, ‖a - (n:K)‖ ≤ dy m := by
  let z : ℤ_[2] := ⟨a,h⟩
  refine ⟨(z.appr m : ℤ),?_⟩
  have s := PadicInt.appr_spec m z
  rw [← PadicInt.norm_le_pow_iff_mem_span_pow] at s
  have e : ‖(z - ((z.appr m : ℕ) : ℤ_[2]) : ℤ_[2])‖ = ‖a - (((z.appr m : ℕ) : ℤ) : K)‖ := by
    rw [PadicInt.norm_def]; push_cast; rfl
  rw [e] at s
  apply s.trans
  unfold dy; rw [zpow_neg,one_div,inv_pow]; norm_num
theorem tracked (x : F) (h : ‖x‖ ≤ 1) : ∃ n, Tracks x n := by
  choose n hn using fun c : ℕ => nearInt (x (c/7,c%7)) ((coord _ _).trans h) 8
  exact ⟨n,fun c _ => hn c⟩

theorem reindex (g : Grid → K) : ∑ i ∈ Finset.range 7 ×ˢ Finset.range 7, g i =
    ∑ c ∈ Finset.range 49, g (c/7,c%7) := by
  simp only [Finset.sum_product,Finset.sum_range_succ,Finset.sum_range_zero]
  norm_num
  ring

/-- **One level in the window.** -/
theorem rowNear (e f : Bool) {x : F} (h : Prof x 0) {n : ℕ → ℤ} (t : Tracks x n) (k : ℕ) (hk : k < 49) :
    ‖op e f x (k/7,k%7) - (row e f n k : K)‖ ≤ dy 8 := by
  have h1 : k/7 < 7 := by omega
  have h2 : k%7 < 7 := by omega
  rw [opSum e f x _ h1 h2]
  have sub : Finset.range 7 ×ˢ Finset.range 7 ⊆ Finset.range 8 ×ˢ Finset.range 8 := by
    intro i hi; simp only [Finset.mem_product,Finset.mem_range] at hi ⊢; omega
  rw [← Finset.sum_sdiff sub,reindex,row,Int.cast_sum,add_sub_assoc,← Finset.sum_sub_distrib]
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · apply sumBound _ _ _ (dypos _).le
    intro i hi
    have hi := Finset.mem_sdiff.mp hi
    simp only [Finset.mem_product,Finset.mem_range] at hi
    have r : 7 ≤ rad i := by unfold rad; omega
    have b := h i
    rw [qHigh i r] at b
    exact term (a:=0) (by simpa [dy] using Padic.norm_int_le_one (p:=2) _) b (by omega)
  · apply sumBound _ _ _ (dypos _).le
    intro c hc
    have hc := Finset.mem_range.mp hc
    have g := fitsAll e f
    unfold fits at g
    rw [List.all_eq_true] at g
    have g := g k (List.mem_range.mpr hk)
    rw [List.all_eq_true] at g
    have g := g c (List.mem_range.mpr hc)
    rw [beq_iff_eq,coefEq] at g
    have d : ‖((coef e f (k/7,k%7) (c/7,c%7) - M e f k c : ℤ) : K)‖ ≤ dy 8 :=
      (normIff _ _).mpr (by norm_num; exact Int.dvd_of_emod_eq_zero g)
    have y : ‖x (c/7,c%7)‖ ≤ dy 0 := (h _).trans (down (by omega))
    have i1 : ‖((M e f k c : ℤ) : K)‖ ≤ dy 0 := by simpa [dy] using Padic.norm_int_le_one (p:=2) _
    have s : (coef e f (k/7,k%7) (c/7,c%7) : K) * x (c/7,c%7) - ((M e f k c * n c : ℤ) : K) =
        ((coef e f (k/7,k%7) (c/7,c%7) - M e f k c : ℤ) : K) * x (c/7,c%7) +
        (M e f k c : K) * (x (c/7,c%7) - (n c : K)) := by push_cast; ring
    rw [s]
    exact (Padic.nonarchimedean _ _).trans (max_le (term d y (by omega)) (term i1 (t c hc) (by omega)))

theorem pwq (c : ℕ) (h : c < 49) : q (c/7,c%7) = pw c := by
  unfold q pw; rw [ite_eq_left (by unfold rad; omega)]
theorem profInt {x : F} (h : Prof x 0) {n : ℕ → ℤ} (t : Tracks x n) (c : ℕ) (hc : c < 49) : (2:ℤ)^pw c ∣ n c := by
  have p := pwSmall ⟨c,hc⟩
  apply (normIff _ _).mp
  have e : (n c : K) = x (c/7,c%7) - (x (c/7,c%7) - (n c : K)) := by ring
  rw [e]
  have a := h (c/7,c%7)
  rw [pwq c hc,Nat.zero_add] at a
  exact subB a ((t c hc).trans (down (by dsimp at p; omega)))

theorem small_row {e f : Bool} {n : ℕ → ℤ} (h : ∀ c, c < 49 → (2:ℤ)^pw c ∣ n c) (k : ℕ) (hk : k < 49) :
    (2:ℤ)^(pw k+1) ∣ row e f n k - 2^pw k * (((lam e f).getD k []).map (row e f n)).sum ∧
    ∀ o ∈ (lam e f).getD k [], o < 49 := by
  have g := keepsAll e f
  unfold keeps at g
  rw [List.all_eq_true] at g
  have g := g k (List.mem_range.mpr hk)
  simp only [Bool.and_eq_true,List.all_eq_true,decide_eq_true_eq,beq_iff_eq,List.mem_range] at g
  refine ⟨?_,fun o ho => (g.1 o ho).1⟩
  have s (l : List ℕ) : (l.map (row e f n)).sum = ∑ c ∈ Finset.range 49, (l.map fun o => M e f o c).sum * n c := by
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.map_cons,List.sum_cons,ih,add_mul,Finset.sum_add_distrib]; rfl
  rw [s,row,Finset.mul_sum,← Finset.sum_sub_distrib]
  apply Finset.dvd_sum
  intro c hc
  have hc := Finset.mem_range.mp hc
  obtain ⟨t,ht⟩ := h c hc
  have w := Int.dvd_of_emod_eq_zero (g.2 c hc)
  obtain ⟨r,hr⟩ := w
  exact ⟨r*t,by rw [ht]; linear_combination t*hr⟩

/-- **The table survives a level that raises `v` by at most 1.** -/
theorem profStep (e f : Bool) {x : F} (h : Prof x 0) {δ : ℕ} (hd : δ ≤ 1) (hy : ‖op e f x‖ ≤ dy δ) :
    Prof (op e f x) δ := by
  have n1 : ‖x‖ ≤ 1 := (bound _ _ zero_le_one).mpr fun i => (h i).trans (by simpa [dy] using down (Nat.zero_le (0+q i)))
  obtain ⟨n,t⟩ := tracked x n1
  have pn := profInt h t
  intro k
  by_cases r : 7 ≤ rad k
  · rw [qHigh k r]; exact (opHigh e f h k r).trans (down (by omega))
  have r1 : k.1 < 7 := by unfold rad at r; omega
  have r2 : k.2 < 7 := by unfold rad at r; omega
  let c := 7*k.1+k.2
  have hc : c < 49 := by omega
  have ek : k = (c/7,c%7) := Prod.ext (by dsimp [c]; omega) (by dsimp [c]; omega)
  have size (o : ℕ) (ho : o < 49) : (2:ℤ)^δ ∣ row e f n o := by
    apply (normIff _ _).mp
    have e' : (row e f n o : K) = op e f x (o/7,o%7) - (op e f x (o/7,o%7) - (row e f n o : K)) := by ring
    rw [e']
    exact subB ((coord _ _).trans hy) ((rowNear e f h t o ho).trans (down (by omega)))
  have p := pwSmall ⟨c,hc⟩
  dsimp at p
  have d : (2:ℤ)^(δ+pw c) ∣ row e f n c := by
    obtain ⟨g,b⟩ := small_row (e:=e) (f:=f) pn c hc
    have l : (2:ℤ)^(δ+pw c) ∣ 2^pw c * (((lam e f).getD c []).map (row e f n)).sum := by
      rw [pow_add,mul_comm]
      apply mul_dvd_mul_left
      apply List.dvd_sum
      intro a ha
      obtain ⟨o,ho,rfl⟩ := List.mem_map.mp ha
      exact size o (b o ho)
    have g' := (pow_dvd_pow (2:ℤ) (show δ+pw c ≤ pw c+1 by omega)).trans g
    simpa using dvd_add g' l
  rw [ek,pwq c hc]
  have e' : op e f x (c/7,c%7) = (op e f x (c/7,c%7) - (row e f n c : K)) + (row e f n c : K) := by ring
  rw [e']
  exact (Padic.nonarchimedean _ _).trans (max_le ((rowNear e f h t c hc).trans (down (by omega))) ((normIff _ _).mpr d))

theorem seedCheck : ∀ a b : Fin 7, (2:ℤ)^(small.getD a.val []).getD b.val 0 ∣
    (if a.val = 0 ∧ b.val = 0 then 1 else 0) + Val.tauZ a.val b.val := by decide +kernel
theorem seed : Prof Page.blank 0 := by
  intro k
  change ‖Page.init k + tau k‖ ≤ _
  by_cases r : 7 ≤ rad k
  · have z : Page.init k = 0 := by
      unfold Page.init; rw [ite_eq_right]; rintro rfl; simp [rad] at r
    rw [z,zero_add,qHigh k r]; exact (tauHigh k r).trans (down (by omega))
  have r1 : k.1 < 7 := by unfold rad at r; omega
  have r2 : k.2 < 7 := by unfold rad at r; omega
  have c := seedCheck ⟨k.1,r1⟩ ⟨k.2,r2⟩
  have e : Page.init k + tau k = (((if k.1 = 0 ∧ k.2 = 0 then 1 else 0) + Val.tauZ k.1 k.2 : ℤ) : K) := by
    rw [show tau k = tau (k.1,k.2) from rfl,Val.tauIs _ _ (by omega) (by omega)]
    unfold Page.init
    by_cases z : k = (0,0)
    · subst z; simp
    · rw [ite_eq_right z,ite_eq_right (fun h => z (Prod.ext h.1 h.2))]; push_cast; ring
  rw [e,Nat.zero_add,show q k = (small.getD k.1 []).getD k.2 0 by unfold q; rw [ite_eq_left (by omega)]]
  exact (normIff _ _).mpr c
#print axioms UnitStep.profStep
#print axioms UnitStep.seed
end
end UnitStep
