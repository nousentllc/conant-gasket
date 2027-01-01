import R19Half
import TauData
open Six Reach ReachBudget Mult Formal Cal
namespace Val
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 8192

/-- `x` is the integer `n` divided by `2^E`. -/
def Is (x : K) (n : ℤ) := x * 2^E = (n : K)
theorem two : (2:K) ≠ 0 := by norm_num
theorem big (n : ℕ) : (2:K)^n ≠ 0 := pow_ne_zero _ two

theorem root2 (n : ℕ) : root (n+2) = -(D n fun i j => root (i+1) * root (j+1)) / 2 := by
  rw [rootEq]; rfl
theorem eps2 (n : ℕ) : Mult.eps (n+2) = -(D n fun i j => Mult.eps (i+1) * root (j+1)) := by
  rw [epsEq]; rfl

theorem castTotal (f : ℕ → ℤ) (n : ℕ) : ((total f n : ℤ) : K) = ∑ i ∈ Finset.range n, (f i : K) := by
  rw [totalEq,Int.cast_sum]

theorem rootCheck : ∀ n : Fin 10, rootZ (n.val+2) * 2 * 2^E =
    - total (fun i => rootZ (i+1) * rootZ (n.val-i+1)) (n.val+1) := by decide +kernel
theorem rootIs (n : ℕ) (h : n < 12) : Is (root n) (rootZ n) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    match n with
    | 0 => unfold Is; rw [Cal.r0]; simp [show rootZ 0 = 0 by decide +kernel]
    | 1 =>
      unfold Is; rw [Cal.r1, show rootZ 1 = 2^109 by decide +kernel]
      push_cast; unfold E; norm_num
    | n+2 =>
      have c := congrArg (Int.cast : ℤ → K) (rootCheck ⟨n,by omega⟩)
      simp only [Int.cast_mul,Int.cast_neg,castTotal,Int.cast_pow,Int.cast_ofNat] at c
      have s : ∑ i ∈ Finset.range (n+1), ((rootZ (i+1):ℤ):K) * ((rootZ (n-i+1):ℤ):K) =
          (D n fun i j => root (i+1) * root (j+1)) * 2^E * 2^E := by
        unfold D; rw [Finset.sum_mul,Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro i hi
        have := Finset.mem_range.mp hi
        rw [← ih (i+1) (by omega) (by omega),← ih (n-i+1) (by omega) (by omega)]
        ring
      rw [s] at c
      unfold Is
      rw [root2]
      apply mul_right_cancel₀ (big E)
      apply mul_right_cancel₀ two
      linear_combination -c

theorem epsCheck : ∀ n : Fin 10, epsZ (n.val+2) * 2^E =
    - total (fun i => epsZ (i+1) * rootZ (n.val-i+1)) (n.val+1) := by decide +kernel
theorem epsIs (n : ℕ) (h : n < 12) : Is (Mult.eps n) (epsZ n) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    match n with
    | 0 => unfold Is; rw [Cal.e0]; simp [show epsZ 0 = 0 by decide +kernel]
    | 1 =>
      unfold Is; rw [Cal.e1, show epsZ 1 = 2^110 by decide +kernel]
      push_cast; unfold E; norm_num
    | n+2 =>
      have c := congrArg (Int.cast : ℤ → K) (epsCheck ⟨n,by omega⟩)
      simp only [Int.cast_mul,Int.cast_neg,castTotal,Int.cast_pow,Int.cast_ofNat] at c
      have s : ∑ i ∈ Finset.range (n+1), ((epsZ (i+1):ℤ):K) * ((rootZ (n-i+1):ℤ):K) =
          (D n fun i j => Mult.eps (i+1) * root (j+1)) * 2^E * 2^E := by
        unfold D; rw [Finset.sum_mul,Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro i hi
        have := Finset.mem_range.mp hi
        rw [← ih (i+1) (by omega) (by omega),← rootIs (n-i+1) (by omega)]
        ring
      rw [s] at c
      unfold Is
      rw [eps2]
      apply mul_right_cancel₀ (big E)
      linear_combination -c

theorem hCheck0 : ∀ k : Fin 12, hZ 0 k.val = if k.val = 0 then 2^E else 0 := by decide +kernel
theorem hCheck : ∀ i : Fin 11, ∀ k : Fin 12, hZ (i.val+1) k.val * 2^E =
    total (fun a => rootZ a * hZ i.val (k.val-a)) (k.val+1) := by decide +kernel
theorem hIs (i k : ℕ) (hi : i < 12) (hk : k < 12) : Is (H i k) (hZ i k) := by
  induction i generalizing k with
  | zero =>
    unfold Is; rw [hCheck0 ⟨k,hk⟩,H]; split <;> simp
  | succ i ih =>
    have c := congrArg (Int.cast : ℤ → K) (hCheck ⟨i,by omega⟩ ⟨k,hk⟩)
    simp only [Int.cast_mul,castTotal,Int.cast_pow,Int.cast_ofNat] at c
    have s : ∑ a ∈ Finset.range (k+1), ((rootZ a:ℤ):K) * ((hZ i (k-a):ℤ):K) = H (i+1) k * 2^E * 2^E := by
      rw [H]; unfold D; rw [Finset.sum_mul,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro a ha
      have := Finset.mem_range.mp ha
      rw [← rootIs a (by omega),← ih (k-a) (by omega) (by omega)]
      ring
    rw [s] at c
    unfold Is
    exact (mul_right_cancel₀ (big E) c).symm

/-- the half-step equation, coefficient by coefficient -/
theorem halfStep (a b : ℕ) : coeff (a,b) = (if b = 0 then Mult.eps a else 0) -
    ∑ i ∈ Finset.range (a+1), Mult.eps i * ∑ q ∈ Finset.range (a-i+1) ×ˢ Finset.range (b+1),
      coeff q * Sprint.halfMap coeff (a-i-q.1,b-q.2) := by
  have z : Sprint.defect coeff = 0 := by
    funext p; exact Sprint.vanishDefect (p.1+p.2+1) p (by omega)
  have h := congrFun z (a,b)
  unfold Sprint.defect at h
  rw [Pi.add_apply,Pi.sub_apply,Pi.zero_apply] at h
  have e : Formal.prod (ax Formal.eps) (Formal.prod coeff (Sprint.halfMap coeff)) (a,b) =
      ∑ i ∈ Finset.range (a+1), Mult.eps i * ∑ q ∈ Finset.range (a-i+1) ×ˢ Finset.range (b+1),
        coeff q * Sprint.halfMap coeff (a-i-q.1,b-q.2) := by
    change ∑ i ∈ Finset.range (a+1) ×ˢ Finset.range (b+1), ax Formal.eps i *
      Formal.prod coeff (Sprint.halfMap coeff) ((a,b)-i) = _
    rw [Finset.sum_product]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_eq_single 0]
    · simp [ax,Formal.eps]; exact Or.inl rfl
    · intro j _ hj; simp [ax,hj]
    · simp
  rw [e] at h
  have f : ax Formal.eps (a,b) = if b = 0 then Mult.eps a else 0 := by simp [ax,Formal.eps]
  rw [f] at h
  linear_combination h

theorem halfAt (i j : ℕ) : Sprint.halfMap coeff (i,j) = ∑ l ∈ Finset.range (i+1), coeff (j,l) * H l i :=
  yRoot coeff j i

theorem halfCheck : ∀ i j : Fin 12, halfZ i.val j.val * 2^E =
    total (fun l => coeffZ j.val l * hZ l i.val) (i.val+1) := by decide +kernel
theorem coeffCheck : ∀ a b : Fin 12, coeffZ a.val b.val * 2^E * 2^E =
    (if b.val = 0 then epsZ a.val * 2^E * 2^E else 0) -
    total (fun i => if i = 0 then 0 else epsZ i * total (fun q => total (fun r => coeffZ q r *
      halfZ (a.val-i-q) (b.val-r)) (b.val+1)) (a.val-i+1)) (a.val+1) := by decide +kernel

theorem coeffIs (n a b : ℕ) (hn : a+b = n) (ha : a < 12) (hb : b < 12) : Is (coeff (a,b)) (coeffZ a b) := by
  induction n using Nat.strong_induction_on generalizing a b with
  | ind n ih =>
    have half (i j : ℕ) (h : i+j < n) (hi : i < 12) (hj : j < 12) :
        Is (Sprint.halfMap coeff (i,j)) (halfZ i j) := by
      have c := congrArg (Int.cast : ℤ → K) (halfCheck ⟨i,hi⟩ ⟨j,hj⟩)
      simp only [Int.cast_mul,castTotal,Int.cast_pow,Int.cast_ofNat] at c
      have s : ∑ l ∈ Finset.range (i+1), ((coeffZ j l:ℤ):K) * ((hZ l i:ℤ):K) =
          Sprint.halfMap coeff (i,j) * 2^E * 2^E := by
        rw [halfAt,Finset.sum_mul,Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro l hl
        have := Finset.mem_range.mp hl
        rw [← ih (j+l) (by omega) j l rfl hj (by omega),← hIs l i (by omega) hi]
        ring
      rw [s] at c
      unfold Is
      exact (mul_right_cancel₀ (big E) c).symm
    have c := congrArg (Int.cast : ℤ → K) (coeffCheck ⟨a,ha⟩ ⟨b,hb⟩)
    simp only [Int.cast_mul,Int.cast_sub,castTotal,Int.cast_pow,Int.cast_ofNat] at c
    have s : ∑ i ∈ Finset.range (a+1), (((if i = 0 then 0 else epsZ i * total (fun q => total (fun r => coeffZ q r *
        halfZ (a-i-q) (b-r)) (b+1)) (a-i+1) : ℤ)) : K) =
        (∑ i ∈ Finset.range (a+1), Mult.eps i * ∑ q ∈ Finset.range (a-i+1) ×ˢ Finset.range (b+1),
          coeff q * Sprint.halfMap coeff (a-i-q.1,b-q.2)) * 2^E * 2^E * 2^E := by
      rw [Finset.sum_mul,Finset.sum_mul,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i hi
      have hi' := Finset.mem_range.mp hi
      split
      · rename_i z; rw [z,Cal.e0]; simp
      · rename_i z
        rw [Int.cast_mul,castTotal,Finset.sum_product,← epsIs i (by omega)]
        rw [show Mult.eps i * (∑ x ∈ Finset.range (a-i+1), ∑ y ∈ Finset.range (b+1),
            coeff (x,y) * Sprint.halfMap coeff (a-i-(x,y).1,b-(x,y).2)) * 2^E * 2^E * 2^E =
          Mult.eps i * 2^E * ((∑ x ∈ Finset.range (a-i+1), ∑ y ∈ Finset.range (b+1),
            coeff (x,y) * Sprint.halfMap coeff (a-i-(x,y).1,b-(x,y).2)) * 2^E * 2^E) by ring]
        congr 1
        rw [Finset.sum_mul,Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro q hq
        have hq' := Finset.mem_range.mp hq
        rw [castTotal,Finset.sum_mul,Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro r hr
        have hr' := Finset.mem_range.mp hr
        rw [Int.cast_mul,← ih (q+r) (by omega) q r rfl (by omega) (by omega),
          ← half (a-i-q) (b-r) (by omega) (by omega) (by omega)]
        ring
    rw [s] at c
    unfold Is
    rw [halfStep]
    apply mul_right_cancel₀ (big E)
    apply mul_right_cancel₀ (big E)
    rw [c]
    split
    · simp only [Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
      rw [← epsIs a ha]; ring
    · simp only [Int.cast_zero]; ring

theorem tauCheck : ∀ a b : Fin 12, coeffZ a.val b.val * 2^(tri a.val+tri b.val) = tauZ a.val b.val * 2^E := by decide +kernel
/-- **The seed series in scaled coordinates, exactly, up to index 11.** -/
theorem tauIs (a b : ℕ) (ha : a < 12) (hb : b < 12) : Mult.tau (a,b) = (tauZ a b : K) := by
  have c := congrArg (Int.cast : ℤ → K) (tauCheck ⟨a,ha⟩ ⟨b,hb⟩)
  simp only [Int.cast_mul,Int.cast_pow,Int.cast_ofNat] at c
  rw [← coeffIs _ a b rfl ha hb] at c
  apply mul_right_cancel₀ (big E)
  rw [← c]
  change coeff (a,b) * 2^wt (a,b) * 2^E = _
  unfold wt; ring
#print axioms Val.tauIs
end
end Val
