import Horizon
import Lifting
namespace Nine
open Filter
open scoped Topology

theorem noDrift (f : ℕ → ℝ) (low : ℝ) (h : ∀ n, low ≤ f n)
    (c : ℝ) (lim : Tendsto (fun n => f n - f (n+1)) atTop (𝓝 c)) : c ≤ 0 := by
  by_contra! hc
  obtain ⟨N,hN⟩ := eventually_atTop.1 (lim.eventually (lt_mem_nhds (show c/2 < c by linarith)))
  have H (k : ℕ) : f (N+k) + k * (c/2) ≤ f N := by
    induction k with
    | zero => simp
    | succ k ih =>
      have S : c/2 < f (N+k) - f (N+k+1) := hN (N+k) (by omega)
      rw [Nat.cast_succ,← Nat.add_assoc]
      linarith
  obtain ⟨n,hn⟩ := exists_nat_gt ((f N - low)/(c/2))
  have hn' := (div_lt_iff₀ (show 0 < c/2 by linarith)).mp hn
  linarith [H n,h (N+n)]

theorem suffixLimit {d : ℕ} {r : ℕ → List ℕ} (h : validRows d r) (hd : 0 < d)
    (w : ℕ → ℕ → ℝ) (hw : ∀ n, ∑ i ∈ Finset.range 81, w n i = 1)
    (pos : ∀ n i, i < 81 → 0 ≤ w n i)
    (update : ∀ n, mean (w n) (pulled r) = d * mean (w (n+1)) liftP)
    (hit : ℕ → ℝ) (area prob : ℝ) (hp : 0 < prob) (len : ℕ)
    (lim : Tendsto hit atTop (𝓝 area))
    (lower : ∀ n, hit n ≤ mean (w n) signal)
    (upper : ∀ n, prob * (mean (w n) signal - hit n) ≤ hit (n+len) - hit n) :
    area = 256111 / 1514376 := by
  have U := lim.add ((((tendsto_add_atTop_iff_nat len).mpr lim).sub lim).div_const prob)
  rw [sub_self,zero_div,add_zero] at U
  have V : Tendsto (fun n => mean (w n) signal) atTop (𝓝 area) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le lim U lower ?_
    intro n
    exact sub_le_iff_le_add'.mp ((le_div_iff₀ hp).mpr (by rw [mul_comm]; exact upper n))
  let f := fun n => mean (w n) liftP
  let c := 7571880 * area - 1280555
  have D : Tendsto (fun n => f n - f (n+1)) atTop (𝓝 c) := by
    apply ((V.const_mul 7571880).sub_const 1280555).congr'
    apply Eventually.of_forall
    intro n
    have E := weighted h (w n) (hw n)
    rw [update] at E
    dsimp [f]
    apply mul_left_cancel₀ (show (d:ℝ) ≠ 0 by positivity)
    linarith
  have neg : Tendsto (fun n => -f n - -f (n+1)) atTop (𝓝 (-c)) := by
    simpa only [neg_sub_neg,neg_sub] using D.neg
  have H := noDrift f 0 (fun n => (cap _ (hw n) (pos n)).1) c D
  have G := noDrift (fun n => -f n) (-27610188)
    (fun n => neg_le_neg (cap _ (hw n) (pos n)).2) (-c) neg
  unfold c at H G
  linarith
end Nine

namespace Lifting
open Filter
open scoped Topology

theorem fullMeasure (hit : ℕ → ℝ) (area q : ℝ) (hq : 0 < q)
    (cap : ∀ n, hit n ≤ 1) (lim : Tendsto hit atTop (𝓝 area))
    (step : ℕ) (trial : ∀ n, q * (1-hit n) ≤ hit (n+step)-hit n) : area = 1 := by
  have a := le_of_tendsto lim (Eventually.of_forall cap)
  have b : q * (1-area) ≤ area-area :=
    le_of_tendsto_of_tendsto ((lim.const_sub 1).const_mul q)
      (((tendsto_add_atTop_iff_nat step).mpr lim).sub lim) (Eventually.of_forall trial)
  by_contra ne
  have := mul_pos hq (sub_pos.mpr (lt_of_le_of_ne a ne))
  linarith
end Lifting
