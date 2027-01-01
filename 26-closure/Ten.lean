import Defect
namespace Probe
set_option maxRecDepth 4096
set_option maxHeartbeats 3000000

def missing : List ℕ := [1, 6, 8, 40, 65, 97, 104, 111, 136, 139, 168, 193, 225, 258, 290, 331, 363, 386, 418, 459, 491, 520, 552, 577, 609, 648, 680, 705, 737, 770, 779, 780, 802, 843, 858, 866, 869, 875, 898, 930, 971, 1003, 1052, 1084, 1109, 1141, 1180, 1212, 1237, 1269, 1291, 1302, 1334, 1375, 1378, 1407, 1430, 1462, 1503, 1535, 1537, 1564, 1596, 1621, 1640, 1653, 1692, 1724, 1749, 1781, 1814, 1846, 1887, 1919, 1942, 1974, 2015, 2047]
def mask : ℕ := 16158503039417698312633826417397710756759498501273015614693441766235909521243731530754724628136203976668654376805183117877855935405258699094919658761193525924973989272551294946316146877584732259016867067323913308050111609056543524931682093303427029908542154632063386857002298989701525005043910801805384866979795250956238123565304237049094673079005279967706819003017576371047665348496654267520939626049963240433272256480872676884194001929638996587298323693908496435328948145113454114814354072424983530020938610049886261678804814678320421419918463214445316630285539035332122418162068936064018106726849221675835824537922

theorem correctBits : ∀ i ∈ missing, Nat.testBit mask i = true := by decide +kernel
theorem pairBits : ∀ i ∈ missing, ∀ j ∈ missing, Nat.testBit mask (i ^^^ j) = false := by
  decide +kernel

theorem sumFree {i j : ℕ} (hi : i ∈ missing) (hj : j ∈ missing) : i ^^^ j ∉ missing := by
  intro h
  have e := correctBits _ h
  rw [pairBits i hi j hj] at e
  contradiction

-- The data-dependent implication 'collision' is supplied by the separate
-- exact difference calculation. No injectivity assumption on all 2048 vectors.
theorem lower {n : ℕ} (readout : Fin 2048 → Fin n → Bool)
    (collision : ∀ x y, x ≠ y → readout x = readout y → (x.val ^^^ y.val) ∈ missing) :
    10 ≤ n := by
  classical
  have lim (y : Fin n → Bool) :
      (Finset.univ.filter fun x => readout x = y).card ≤ 2 := by
    by_contra! h
    obtain ⟨a,ha,b,hb,c,hc,ab,ac,bc⟩ := Finset.two_lt_card.mp h
    simp only [Finset.mem_filter,Finset.mem_univ,true_and] at ha hb hc
    have bad := sumFree (collision a b ab (ha.trans hb.symm))
      (collision a c ac (ha.trans hc.symm))
    rw [Nat.xor_comm a.val b.val,Nat.xor_assoc,← Nat.xor_assoc a.val a.val,
      Nat.xor_self,Nat.zero_xor] at bad
    exact bad (collision b c bc (hb.trans hc.symm))
  have H : 2048 ≤ 2^n*2 := by
    have h := Finset.sum_le_sum (s:=Finset.univ) (fun y _ => lim y)
    have eq := Finset.sum_fiberwise Finset.univ readout (fun _ => (1:ℕ))
    simp only [Finset.sum_const,smul_eq_mul,mul_one,Finset.card_univ,Fintype.card_fin] at eq
    rw [eq] at h
    simpa [Fintype.card_fun] using h
  by_contra! h
  have u : (2:ℕ)^n ≤ 2^9 := Nat.pow_le_pow_right (by decide) (by omega)
  omega
end Probe
