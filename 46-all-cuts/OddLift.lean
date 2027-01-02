import CutPrice
namespace OddLift
/- A common length is useful: it supplies a uniform time at which two
   copies of the chain can meet, avoiding separate period estimates. -/

theorem squareBit {a d n : ℕ} (h : a ≡ 1+d [MOD 2*n]) (hd : 4*n ∣ d^2) :
    a*a ≡ 1+2*d [MOD 4*n] := by
  obtain ⟨t,ht⟩ := h.symm.dvd
  obtain ⟨s,hs⟩ := hd
  push_cast at ht
  have ha : (a:ℤ) = 1 + d + 2*n*t := by linarith
  have hs' : (d:ℤ)^2 = 4*n*s := by exact_mod_cast hs
  apply Nat.modEq_iff_dvd.mpr
  refine ⟨-(s+(1+d)*t+n*t^2),?_⟩
  push_cast
  rw [ha]
  linear_combination -hs'

theorem highBit {u v n : ℕ} (h : u ≡ v [MOD n]) (hv : Odd v) (hn : Even n) :
    u ≡ v [MOD 2*n] ∨ u*(1+n) ≡ v [MOD 2*n] := by
  obtain ⟨s,hs⟩ := h.symm.dvd
  obtain ⟨t,ht⟩ := hv
  have he : (u:ℤ) = v+n*s := by linarith
  have ev : (v:ℤ) = 2*t+1 := by exact_mod_cast ht
  rcases Int.even_or_odd s with ⟨k,hk⟩|⟨k,hk⟩
  · left; apply Nat.modEq_iff_dvd.mpr
    refine ⟨-k,?_⟩
    push_cast; rw [he,hk]; ring
  · obtain ⟨z,hz⟩ := hn
    right; apply Nat.modEq_iff_dvd.mpr
    refine ⟨-(k+1+t+z*s),?_⟩
    push_cast; rw [he,hk,ev,hz]; push_cast; ring

def Covers (R : ℕ → ℕ → Prop) (l m : ℕ) :=
  ∀ t : ℕ, Odd t → ∃ a, R l a ∧ a ≡ t [MOD m]

theorem doublePrecision {R : ℕ → ℕ → Prop}
    (cat : ∀ {l m a b}, R l a → R m b → R (l+m) (a*b))
    {l n : ℕ} (hn : 4 ∣ n) (h : Covers R l (2*n)) :
    Covers R (l+(l+l)) (4*n) := by
  obtain ⟨m,rfl⟩ := hn
  obtain ⟨a,ha,ea⟩ := h 1 (by decide)
  obtain ⟨b,hb,eb⟩ := h (1+4*m) ⟨2*m,by omega⟩
  have A : a*a ≡ 1 [MOD 4*(4*m)] :=
    squareBit (d:=0) ea (by simp)
  have B := squareBit eb (show 4*(4*m) ∣ (4*m)^2 from ⟨m,by ring⟩)
  intro t ht
  obtain ⟨u,hu,eu⟩ := h t ht
  rcases highBit eu ht (by exact ⟨4*m,by omega⟩) with e|e
  · refine ⟨_,cat hu (cat ha ha),?_⟩
    apply (A.mul_left u).trans
    rw [mul_one,show 4*(4*m) = 2*(2*(4*m)) by ring]
    exact e
  · refine ⟨_,cat hu (cat hb hb),?_⟩
    apply (B.mul_left u).trans
    rw [show 4*(4*m) = 2*(2*(4*m)) by ring]
    exact e

theorem everyPower {R : ℕ → ℕ → Prop}
    (cat : ∀ {l m a b}, R l a → R m b → R (l+m) (a*b))
    {l : ℕ} (base : Covers R l 8) (r : ℕ) :
    Covers R (l*3^r) (2^(r+3)) := by
  induction r with
  | zero => simpa using base
  | succ r ih =>
    have hm : 4 ∣ 2^(r+2) := Nat.pow_dvd_pow 2 (show 2 ≤ r+2 by omega)
    rw [show 2^(r+3) = 2*2^(r+2) by rw [pow_succ']] at ih
    have u := doublePrecision cat hm ih
    rw [show l*3^r + (l*3^r+l*3^r) = l*3^(r+1) by ring,
      show 4*2^(r+2) = 2^(r+1+3) by ring] at u
    exact u

theorem complete {R : ℕ → ℕ → Prop}
    (cat : ∀ {l m a b}, R l a → R m b → R (l+m) (a*b))
    {l : ℕ} (base : Covers R l 8) (r : ℕ) : Covers R (l*3^r) (2^r) := by
  intro t ht
  obtain ⟨a,ha,eq⟩ := everyPower cat base r t ht
  exact ⟨a,ha,eq.of_dvd (Nat.pow_dvd_pow _ (by omega))⟩
end OddLift
