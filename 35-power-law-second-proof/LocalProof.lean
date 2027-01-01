import Octet
import Width
import Restart
import Power
open Six Reach ReachBudget Mult Escape Ink Page Ladder Fast FloorBound FixedTrial MeasureTheory
-- The six local facts of Uriel's LocalData, for the pages of the gasket.
namespace Local
noncomputable section
set_option maxRecDepth 4096

abbrev page (u : Address) : F := walk Page.blank u

theorem alive (u : Address) : 0 < ‖page u‖ := (dypos _).trans_le (ground u)

theorem peak (u : Address) :
    ∃ a, rad a ≤ 6*(u.length+1)+3 ∧ ‖page u a‖ = ‖page u‖ := by
  obtain ⟨a,ha,t⟩ := chooseTop (6*(u.length+1)+3) (page u)
  refine ⟨a,ha,le_antisymm (coord _ _) ?_⟩
  have p := alive u
  have b : ‖page u‖ ≤ max ‖page u a‖ (‖page u‖/2) := by
    refine (bound _ _ (le_max_of_le_left (norm_nonneg _))).mpr fun g => ?_
    by_cases h : rad g ≤ 6*(u.length+1)+3
    · exact (t g h).trans (le_max_left _ _)
    · refine le_trans ?_ (le_max_right _ _)
      have w := wide u g
      obtain ⟨d,hd⟩ : ∃ d, out g = 6*(u.length+1)+1+d := ⟨out g-(6*(u.length+1)+1),by unfold out; omega⟩
      rw [hd,pow_add,pow_add,pow_one] at w
      have q : (0:ℝ) < 2^(6*(u.length+1)) := by positivity
      have one : (1:ℝ) ≤ 2^d := one_le_pow₀ (by norm_num)
      have z : ‖page u g‖*2*2^d ≤ ‖page u‖ := by
        refine le_of_mul_le_mul_left ?_ q
        calc _ = ‖page u g‖*(2^(6*(u.length+1))*2*2^d) := by ring
          _ ≤ _ := w
      have n : 0 ≤ ‖page u g‖*2 := by positivity
      linarith [le_mul_of_one_le_right n one]
  rcases le_max_iff.mp b with h|h
  · exact h
  · linarith

theorem power2 {y : K} (h : ‖y‖ ≤ 1) (z : y ≠ 0) : ∃ n : ℕ, ‖y‖ = dy n := by
  have e := Padic.norm_eq_zpow_neg_valuation z
  have v : 0 ≤ y.valuation := by
    by_contra! c
    rw [e] at h
    have := one_lt_zpow₀ (show (1:ℝ) < ((2:ℕ):ℝ) by norm_num) (show 0 < -y.valuation by omega)
    linarith
  obtain ⟨n,hn⟩ := Int.eq_ofNat_of_zero_le v
  refine ⟨n,?_⟩
  rw [e,hn,dy,zpow_neg]
  simp

theorem blankOne : ‖Page.blank‖ ≤ 1 := by
  refine (bound _ _ zero_le_one).mpr fun g => ?_
  change ‖Page.init g + tau g‖ ≤ 1
  refine (Padic.nonarchimedean _ _).trans (max_le ?_ ((coord _ _).trans unit))
  unfold Page.init; split <;> simp

theorem level (u : Address) : ∃ n : ℕ, ‖page u‖ = dy n := by
  obtain ⟨a,_,h⟩ := peak u
  have z : page u a ≠ 0 := by
    intro e; rw [e,norm_zero] at h; linarith [alive u]
  rw [← h]
  exact power2 ((coord _ _).trans ((walkNorm _ _).trans blankOne)) z

def vOf (u : Address) : ℕ := (level u).choose
theorem vEq (u : Address) : ‖page u‖ = dy (vOf u) := (level u).choose_spec

def holds (u : Address) (t : ℕ) := ∀ g, ‖page u g‖ * 2^out g ≤ 2^t * ‖page u‖
theorem someS (u : Address) : ∃ t, holds u t := ⟨_,wide u⟩
open Classical in
def sOf (u : Address) : ℕ := Nat.find (someS u)
theorem sHolds (u : Address) : holds u (sOf u) := by classical exact Nat.find_spec (someS u)
theorem sLeast {u : Address} {t : ℕ} (h : holds u t) : sOf u ≤ t := by
  classical exact Nat.find_min' (someS u) h

theorem dyLe {a b : ℕ} : dy a ≤ dy b ↔ b ≤ a := by
  unfold dy
  exact pow_le_pow_iff_right_of_lt_one₀ (by norm_num) (by norm_num)
theorem dyUp (a b : ℕ) (h : a ≤ b) : dy a = 2^(b-a) * dy b := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
  have e : (2:ℝ)^d * (1/2)^d = 1 := by rw [← mul_pow]; norm_num
  rw [Nat.add_sub_cancel_left]; unfold dy
  rw [pow_add,mul_left_comm,e,mul_one]

theorem child (u : Address) (d : Digit) : page (u++[d]) = T tau unit d.1 d.2 (page u) := by
  change walk _ _ = _
  rw [Escape.join]; rfl

theorem vUp (u w : Address) : vOf u ≤ vOf (u++w) := by
  rw [← dyLe,← vEq,← vEq]
  change ‖walk _ _‖ ≤ _
  rw [Escape.join]; exact walkNorm _ _

theorem sNear (u : Address) : near (page u) (2^(sOf u-1) * ‖page u‖) := by
  intro h
  have a := sHolds u h
  have one : (1:ℝ) ≤ 2^(sOf u-1) := one_le_pow₀ (by norm_num)
  rcases Nat.eq_zero_or_pos (out h) with o|o
  · rw [o,Nat.zero_sub,pow_zero,mul_one]
    exact (coord _ _).trans (le_mul_of_one_le_left (norm_nonneg _) one)
  rcases Nat.eq_zero_or_pos (sOf u) with s|s
  · rw [s] at a ⊢
    exact (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) (by omega)) (norm_nonneg _)).trans a
  · obtain ⟨p,hp⟩ : ∃ p, out h = p+1 := ⟨out h-1,by omega⟩
    obtain ⟨q,hq⟩ : ∃ q, sOf u = q+1 := ⟨sOf u-1,by omega⟩
    rw [hp,hq,pow_succ,pow_succ] at a
    rw [hp,hq,Nat.add_sub_cancel,Nat.add_sub_cancel]
    linarith

theorem sStep (u : Address) (d : Digit) :
    sOf (u++[d]) ≤ (sOf u-1) + (vOf (u++[d])-vOf u) := by
  apply sLeast
  intro g
  have h := drift (sNear u) d.1 d.2 g
  rw [← child,vEq u,dyUp _ _ (vUp u [d]),← mul_assoc,← pow_add] at h
  rw [vEq (u++[d])]
  exact h

theorem budget (u : Address) : ∃ a, topAt 26 (page u) a ∧
    64 * dy (vOf u + 15*(u.length+1)) ≤ max ‖page u a‖ (cap 26 (page u)) := by
  obtain ⟨a,t⟩ := chooseTop 26 (page u)
  refine ⟨a,t,?_⟩
  obtain ⟨⟨i,j⟩,hg,eq⟩ := peak u
  have p6 : (64:ℝ) = 2^6 := by norm_num
  by_cases r : rad (i,j) ≤ 26
  · refine le_trans ?_ ((t.2 _ r).trans (le_max_left _ _))
    rw [eq,vEq,dyUp (vOf u) (vOf u+15*(u.length+1)) (by omega),p6]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) (by omega)) (dypos _).le
  · refine le_trans ?_ (le_max_right _ _)
    obtain ⟨c0,c⟩ := least 26 (page u)
    have env : ‖page u (i,j)‖ ≤ 2^rad (i,j) * cap 26 (page u) := by
      change ¬max i j ≤ 26 at r
      rcases le_or_gt i j with h|h
      · have c := c false j (by omega)
        rw [rad,max_eq_right (show (i,j).1 ≤ (i,j).2 from h)]
        exact edgeBound (slice false (page u) j) j i _ c0 c.1 (c.2 i (by simpa [edge]))
      · have c := c true i (by omega)
        rw [rad,max_eq_left (show (i,j).2 ≤ (i,j).1 from h.le)]
        exact edgeBound (slice true (page u) i) i j _ c0 c.1 (c.2 j (by simp [edge]; omega))
    rw [eq,vEq,dyUp (vOf u) (vOf u+15*(u.length+1)) (by omega)] at env
    have up : (2:ℝ)^rad (i,j) * cap 26 (page u) ≤ 2^(6*(u.length+1)+3) * cap 26 (page u) :=
      mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) hg) c0
    have big : (2:ℝ)^(6*(u.length+1)+3) * 64 ≤ 2^(vOf u+15*(u.length+1)-vOf u) := by
      rw [p6,← pow_add]; exact pow_le_pow_right₀ (by norm_num) (by omega)
    refine le_of_mul_le_mul_left ?_ (show (0:ℝ) < 2^(6*(u.length+1)+3) by positivity)
    rw [← mul_assoc]
    exact (mul_le_mul_of_nonneg_right big (dypos _).le).trans (env.trans up)

theorem escape (u : Address) (k : ℕ) (s0 : sOf u = 0) (vk : vOf u ≤ k) (l : Live (B k) u) :
    ∃ w : Word 8, vOf u < vOf (u ++ List.ofFn w) := by
  have two : (2:K) ≠ 0 := by norm_num
  let c : K := (2^vOf u)⁻¹
  let z : F := c • page u
  have cn : ‖c‖ * dy (vOf u) = 1 := by
    unfold c dy
    rw [norm_inv,norm_pow,normTwo]
    exact inv_mul_cancel₀ (by positivity)
  have co (g : Grid) : ‖z g‖ = ‖c‖ * ‖page u g‖ := by
    change ‖c * page u g‖ = _; rw [norm_mul]
  have H : box1 z := by
    intro g
    have h := sHolds u g
    rw [s0,pow_zero,one_mul,vEq] at h
    rw [co,mul_assoc,← cn]
    exact mul_le_mul_of_nonneg_left h (norm_nonneg _)
  have back (w : Address) : ‖walk z w‖ = ‖c‖ * ‖page (u++w)‖ := by
    change _ = _ * ‖walk _ _‖
    rw [Escape.join,walkScale,norm_smul]
  have half : ‖c‖ * dy (vOf u+1) = 1/2 := by
    unfold dy; rw [pow_succ,← mul_assoc]
    change ‖c‖ * dy (vOf u) * _ = _
    rw [cn,one_mul]
  have cp : 0 < ‖c‖ := by
    by_contra! h
    have := mul_nonpos_of_nonpos_of_nonneg h (dypos (vOf u)).le
    linarith
  by_cases par0 : dotProduct par (bit z) = 0
  · have e := even H par0
    rw [back,← half,vEq] at e
    have e := dyLe.mp (le_of_mul_le_mul_left e cp)
    have q : List.ofFn (n:=8) (fun i => octet.get i) = octet := rfl
    exact ⟨fun i => octet.get i,lt_of_lt_of_eq e (congrArg (fun a => vOf (u++a)) q.symm)⟩
  · exfalso
    obtain ⟨w,hw,hu⟩ := l
    rw [Formal.events] at hw
    obtain ⟨t,ht⟩ := Set.mem_iUnion.mp hw
    have mono := increasing (k+1) (le_max_left t u.length) ht
    change ‖orbit w _‖ ≤ _ at mono
    rw [wordState] at mono
    obtain ⟨r,hr⟩ := nest w (le_max_right t u.length)
    rw [(cellEq _ _).mp hu] at hr
    rw [← hr] at mono
    have o := oddLock H par0 r
    rw [back,← half] at o
    have o := lt_of_mul_lt_mul_left o cp.le
    have q : dy (k+1) ≤ dy (vOf u+1) := dyLe.mpr (by omega)
    exact absurd (mono.trans q) (not_le.mpr o)

theorem localData : LocalData vOf sOf where
  value := vEq
  depth u := by
    have h := ground u
    rw [show ‖walk Page.blank u‖ = dy (vOf u) from vEq u] at h
    have := dyLe.mp h
    nlinarith
  width u := sLeast (wide u)
  budget := budget
  step u d := ⟨vUp u [d],sStep u d⟩
  escape := escape

-- Unconditional: the area of the 2^(k+1)-colour bubbles falls like a power of k.
theorem bubblePower (k : ℕ) (hk : 17 ≤ k) :
    (volume (Share.region k)).toReal ≤ factor⁻¹ * ((k:ℝ)/17)^(-FixedTrial.delta) :=
  FixedTrial.power localData k hk

-- The exponent is explicit. It is far from sharp.
theorem exponent : 7.5*10^(-42:ℤ) ≤ FixedTrial.delta := by
  have a : Real.log ratio ≤ 38.9 := by
    have l : Real.log ratio ≤ Real.log (2^56) :=
      Real.log_le_log (lt_trans zero_lt_one ratioGt) (by norm_num [FixedTrial.ratio,A])
    rw [Real.log_pow] at l
    have t := Real.log_two_lt_d9
    push_cast at l
    linarith
  have b : 2.938*10^(-40:ℤ) ≤ -Real.log factor := by
    have t := Real.log_le_sub_one_of_pos factorPos
    have f : factor - 1 = -(1/(10*4^64)) := by norm_num [factor,saving]
    rw [f] at t
    have n : (2.938*10^(-40:ℤ):ℝ) ≤ 1/(10*4^64) := by norm_num
    linarith
  unfold FixedTrial.delta
  rw [le_div_iff₀ (Real.log_pos ratioGt)]
  refine le_trans (mul_le_mul_of_nonneg_left a (by positivity)) (le_trans ?_ b)
  norm_num

-- One line for all colour numbers 2^(k+1) with k ≥ 1.
theorem everyColour (k : ℕ) (h1 : 1 ≤ k) :
    (volume (Share.region k)).toReal ≤ 2 * ((k:ℝ)/17)^(-FixedTrial.delta) := by
  have f2 : factor⁻¹ ≤ 2 := by
    rw [inv_le_comm₀ factorPos (by norm_num)]
    norm_num [factor,saving]
  have x0 : (0:ℝ) < (k:ℝ)/17 := by positivity
  by_cases h : 17 ≤ k
  · exact (bubblePower k h).trans (mul_le_mul_of_nonneg_right f2 (Real.rpow_nonneg x0.le _))
  · have x1 : (k:ℝ)/17 ≤ 1 := by
      rw [div_le_one (by norm_num)]; exact_mod_cast (by omega : k ≤ 17)
    have p : 1 ≤ ((k:ℝ)/17)^(-FixedTrial.delta) :=
      Real.one_le_rpow_of_pos_of_le_one_of_nonpos x0 x1 (neg_nonpos.mpr deltaPos.le)
    have v : (volume (Share.region k)).toReal ≤ 1 := by
      refine (ENNReal.toReal_mono (by rw [Share.squareArea]; exact ENNReal.ofReal_ne_top)
        (measure_mono (Share.onPage k))).trans ?_
      rw [Share.squareArea]
      norm_num
    linarith

-- The same for closed squares, grid lines included.
theorem everyClosed (k : ℕ) (h1 : 1 ≤ k) :
    (volume (Share.closedRegion k)).toReal ≤ 2 * ((k:ℝ)/17)^(-FixedTrial.delta) := by
  rw [Share.closedArea]; exact everyColour k h1
end
end Local
#print axioms Local.localData
#print axioms Local.bubblePower
#print axioms Local.exponent
#print axioms Local.everyColour
#print axioms Local.everyClosed
