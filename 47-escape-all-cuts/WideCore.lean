import WideLock

/-!
# From one large coefficient to a size that stays

If a coefficient with indices at most `m` has at least half the size of the state, then for every
continuation `v` one of the words of `m+11` digit pairs below 3 leaves the state, after `v`, above an
eighth of that coefficient.
-/

open Reach CutNorm
open Six hiding pair digit
namespace Wide
noncomputable section

theorem subF {x y : F} {b : ℝ} (hx : ‖x‖ ≤ b) (hy : ‖y‖ ≤ b) : ‖x-y‖ ≤ b :=
  (bound _ _ ((norm_nonneg _).trans hx)).mpr fun i => subB ((coord x i).trans hx) ((coord y i).trans hy)

def quiet (q : ℕ) (L : F →L[K] F) (δ : ℝ) (n : ℕ) (x : F) :=
  ∀ w : Word, w.length = n → Below 3 w → ‖L (walk q x w)‖ ≤ δ
theorem ddQuiet (q : ℕ) (L : F →L[K] F) (δ : ℝ) (n e f : ℕ) (x : F) (he : e < 3) (hf : f < 3)
    (h : quiet q L δ (n+1) x) : quiet q L δ n (dd q e f x) := by
  intro w hw hb
  have a (e f : ℕ) (he : e < 3) (hf : f < 3) : ‖(L.comp (post q w)) (T q e f x)‖ ≤ δ := by
    rw [ContinuousLinearMap.comp_apply,postWalk]
    exact h ((e,f)::w) (by simp [hw]) (by
      intro d hd
      rcases List.mem_cons.mp hd with rfl|hd
      · exact ⟨he,hf⟩
      · exact hb d hd)
  rw [← postWalk,← ContinuousLinearMap.comp_apply]
  change ‖(L.comp (post q w)) (T q e f x - T q e 0 x - T q 0 f x + T q 0 0 x)‖ ≤ δ
  rw [map_add,map_sub,map_sub]
  exact addBound _ _ _ (subF (subF (a _ _ he hf) (a _ _ he (by decide))) (a _ _ (by decide) hf))
    (a _ _ (by decide) (by decide))
theorem twoF {x : F} {b : ℝ} (h : ‖x‖ ≤ b) : ‖(2:K) • x‖ ≤ b := by
  rw [norm_smul,normTwo]; linarith [norm_nonneg x]
theorem subQuiet (q : ℕ) (L : F →L[K] F) (δ : ℝ) (n : ℕ) (A B : F →L[K] F) (x : F)
    (ha : quiet q L δ n (A x)) (hb : quiet q L δ n (B x)) : quiet q L δ n ((A - (2:K) • B) x) := by
  intro w hw hl
  have a := ha w hw hl; have b := hb w hw hl
  rw [← postWalk] at a b ⊢
  change ‖L (post q w (A x - (2:K) • B x))‖ ≤ δ
  rw [map_sub,map_sub,map_smul,map_smul]
  exact subF a (twoF b)
theorem filterQuiet (q : ℕ) (L : F →L[K] F) (δ : ℝ) (x : F) (h : quiet q L δ 6 x) :
    ‖L (pow q (opX q (opY q x)) 4)‖ ≤ δ := by
  have y : quiet q L δ 5 (opY q x) := subQuiet q L δ 5 _ _ x
    (ddQuiet q L δ 5 1 2 x (by decide) (by decide) h) (ddQuiet q L δ 5 1 1 x (by decide) (by decide) h)
  have z : quiet q L δ 4 (opX q (opY q x)) := subQuiet q L δ 4 _ _ _
    (ddQuiet q L δ 4 2 1 _ (by decide) (by decide) y) (ddQuiet q L δ 4 1 1 _ (by decide) (by decide) y)
  have d (n : ℕ) (u : F) := ddQuiet q L δ n 1 1 u (by decide) (by decide)
  exact (d 0 _ (d 1 _ (d 2 _ (d 3 _ z)))) [] rfl (by simp [Below])

theorem ddNorm (q e f : ℕ) (x : F) : ‖dd q e f x‖ ≤ ‖x‖ :=
  addBound _ _ _ (subF (subF (concrete _ _ _ x) (concrete _ _ _ x)) (concrete _ _ _ x)) (concrete _ _ _ x)
theorem xNorm (q : ℕ) (x : F) : ‖opX q x‖ ≤ ‖x‖ := subF (ddNorm q 2 1 x) (twoF (ddNorm q 1 1 x))
theorem yNorm (q : ℕ) (x : F) : ‖opY q x‖ ≤ ‖x‖ := subF (ddNorm q 1 2 x) (twoF (ddNorm q 1 1 x))
theorem spikeLe : ‖spike‖ ≤ 1 := by
  apply (bound _ _ zero_le_one).mpr
  intro p; rw [spikeAt]; split <;> simp
theorem βNorm (q : ℕ) : ‖β q‖ = 1 := by
  have := oddUnit (n:=4*q+1) (by omega)
  push_cast at this; exact this
theorem walkLin (q : ℕ) (w : Word) (x y : F) (c : K) : walk q (x - c • y) w = walk q x w - c • walk q y w := by
  rw [← postWalk,map_sub,map_smul,postWalk,postWalk]

/-- The word after the filter. -/
abbrev tailWord (q : ℕ) := word (q%8)

theorem future (q : ℕ) (x : F) (h : ‖x‖ ≤ 2*‖x (0,0)‖) (hp : 0 < ‖x (0,0)‖) (v : Word) :
    ‖x (0,0)‖/8 < ‖walk q (pow q (opX q (opY q x)) 4) (tailWord q ++ v)‖ := by
  let c := β q * x (0,0)
  have nc : ‖c‖ = ‖x (0,0)‖ := by rw [norm_mul,βNorm,one_mul]
  have near : ‖pow q (opX q (opY q x)) 4 - c • pow q spike 4‖ ≤ ‖x (0,0)‖/8 := by
    rw [← powSub]
    apply (powHigh q _ (isolate q x) 4).2.trans
    have : ‖opX q (opY q x) - c • spike‖ ≤ 2*‖x (0,0)‖ := subF (((xNorm q _).trans (yNorm q x)).trans h) (by
      rw [norm_smul,nc]
      nlinarith [spikeLe,norm_nonneg spike])
    norm_num [dy]; linarith
  have B := (walkNorm q (tailWord q ++ v) _).trans near
  rw [walkLin] at B
  have big := (lockedFilter q).walk q v |>.big
  rw [← join] at big
  have val : ‖x (0,0)‖/8 < ‖c • walk q (pow q spike 4) (tailWord q ++ v)‖ := by
    rw [norm_smul,nc]
    have := mul_lt_mul_of_pos_left big hp
    norm_num [dy] at this; linarith
  by_contra! bad
  have u := subF bad B
  rw [sub_sub_cancel] at u
  exact absurd u (not_le.mpr val)

theorem corner (q : ℕ) (x : F) (m i j : ℕ) (hi : i ≤ m) (hj : j ≤ m) (h : ‖x‖ ≤ 2*‖x (i,j)‖)
    (hp : 0 < ‖x (i,j)‖) (v : Word) :
    ∃ w : Word, w.length = m+11 ∧ Below 3 w ∧ ‖x (i,j)‖/8 < ‖walk q (walk q x w) v‖ := by
  obtain ⟨u,hu,bu,hw⟩ := witness q x m i j hi hj
  have a := future q (walk q x u) ((walkNorm q u x).trans (h.trans (by linarith))) (hp.trans_le hw) v
  by_contra! bad
  have qq : quiet q (post q (tailWord q ++ v)) (‖x (i,j)‖/8) 6 (walk q x u) := by
    intro w hl hb
    rw [postWalk,join]
    have := bad (u++w++tailWord q) (by simp only [List.length_append,wordLen]; omega) (by
      intro d hd
      rcases List.mem_append.mp hd with hd|hd
      · rcases List.mem_append.mp hd with hd|hd
        · have := bu d hd; exact ⟨by omega,by omega⟩
        · exact hb d hd
      · have := wordBelow _ d hd; exact ⟨by omega,by omega⟩)
    rwa [join,join] at this
  have z := filterQuiet q _ _ _ qq
  rw [postWalk] at z
  linarith
end
end Wide
