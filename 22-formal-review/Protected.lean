import Sharp
import Moving
namespace Reach
open Six

theorem protect (a b : K) (δ : ℝ) (h : ‖a - b‖ ≤ δ) (strong : δ < ‖b‖) :
    ‖a‖ = ‖b‖ := by
  have H := Padic.nonarchimedean (a-b) b
  rw [sub_add_cancel] at H
  have G := Padic.nonarchimedean (b-a) a
  rw [sub_add_cancel,norm_sub_rev] at G
  exact le_antisymm (H.trans (max_le (h.trans strong.le) le_rfl))
    ((le_max_iff.mp G).resolve_left (not_le.mpr (lt_of_le_of_lt h strong)))

-- Uniform error control, including the core and all neighboring lines.
theorem stableArrival (τ : F) (ht : ‖τ‖ ≤ 1) (hz : ∀ y, τ (0,y) = 0)
    (row : Bool) (e f : ℕ → Bool) (z g : ℕ → F) (u v : ℕ → ℕ → K)
    (p t r L : ℕ) (h : tail τ L r) (hn : t+L+r+2 ≤ p)
    (b : ℝ) (hb : 0 ≤ b)
    (size : ∀ a < t, dy r * ‖z a‖ ≤ b)
    (step : ∀ a < t, z (a+1) = T τ ht (e a) (f a) (z a) + g a)
    (model : ∀ a < t, ∀ k, u (a+1) k = action (along row (e a) (f a)) (u a) k + v a k)
    (seed : ∀ k, edge row p k → ‖slice row (z 0) p k - u 0 k‖ ≤ b)
    (force : ∀ a < t, ∀ k, edge row (p-(a+1)) k →
      ‖slice row (g a) (p-(a+1)) k - v a k‖ ≤ b)
    (k : ℕ) (hk : edge row (p-t) k) (strong : b < ‖u t k‖) :
    ‖slice row (z t) (p-t) k‖ = ‖u t k‖ :=
  protect _ _ b (moving τ ht hz row e f z g u v p t r L h hn b hb
    size step model seed force k hk) strong

theorem robustSix (row : Bool) (x : I → K) (s g l : ℕ → K)
    (M b : ℝ) (hb : 0 ≤ b) (hs : supB s M) (hs0 : ∀ i < 2, s i = 0)
    (seed : ∀ i : I, i.val < 6 → x i = s (i.val+2))
    (hg : supB g (2 * max ‖x 6‖ ‖x 7‖))
    (hl : supB l (4 * max ‖x 6‖ ‖x 7‖))
    (sharp : ∀ D, supB s D → ‖x 6‖ ≤ D → ‖x 7‖ ≤ D → M ≤ D)
    (y : I → K) (w : ℕ → K)
    (ey : ∀ i, ‖y i - observed row x i‖ ≤ b)
    (ew : ∀ i, ‖w i - (Q (action true (fun k => Q (action false s) k + g k)) i + l i)‖ ≤ b)
    (gap : 2*b < M) : (∃ i, b < ‖y i‖) ∨ (∃ i, b < ‖w i‖) := by
  by_contra! h
  apply (not_le.mpr gap)
  apply sixLower row x s g l M b hb hs hs0 seed _ hg hl _ sharp
  · intro i
    by_contra! hi
    exact (not_le.mpr hi) ((protect _ _ b (ey i) hi) ▸ h.1 i)
  · intro i
    by_contra! hi
    exact (not_le.mpr hi) ((protect _ _ b (ew i) hi) ▸ h.2 i)
end Reach
