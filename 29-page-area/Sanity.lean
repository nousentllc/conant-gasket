import Area
import ConantGasket.Exists
open Conant MeasureTheory Filter
open scoped Topology ENNReal
namespace Share

-- Guards on the definition of `region`, from theorems proved separately.
-- The region is never empty, so the limit is not a statement about nothing.
theorem positive (k : ℕ) : 0 < volume (region k) := by
  obtain ⟨t,x,y,hx,hy,b⟩ := exists_bubble (b:=2) (m:=2^(k+1)) le_rfl (by positivity)
    (fun l _ h => by
      have := (Nat.Prime.dvd_of_dvd_pow (by assumption) h)
      exact this)
  apply lt_of_lt_of_le _ (measure_mono (show square t x y ⊆ region k from
    fun _ h => ⟨t,x,y,hx,hy,b,h⟩))
  rw [squareArea]
  exact ENNReal.ofReal_pos.mpr (by positivity)

-- The same region reproduces the exact share proved in `Eight.lean`.
theorem whiteCount (k t : ℕ) : ((Ink.squares k t).card : ℝ)/4^t =
    whiteShare 2 (Conant.blank (ZMod (2^(k+1)))) 0 0 t := by
  classical
  have c := Finset.card_filter_add_card_filter_not (s := Finset.range (2^t) ×ˢ Finset.range (2^t))
    (fun g : ℕ × ℕ => Bubble 2 (levels 2 (Conant.blank (ZMod (2^(k+1)))) t) g.1 g.2)
  have a : (Ink.squares k t).card + (crossedCells 2
      (Conant.blank (ZMod (2^(k+1)))) 0 0 t).card = 2^t*2^t := by
    rw [Finset.card_product,Finset.card_range] at c
    rw [← c,Ink.squares,crossedCells,bad]
    simp only [mul_zero,zero_add]
  have r : ((Ink.squares k t).card : ℝ) + (crossedCells 2
      (Conant.blank (ZMod (2^(k+1)))) 0 0 t).card = (2^t)^2 := by
    rw [sq]; exact_mod_cast a
  have q : (4:ℝ)^t = (2^t)^2 := by rw [← pow_mul,mul_comm,pow_mul]; norm_num
  rw [whiteShare,q,Nat.cast_ofNat,eq_sub_iff_add_eq,← add_div,r,div_self (by positivity)]

theorem eightColours : (volume (region 2)).toReal = 17/40 := by
  have h := Ink.area 2
  simp only [whiteCount] at h
  rw [areaLaw]
  exact tendsto_nhds_unique h Eight.seventeen_fortieths
end Share
