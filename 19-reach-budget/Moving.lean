import Projection
open Six
namespace Reach
noncomputable section

theorem combine (x y z : K) (b : ℝ) (h : ‖x-y‖ ≤ b) (g : ‖y-z‖ ≤ b) :
    ‖x-z‖ ≤ b := by
  simpa using (Padic.nonarchimedean (x-y) (y-z)).trans (max_le h g)

theorem moving (τ : F) (ht : ‖τ‖ ≤ 1) (hz : ∀ y, τ (0,y) = 0)
    (row : Bool) (e f : ℕ → Bool) (z g : ℕ → F) (u v : ℕ → ℕ → K)
    (p t r L : ℕ) (h : tail τ L r) (hn : t+L+r+2 ≤ p)
    (b : ℝ) (hb : 0 ≤ b)
    (size : ∀ a < t, dy r * ‖z a‖ ≤ b)
    (step : ∀ a < t, z (a+1) = T τ ht (e a) (f a) (z a) + g a)
    (model : ∀ a < t, ∀ k, u (a+1) k = action (along row (e a) (f a)) (u a) k + v a k)
    (seed : ∀ k, edge row p k → ‖slice row (z 0) p k - u 0 k‖ ≤ b)
    (force : ∀ a < t, ∀ k, edge row (p-(a+1)) k →
      ‖slice row (g a) (p-(a+1)) k - v a k‖ ≤ b) :
    ∀ k, edge row (p-t) k → ‖slice row (z t) (p-t) k - u t k‖ ≤ b := by
  induction t with
  | zero => exact seed
  | succ t ih =>
    have prev := ih (by omega) (fun a ha => size a (by omega))
      (fun a ha => step a (by omega)) (fun a ha => model a (by omega))
      (fun a ha => force a (by omega))
    intro k hk
    let n := p-(t+1)
    have hn' : p-t = n+1 := by unfold n; omega
    rw [hn'] at prev
    have proj := (projected τ ht hz row (e t) (f t) (z t) n k r L h (by unfold n; omega)).trans
      (size t (by omega))
    have H := combine _ _ _ _ proj
      (propagate row _ _ (u t) n k hk b hb prev)
    rw [step t (by omega), model t (by omega)]
    change ‖slice row (T τ ht (e t) (f t) (z t)) n k + slice row (g t) n k -
      (_ + _)‖ ≤ b
    rw [add_sub_add_comm]
    exact (Padic.nonarchimedean _ _).trans (max_le H (force t (by omega) k hk))

theorem separate (τ : F) (ht : ‖τ‖ ≤ 1) (e f : Bool) (x fast : F) :
    T τ ht e f x - (tensor (J e) (J f)).op fast =
      T τ ht e f (x-fast) + ((tensor (P e) (P f)).op fast +
      (convolution τ ht).op ((tensor (J e) (P f)).op fast)) := by
  rw [map_sub]
  have eq : T τ ht e f fast = (tensor (J e) (J f)).op fast +
      ((tensor (P e) (P f)).op fast +
      (convolution τ ht).op ((tensor (J e) (P f)).op fast)) := add_assoc _ _ _
  rw [eq, ← sub_sub, sub_add_cancel]

end
end Reach
