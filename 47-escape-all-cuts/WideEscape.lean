import WideHold

/-!
# Theorem 8.23(a)

For every state `x ≠ 0` at least the share `(4q+2)^(-51)` of all continuations keeps every later state
above `‖x‖/16`, that is, at least at `‖x‖/8`.  The loss does not depend on `b`.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide
noncomputable section

/-- Line number `n` of `y` is, modulo 8 and up to an odd factor, the vector `s`. -/
def LS (row : Bool) (n : ℕ) (y : F) (s : ℕ → ZMod 8) :=
  (∃ c : ZMod 8, 4*c = 4 ∧ ∀ k, edge row n k → R (slice row y n k) (c*s k)) ∧ ∀ k, ¬edge row n k → s k = 0

theorem LS.step {row : Bool} {n q : ℕ} {x : F} {s : ℕ → ZMod 8} (h : LS row (n+1) x s) (hn : 11 ≤ n) (hx : ‖x‖ ≤ 1)
    (e f : ℕ) : LS row n (T q e f x) (jact q (CutLine.digit row e f) s) := by
  obtain ⟨⟨c,hc,h⟩,z⟩ := h
  constructor
  · refine ⟨((4*q+1 : ℕ)*(2*q+1 : ℕ)^n : ZMod 8)*c,?_,fun k hk => ?_⟩
    · have u : 4*((4*q+1 : ℕ)*(2*q+1 : ℕ)^n : ZMod 8) = 4 := by
        have := four ((4*q+1)*(2*q+1)^n)
        rw [ite_eq_left (Nat.odd_iff.mp (Odd.mul ⟨2*q,by ring⟩ (Odd.pow ⟨q,rfl⟩)))] at this
        push_cast at this ⊢; exact this
      rw [← mul_assoc,u,hc]
    · have a := CutLine.shellL row q e f x hx n k hn hk
      have l : ∀ i, R (CutLine.line row x (n+1) i) (c*s i) := by
        intro i
        unfold CutLine.line
        by_cases g : i+row.toNat ≤ n+1
        · rw [ite_eq_left g]; exact h i g
        · rw [ite_eq_right g,z i g,mul_zero]; exact R.zero
      have b : R (CutLine.action q (CutLine.digit row e f) (CutLine.line row x (n+1)) k) (c*jact q (CutLine.digit row e f) s k) := by
        have e : c*jact q (CutLine.digit row e f) s k = ∑ i ∈ Finset.range (k+2), Jm q (CutLine.digit row e f) k i * (c*s i) := by
          rw [jact,Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
        rw [e]
        exact R.sum _ _ _ fun i _ => ((jEntries q _).rel k i).mul (l i)
      have u : R (CutLine.u q n) ((4*q+1 : ℕ)*(2*q+1 : ℕ)^n : ZMod 8) := by
        have := R.nat ((4*q+1)*(2*q+1)^n)
        unfold CutLine.u
        push_cast at this ⊢; exact this
      have g := R.near a (u.mul b)
      rw [CutLine.line,ite_eq_left (show k+row.toNat ≤ n from hk)] at g
      rw [mul_assoc]; exact g
  · intro k hk
    have : n < k+1 := by unfold edge at hk; cases row <;> simp at hk <;> omega
    have far : 11 ≤ k := by unfold edge at hk; cases row <;> simp at hk <;> omega
    rw [jactFar q _ s k (by omega),z (k+1) (by unfold edge at hk ⊢; omega),mul_zero]

theorem quarter {a : K} (h : 1/4 < ‖a‖) : 1/2 ≤ ‖a‖ := by
  by_contra! no
  have := (Padic.norm_le_pow_iff_norm_lt_pow_add_one (p:=2) a (-2)).mpr (by
    norm_num; norm_num at no; linarith)
  norm_num at this; norm_num at h; linarith

/-- The share for a large coefficient. -/
def c0 (q : ℕ) : ℝ := ((((4*q+2 : ℕ):ℝ)^2)^24)⁻¹
theorem c0pos (q : ℕ) : 0 < c0 q := by unfold c0; positivity

theorem direct {q : ℕ} (hq : 1 ≤ q) {row : Bool} {n : ℕ} {x : F} {s : ℕ → ZMod 8} (h : LS row n x s) (hn : n ≤ 13)
    (hx : ‖x‖ ≤ 1) (k : ℕ) (o : 2*s k ≠ 0) : Hold q (1/16) (c0 q) x := by
  obtain ⟨⟨c,hc,h⟩,z⟩ := h
  have hk : edge row n k := by by_contra g; exact o (by rw [z k g,mul_zero])
  have big : 1/2 ≤ ‖x (point row n k)‖ := by
    apply quarter
    by_contra! g
    have := (h k hk).two.mpr g
    have key : ∀ c y : ZMod 8, 4*c = 4 → 2*(c*y) = 0 → 2*y = 0 := by decide
    exact o (key _ _ hc this)
  have hp : (point row n k).1 ≤ 13 ∧ (point row n k).2 ≤ 13 := by
    unfold edge at hk; cases row <;> simp [point] at hk ⊢ <;> omega
  apply holdPool 24
  intro v
  obtain ⟨w,hw,hb,g⟩ := corner q x 13 _ _ hp.1 hp.2 (by change ‖x‖ ≤ 2*‖x (point row n k)‖; linarith)
    (by change 0 < ‖x (point row n k)‖; linarith) v
  refine ⟨w,hw,fun d hd => ⟨by have := (hb d hd).1; omega,by have := (hb d hd).2; omega⟩,lt_of_le_of_lt ?_ g⟩
  change _ ≤ ‖x (point row n k)‖/8; linarith

/-- The two kinds of line that always arrive. -/
def Firm (M : ℕ) (s : ℕ → ZMod 8) := 4*sg M s ≠ 0 ∨ (∀ k, 4*s k = 0) ∧ 2*sg M s = 4
theorem Firm.step {M : ℕ} {s : ℕ → ZMod 8} (h : Firm M s) (hs : Sup M s) (q d : ℕ) : Firm M (jact q d s) := by
  rcases h with h|⟨h,g⟩
  · exact Or.inl (by rw [sigma q d M s hs]; exact h)
  · right
    have half : ∀ y : ZMod 8, 4*y = 0 → y = 2*(if y = 0 then 0 else if y = 2 then 1 else if y = 4 then 2 else 3) := by decide
    let t : ℕ → ZMod 8 := fun k => if s k = 0 then 0 else if s k = 2 then 1 else if s k = 4 then 2 else 3
    have st : s = fun k => 0 + 2*t k := funext fun k => by rw [zero_add]; exact half _ (h k)
    have js : jact q d s = fun k => 2*jact q d t k := by
      conv_lhs => rw [st]
      rw [jactLin q d (fun _ => 0) t 2]
      funext k; simp [jact]
    have ts : Sup M t := fun k hk => by simp [t,hs k hk]
    have dbl (r : ℕ → ZMod 8) : 2*sg M (fun k => 2*r k) = 4*sg M r := by
      unfold sg; rw [← Finset.mul_sum,← mul_assoc]; norm_num
    constructor
    · intro k; rw [js]; simp only; rw [← mul_assoc,show (4:ZMod 8)*2 = 0 by decide,zero_mul]
    · rw [js,dbl,sigma q d M t ts,← dbl]
      have : (fun k => 2*t k) = s := by rw [st]; funext k; rw [zero_add]
      rw [this,g]
theorem Firm.some {M : ℕ} {s : ℕ → ZMod 8} (h : Firm M s) : ∃ k, 2*s k ≠ 0 := by
  by_contra! no
  have z : 2*sg M s = 0 := by unfold sg; rw [Finset.mul_sum]; exact Finset.sum_eq_zero fun k _ => no k
  rcases h with h|⟨_,h⟩
  · exact h (by rw [show (4:ZMod 8) = 2*2 by decide,mul_assoc,z,mul_zero])
  · rw [z] at h; exact absurd h (by decide)

theorem firmHold {q : ℕ} (hq : 1 ≤ q) {row : Bool} {M : ℕ} (hM : 5 ≤ M) (n : ℕ) (x : F) (s : ℕ → ZMod 8) (h : LS row n x s)
    (hx : ‖x‖ ≤ 1) (hs : Sup M s) (f : Firm M s) : Hold q (1/16) (c0 q) x := by
  induction n generalizing x s with
  | zero => obtain ⟨k,hk⟩ := f.some; exact direct hq h (by omega) hx k hk
  | succ n ih =>
    by_cases hn : n+1 ≤ 13
    · obtain ⟨k,hk⟩ := f.some; exact direct hq h hn hx k hk
    · exact holdAll (c0pos q) fun e _ g _ => ih _ _ (h.step (by omega) hx e g) ((concrete _ _ _ _).trans hx)
        (jactSup q _ M hM s hs) (f.step hs q _)

theorem digitIs (row : Bool) (o d : ℕ) : CutLine.digit row (if row then o else d) (if row then d else o) = d := by
  cases row <;> rfl

theorem lineHold {q : ℕ} (hq : 1 ≤ q) {row : Bool} {M : ℕ} (hM : 5 ≤ M) (n : ℕ) (x : F) (s : ℕ → ZMod 8) (h : LS row n x s)
    (hx : ‖x‖ ≤ 1) (hs : Sup M s) (m : ℕ) (o : 4*s m ≠ 0) (z : ∀ k, m < k → 4*s k = 0) :
    Hold q (1/16) (c0 q/((4*q+2 : ℕ):ℝ)/((4*q+2 : ℕ):ℝ)/((4*q+2 : ℕ):ℝ)) x := by
  have b1 : (1:ℝ) ≤ ((4*q+2 : ℕ):ℝ) := by exact_mod_cast (by omega : 1 ≤ 4*q+2)
  have b0 : (0:ℝ) < ((4*q+2 : ℕ):ℝ) := by linarith
  have cp := c0pos q
  have small : c0 q/((4*q+2 : ℕ):ℝ)/((4*q+2 : ℕ):ℝ)/((4*q+2 : ℕ):ℝ) ≤ c0 q :=
    (div_le_self (by positivity) b1).trans ((div_le_self (by positivity) b1).trans (div_le_self cp.le b1))
  have ok : 2*s m ≠ 0 := fun g => o (by rw [show (4:ZMod 8) = 2*2 by decide,mul_assoc,g,mul_zero])
  induction n generalizing x s m with
  | zero => exact (direct hq h (by omega) hx m ok).weaken small le_rfl
  | succ n ih =>
    by_cases hn : n+1 ≤ 13
    · exact (direct hq h hn hx m ok).weaken small le_rfl
    by_cases odd : 4*sg M s = 0
    swap
    · exact (firmHold hq hM _ x s h hx hs (Or.inl odd)).weaken small le_rfl
    by_cases h4 : 4 ≤ m
    · refine holdAll (by positivity) fun e _ g _ => ?_
      have dn := oddDown q (CutLine.digit row e g) m h4 s o z
      refine ih _ _ (h.step (by omega) hx e g) ((concrete _ _ _ _).trans hx) (jactSup q _ M hM s hs) (m-1) dn.1 dn.2 ?_
      exact fun g => dn.1 (by rw [show (4:ZMod 8) = 2*2 by decide,mul_assoc,g,mul_zero])
    · obtain ⟨w,len,small4,even,val⟩ := halve q M hM s hs m (by omega) o z odd
      match w,len with
      | [d1,d2,d3],_ =>
        have h1 := small4 d1 (by simp); have h2 := small4 d2 (by simp); have h3 := small4 d3 (by simp)
        obtain ⟨n,rfl⟩ : ∃ r, n = r+2 := ⟨n-2,by omega⟩
        refine holdLine row d1 (by omega) (by positivity) fun o1 _ => ?_
        have l1 := h.step (q:=q) (by omega) hx (if row then o1 else d1) (if row then d1 else o1)
        rw [digitIs] at l1
        have n1 := (concrete q (if row then o1 else d1) (if row then d1 else o1) x).trans hx
        refine holdLine row d2 (by omega) (by positivity) fun o2 _ => ?_
        have l2 := l1.step (q:=q) (by omega) n1 (if row then o2 else d2) (if row then d2 else o2)
        rw [digitIs] at l2
        have n2 := (concrete q (if row then o2 else d2) (if row then d2 else o2) _).trans n1
        refine holdLine row d3 (by omega) cp fun o3 _ => ?_
        have l3 := l2.step (q:=q) (by omega) n2 (if row then o3 else d3) (if row then d3 else o3)
        rw [digitIs] at l3
        have n3 := (concrete q (if row then o3 else d3) (if row then d3 else o3) _).trans n2
        exact firmHold hq hM n _ _ l3 n3 (jrunSup q M hM [d1,d2,d3] s hs) (Or.inr ⟨even,val⟩)

/-- `b^(-51)`. -/
def share (q : ℕ) : ℝ := (((4*q+2 : ℕ):ℝ)^51)⁻¹
theorem sharePos (q : ℕ) : 0 < share q := by unfold share; positivity

theorem attained (x : F) (ne : x ≠ 0) : ∃ p, x p ≠ 0 ∧ ‖x p‖ = ‖x‖ := by
  have pos : 0 < ‖x‖ := norm_pos_iff.mpr ne
  have fin : {p | ¬‖x p‖ < ‖x‖/2}.Finite := by
    have := Metric.tendsto_nhds.mp (zero_at_infty x) _ (half_pos pos)
    rw [Filter.cocompact_eq_cofinite,Filter.eventually_cofinite] at this
    simpa only [dist_zero_right] using this
  have some : ∃ p, ¬‖x p‖ < ‖x‖/2 := by
    by_contra! no
    have := (bound x (‖x‖/2) (by positivity)).mpr fun p => (no p).le
    linarith
  obtain ⟨p,hp,top⟩ := Set.exists_max_image _ (fun p => ‖x p‖) fin some
  have hp' : ‖x‖/2 ≤ ‖x p‖ := not_lt.mp hp
  refine ⟨p,norm_pos_iff.mp (by linarith),le_antisymm (coord x p) ?_⟩
  refine (bound x _ (norm_nonneg _)).mpr fun r => ?_
  by_cases g : ‖x r‖ < ‖x‖/2
  · linarith
  · exact top r g

theorem walkScale (q : ℕ) (w : Word) (x : F) (c : K) : walk q (c • x) w = c • walk q x w := by
  rw [← postWalk,map_smul,postWalk]

/-- **Theorem 8.23(a)**, with a loss of `2^3` for every `b = 6, 10, 14, ...`. -/
theorem escape {q : ℕ} (hq : 1 ≤ q) (x : F) (ne : x ≠ 0) : Hold q (‖x‖/16) (share q) x := by
  obtain ⟨p,hp,top⟩ := attained x ne
  have pos : 0 < ‖x‖ := norm_pos_iff.mpr ne
  let y := (x p)⁻¹ • x
  have ny : ‖y‖ ≤ 1 := by rw [norm_smul,norm_inv,top]; exact (inv_mul_cancel₀ pos.ne').le
  have yp : y p = 1 := inv_mul_cancel₀ hp
  have hy : Hold q (1/16) (share q) y := by
    let row : Bool := decide (p.2 < p.1)
    let n := max p.1 p.2
    let k := min p.1 p.2
    have pt : point row n k = p := by
      by_cases g : p.2 < p.1
      · have : row = true := by simp [row,g]
        rw [this]; simp only [point,ite_true]; exact Prod.ext (by simp only [n]; omega) (by simp only [k]; omega)
      · have : row = false := by simp [row,g]
        rw [this]; simp only [point]; exact Prod.ext (by simp only [k]; simp; omega) (by simp only [n]; simp; omega)
    have ed : edge row n k := by
      unfold edge
      by_cases g : p.2 < p.1
      · have : row = true := by simp [row,g]
        rw [this]; simp only [n,k,Bool.toNat_true]; omega
      · have : row = false := by simp [row,g]
        rw [this]; simp only [n,k,Bool.toNat_false]; omega
    choose z hz using fun i => R.exist ((coord y (point row n i)).trans ny)
    classical
    let s : ℕ → ZMod 8 := fun i => if edge row n i then z i else 0
    have ls : LS row n y s := ⟨⟨1,by decide,fun i hi => by
      rw [one_mul]; simp only [s,ite_eq_left hi]; exact hz i⟩,fun i hi => ite_eq_right hi⟩
    have sk : 4*s k ≠ 0 := by
      have e : s k = 1 := by
        simp only [s,ite_eq_left ed]
        refine (hz k).only ?_
        rw [pt,yp]; simpa using R.nat 1
      rw [e]; decide
    have sup : Sup (n+5) s := fun i hi => ite_eq_right (by unfold edge; omega)
    obtain ⟨m,hm,tm⟩ := Finset.exists_max_image ((Finset.range (n+5)).filter fun i => 4*s i ≠ 0) id ⟨k,by
      rw [Finset.mem_filter,Finset.mem_range]; exact ⟨by simp only [n,k]; omega,sk⟩⟩
    rw [Finset.mem_filter] at hm
    have l := lineHold hq (by omega : 5 ≤ n+5) n y s ls ny sup m hm.2 fun i hi => by
      by_contra g
      have : i < n+5 := by
        by_contra far
        exact g (by rw [sup i (by omega),mul_zero])
      have := tm i (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr this,g⟩)
      simp only [id] at this; omega
    refine l.weaken (le_of_eq ?_) le_rfl
    have b0 : ((4*q+2 : ℕ):ℝ) ≠ 0 := by positivity
    unfold share c0
    field_simp
  intro r
  refine (hy r).trans (sumMono r _ _ fun w _ _ => ?_)
  unfold live
  have sc : ‖walk q y w‖ = ‖x‖⁻¹*‖walk q x w‖ := by rw [walkScale,norm_smul,norm_inv,top]
  by_cases g : 1/16 < ‖walk q y w‖
  · rw [ite_eq_left g,ite_eq_left]
    rw [sc,lt_inv_mul_iff₀ pos] at g; linarith
  · rw [ite_eq_right g]; split <;> norm_num
end
end Wide
#print axioms Wide.escape
