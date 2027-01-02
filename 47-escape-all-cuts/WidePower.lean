import WideChance

/-!
# Theorem 8.23(b), abstract form

`pot` bounds how far out the coefficients of full size lie.  It falls at every level unless the size falls.
When it is 0, the state is locked, or a word of eight digit pairs lowers its size.  So a state that is not
locked soon loses size, and Markov's inequality together with the floor gives a power of `k`.
-/

namespace Wide
noncomputable section

structure Clock (b : ℕ) (val pot : Word → ℕ) (lock : Word → Prop) (c : ℝ) : Prop extends Motion b val c where
  half : c ≤ 1/2
  drift : ∀ u d, Below b u → d.1 < b → d.2 < b → pot (u++[d]) ≤ pot u - 1 + (val (u++[d]) - val u)
  settle : ∀ u, Below b u → pot u = 0 → lock u ∨ ∃ w, w.length = 8 ∧ Below b w ∧ val u < val (u++w)
  keep : ∀ u w, Below b u → lock u → Below b w → val (u++w) = val u

variable {b : ℕ} {val pot : Word → ℕ} {lock : Word → Prop} {c : ℝ}

open Classical in
/-- Share of the continuations of length `n` all of whose proper beginnings are at most `m` and not locked. -/
def busy (b : ℕ) (val : Word → ℕ) (lock : Word → Prop) (m : ℕ) : ℕ → Word → ℝ
  | 0,_ => 1
  | n+1,u => if val u ≤ m ∧ ¬lock u then Fr b 1 (busy b val lock m n) u else 0

section
variable (hb : 0 < b) (m : ℕ)
include hb
theorem busy01 (n : ℕ) (u : Word) : 0 ≤ busy b val lock m n u ∧ busy b val lock m n u ≤ 1 := by
  induction n generalizing u with
  | zero => exact ⟨zero_le_one,le_rfl⟩
  | succ n ih =>
    unfold busy; split
    · exact ⟨frGe hb 1 _ 0 u fun w _ _ => (ih _).1,frLe hb 1 _ 1 u fun w _ _ => (ih _).2⟩
    · exact ⟨le_rfl,zero_le_one⟩
theorem busyLess (n : ℕ) (u : Word) : busy b val lock m (n+1) u ≤ busy b val lock m n u := by
  induction n generalizing u with
  | zero => exact (busy01 hb m 1 u).2
  | succ n ih =>
    rw [busy]; conv_rhs => rw [busy]
    split
    · exact frMono hb 1 _ _ u fun w _ _ => ih _
    · exact le_rfl

/-- Expected number of busy levels among the first `t`. -/
def total (b : ℕ) (val : Word → ℕ) (lock : Word → Prop) (m t : ℕ) (u : Word) : ℝ := ∑ s ∈ Finset.range t, busy b val lock m (s+1) u
theorem total0 (t : ℕ) (u : Word) : 0 ≤ total b val lock m t u := Finset.sum_nonneg fun _ _ => (busy01 hb m _ u).1
theorem busyTotal (t : ℕ) (u : Word) : t * busy b val lock m t u ≤ total b val lock m t u := by
  have anti : ∀ s ∈ Finset.range t, busy b val lock m t u ≤ busy b val lock m (s+1) u := by
    intro s hs
    have := Finset.mem_range.mp hs
    exact antitone_nat_of_succ_le (f:=fun n => busy b val lock m n u) (fun n => busyLess hb m n u) (show s+1 ≤ t by omega)
  have := Finset.card_nsmul_le_sum _ _ _ anti
  simpa [total] using this
omit hb in
theorem frSum (n : ℕ) (s : Finset ℕ) (g : ℕ → Word → ℝ) (u : Word) : Fr b n (fun w => ∑ i ∈ s, g i w) u = ∑ i ∈ s, Fr b n (g i) u := by
  unfold Fr; rw [sumSum,Finset.sum_div]
theorem totalStep (t : ℕ) (u : Word) : total b val lock m (t+1) u ≤ 1 + Fr b 1 (total b val lock m t) u := by
  have e : Fr b 1 (total b val lock m t) u = ∑ s ∈ Finset.range t, Fr b 1 (busy b val lock m (s+1)) u := frSum 1 _ _ u
  rw [total,Finset.sum_range_succ',add_comm,e]
  refine add_le_add (busy01 hb m _ u).2 (Finset.sum_le_sum fun s _ => ?_)
  rw [busy]; split
  · exact le_rfl
  · exact frGe hb 1 _ 0 u fun w _ _ => (busy01 hb m _ _).1
omit hb in
theorem totalIdle (t : ℕ) (u : Word) (h : ¬(val u ≤ m ∧ ¬lock u)) : total b val lock m t u = 0 :=
  Finset.sum_eq_zero fun s _ => by rw [busy,ite_eq_right h]
theorem totalMany (l t : ℕ) (u : Word) : total b val lock m t u ≤ l + Fr b l (total b val lock m (t-l)) u := by
  induction l generalizing t u with
  | zero => rw [frZero]; simp
  | succ l ih =>
    cases t with
    | zero =>
      have : total b val lock m 0 u = 0 := rfl
      rw [this]; exact add_nonneg (by positivity) (frGe hb _ _ 0 u fun w _ _ => total0 hb m _ _)
    | succ t =>
      refine (totalStep hb m t u).trans ?_
      have a := frMono hb 1 _ (fun v => (fun _ => (l:ℝ)) v + Fr b l (total b val lock m (t-l)) v) u fun w _ _ => ih t (u++w)
      rw [frAdd,frConst hb,← frAppend hb] at a
      rw [show t+1-(l+1) = t-l by omega,show l+1 = 1+l by ring]
      push_cast; linarith
end

/-- What a word still owes. -/
def credit (b : ℕ) (val pot : Word → ℕ) (m : ℕ) (u : Word) : ℕ :=
  if val u ≤ m then pot u + (8*b^16+1)*(m+1-val u) else 0

theorem Clock.pay (k : Clock b val pot lock c) (m t : ℕ) (u : Word) (hu : Below b u) :
    total b val lock m t u ≤ credit b val pot m u := by
  have hb : 0 < b := by have := k.big; omega
  induction t using Nat.strong_induction_on generalizing u with
  | ind t ih =>
    by_cases a : val u ≤ m ∧ ¬lock u
    swap
    · rw [totalIdle m t u a]; positivity
    cases t with
    | zero => exact (show total b val lock m 0 u = 0 from rfl) ▸ Nat.cast_nonneg _
    | succ t =>
      have cu : credit b val pot m u = pot u + (8*b^16+1)*(m+1-val u) := ite_eq_left a.1
      by_cases s : pot u = 0
      · obtain ⟨w,hw,hl,rise⟩ := (k.settle u hu s).resolve_left a.2
        have desc : ∀ l : ℕ, ∀ v : Word, v.length = l → Below b v → credit b val pot m (u++v) ≤ credit b val pot m u := by
          -- with potential 0 the credit never grows
          have key : ∀ v : Word, Below b v → val u ≤ val (u++v) ∧ pot (u++v) ≤ val (u++v) - val u := by
            intro v
            induction v using List.reverseRecOn with
            | nil => intro _; simp [s]
            | append_singleton v d jh =>
              intro hv
              have v1 : Below b v := fun x hx => hv x (by simp [hx])
              have hd := hv d (by simp)
              have j := jh v1
              have dr := k.drift (u++v) d (below_append hu v1) hd.1 hd.2
              have mo := k.mono (u++v) [d] (below_append hu v1) (fun x hx => hv x (by simp at hx ⊢; exact Or.inr hx))
              rw [← List.append_assoc]; omega
          intro l v _ hv
          have g := key v hv
          rw [cu,credit]; split
          · rename_i le
            have : (8*b^16+1)*(m+1-val u) = (8*b^16+1)*(m+1-val (u++v)) + (8*b^16+1)*(val (u++v)-val u) := by
              rw [← Nat.mul_add]; congr 1; omega
            have : val (u++v)-val u ≤ (8*b^16+1)*(val (u++v)-val u) := Nat.le_mul_of_pos_left _ (by omega)
            omega
          · exact Nat.zero_le _
        have drop : credit b val pot m (u++w) + 8*b^16 ≤ credit b val pot m u := by
          have key := (k.mono u w hu hl)
          have : ∀ v : Word, Below b v → val u ≤ val (u++v) ∧ pot (u++v) ≤ val (u++v) - val u := by
            intro v
            induction v using List.reverseRecOn with
            | nil => intro _; simp [s]
            | append_singleton v d jh =>
              intro hv
              have v1 : Below b v := fun x hx => hv x (by simp [hx])
              have hd := hv d (by simp)
              have j := jh v1
              have dr := k.drift (u++v) d (below_append hu v1) hd.1 hd.2
              have mo := k.mono (u++v) [d] (below_append hu v1) (fun x hx => hv x (by simp at hx ⊢; exact Or.inr hx))
              rw [← List.append_assoc]; omega
          have g := this w hl
          rw [cu,credit]; split
          · rename_i le
            have e : (8*b^16+1)*(m+1-val u) = (8*b^16+1)*(m+1-val (u++w)) + (8*b^16+1)*(val (u++w)-val u) := by
              rw [← Nat.mul_add]; congr 1; omega
            have : 8*b^16*(val (u++w)-val u) + (val (u++w)-val u) = (8*b^16+1)*(val (u++w)-val u) := by ring
            have : 8*b^16 ≤ 8*b^16*(val (u++w)-val u) := Nat.le_mul_of_pos_right _ (by omega)
            omega
          · have : 8*b^16+1 ≤ (8*b^16+1)*(m+1-val u) := Nat.le_mul_of_pos_right _ (by omega)
            omega
        have a8 := totalMany (val:=val) (lock:=lock) hb m 8 (t+1) u
        have c1 := frMono hb 8 (total b val lock m (t+1-8)) (fun v => (credit b val pot m v : ℝ)) u fun v _ hv =>
          ih _ (by omega) _ (below_append hu hv)
        -- the word `w` pays for the eight levels
        let g : Word → ℝ := fun v => if v = u++w then ((8*b^16 : ℕ):ℝ) else 0
        have gnn : ∀ v, 0 ≤ g v := fun v => by simp only [g]; split <;> positivity
        have c2 := frMono hb 8 (fun v => (credit b val pot m v : ℝ) + g v) (fun _ => (credit b val pot m u : ℝ)) u fun v hv hl' => by
          simp only [g]
          by_cases e : u++v = u++w
          · rw [ite_eq_left e,e]; exact_mod_cast drop
          · rw [ite_eq_right e,add_zero]; exact_mod_cast desc 8 v hv hl'
        have c3 := frOne hb 8 g u w gnn hw hl
        rw [frAdd,frConst hb] at c2
        have val8 : g (u++w)/((b:ℝ)^2)^8 = 8 := by
          simp only [g,ite_true]; push_cast
          have : (b:ℝ) ≠ 0 := by positivity
          field_simp
        rw [val8] at c3
        rw [show t+1-8 = t-7 by omega] at c1 a8
        rw [show ((8:ℕ):ℝ) = 8 by norm_num] at a8
        linarith
      · have a1 := totalStep (val:=val) (lock:=lock) hb m t u
        have c1 := frMono hb 1 (total b val lock m t) (fun _ => (credit b val pot m u : ℝ) - 1) u fun v hv hl => by
          obtain ⟨d,rfl⟩ := List.length_eq_one_iff.mp hv
          have hd := hl d (by simp)
          refine (ih t (by omega) _ (below_append hu hl)).trans ?_
          have dr := k.drift u d hu hd.1 hd.2
          have mo := k.mono u [d] hu hl
          have : credit b val pot m (u++[d]) + 1 ≤ credit b val pot m u := by
            rw [cu,credit]; split
            · have e : (8*b^16+1)*(m+1-val u) = (8*b^16+1)*(m+1-val (u++[d])) + (8*b^16+1)*(val (u++[d])-val u) := by
                rw [← Nat.mul_add]; congr 1; omega
              have : val (u++[d])-val u ≤ (8*b^16+1)*(val (u++[d])-val u) := Nat.le_mul_of_pos_left _ (by omega)
              omega
            · omega
          have : ((credit b val pot m (u++[d]) : ℕ):ℝ) + 1 ≤ credit b val pot m u := by exact_mod_cast this
          linarith
        rw [frConst hb] at c1; linarith

theorem reach0 (hb : 0 < b) (k n : ℕ) (u : Word) : 0 ≤ reach b val k n u := frGe hb n _ 0 u fun _ _ _ => ind0 _
theorem Clock.split (h : Clock b val pot lock c) (m k : ℕ) (mk : m < k) (N : ℕ) (D : ℝ) (hD : 0 ≤ D) (t : ℕ) (u : Word)
    (hu : Below b u) (base : ∀ w, w.length = t → Below b w → reach b val k N (u++w) ≤ D) :
    reach b val k (t+N) u ≤ D*(reach b val (m+1) t u + busy b val lock m t u) := by
  have hb : 0 < b := by have := h.big; omega
  induction t generalizing u with
  | zero =>
    have := base [] rfl (by simp [Below])
    rw [List.append_nil] at this
    rw [Nat.zero_add,busy]
    nlinarith [reach0 (val:=val) hb (m+1) 0 u]
  | succ t ih =>
    have e : reach b val k (t+1+N) u = Fr b 1 (reach b val k (t+N)) u := by
      unfold reach; rw [show t+1+N = 1+(t+N) by ring]; exact frAppend hb 1 (t+N) _ u
    have lo := reach0 (val:=val) hb (m+1) (t+1) u
    have all : reach b val k (t+1+N) u ≤ D := by
      unfold reach at base ⊢; rw [frAppend hb]; exact frLe hb _ _ _ u base
    by_cases a : val u ≤ m ∧ ¬lock u
    · rw [e,busy,ite_eq_left a]
      have e2 : reach b val (m+1) (t+1) u = Fr b 1 (reach b val (m+1) t) u := by
        unfold reach; rw [show t+1 = 1+t by ring]; exact frAppend hb 1 t _ u
      rw [e2,← frAdd,← frMul]
      refine frMono hb 1 _ _ u fun w hw hl => ih (u++w) (below_append hu hl) fun v hv hv' => ?_
      rw [List.append_assoc]
      exact base (w++v) (by rw [List.length_append,hw,hv,Nat.add_comm]) (below_append hl hv')
    · rw [busy,ite_eq_right a,add_zero]
      by_cases g : val u ≤ m
      · have l : lock u := by by_contra n; exact a ⟨g,n⟩
        have : reach b val k (t+1+N) u ≤ 0 := frLe hb _ _ _ u fun w _ hw => by
          rw [indF]; rw [h.keep u w hu l hw]; omega
        exact this.trans (mul_nonneg hD lo)
      · have : reach b val (m+1) (t+1) u = 1 := le_antisymm (frLe hb _ _ _ _ fun w _ _ => ind1 _)
          (frGe hb _ _ _ _ fun w _ hw => (indT ((by omega : m+1 ≤ val u).trans (h.mono u w hu hw))).ge)
        rw [this,mul_one]; exact all

/-- Linear bound for the potential, quadratic one for the values. -/
structure Scale (b : ℕ) (val pot : Word → ℕ) (P L : ℕ) : Prop where
  pot : ∀ u, Below b u → 1 ≤ u.length → pot u ≤ P*u.length
  val : ∀ u, Below b u → 1 ≤ u.length → val u ≤ L*u.length^2

theorem Clock.epoch (h : Clock b val pot lock c) {P L A : ℕ} (s : Scale b val pot P L)
    (hA : 2*((P+4*(8*b^16+1) : ℕ):ℝ) ≤ c*A) (k r : ℕ) (u : Word) (hu : Below b u) (len : 1 ≤ u.length)
    (hk : L*((1+A)^r*u.length)^2+3 < k) (N : ℕ) : reach b val k N u ≤ (1-c/2)^r := by
  have hb : 0 < b := by have := h.big; omega
  have q0 : 0 ≤ 1-c/2 := by linarith [h.half]
  have up : ∀ n N u, Below b u → n ≤ N → reach b val k n u ≤ reach b val k N u := by
    intro n N u hu le
    obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le le
    unfold reach; rw [frAppend hb]
    exact frMono hb n _ _ u fun w _ hw => by
      by_cases g : k ≤ val (u++w)
      · exact (ind1 _).trans (frGe hb d _ 1 _ fun v _ hv => (indT (g.trans (h.mono _ v (below_append hu hw) hv))).ge)
      · rw [indF g]; exact frGe hb d _ 0 _ fun v _ _ => ind0 _
  induction r generalizing u N with
  | zero => rw [pow_zero]; exact frLe hb N _ _ u fun w _ _ => ind1 _
  | succ r ih =>
    let n := u.length
    let t := A*n
    have small : val u + 3 < k := by
      have v : val u ≤ L*n^2 := s.val u hu len
      have hk : L*((1+A)^(r+1)*n)^2+3 < k := hk
      have : n ≤ (1+A)^(r+1)*n := Nat.le_mul_of_pos_left _ (by positivity)
      have := Nat.mul_le_mul_left L (Nat.pow_le_pow_left this 2)
      omega
    have base : ∀ w, w.length = t → Below b w → reach b val k N (u++w) ≤ (1-c/2)^r := by
      intro w hw hl
      apply ih (u++w) (below_append hu hl) (by rw [List.length_append]; omega)
      have : (1+A)^r*(u++w).length = (1+A)^(r+1)*u.length := by
        rw [List.length_append,hw]; simp only [t,n]; ring
      rw [this]; exact hk
    have a := h.split (val u+3) k small N _ (pow_nonneg q0 r) t u hu base
    have f := h.floor u t hu
    have b1 : busy b val lock (val u+3) t u ≤ c/2 := by
      have p := (busyTotal (val:=val) (lock:=lock) hb (val u+3) t u).trans (h.pay (val u+3) t u hu)
      have cr : credit b val pot (val u+3) u ≤ (P+4*(8*b^16+1))*n := by
        rw [credit,ite_eq_left (by omega),show val u+3+1-val u = 4 by omega]
        have := s.pot u hu len
        have : (8*b^16+1)*4 ≤ 4*(8*b^16+1)*n := by rw [mul_comm]; exact Nat.le_mul_of_pos_right _ len
        have : (P+4*(8*b^16+1))*n = P*n + 4*(8*b^16+1)*n := by ring
        change pot u ≤ P*n at *
        omega
      have cr' : ((credit b val pot (val u+3) u : ℕ):ℝ) ≤ ((P+4*(8*b^16+1) : ℕ):ℝ)*n := by exact_mod_cast cr
      have npos : (0:ℝ) < n := by exact_mod_cast len
      have tr : ((t:ℕ):ℝ) = A*n := by simp only [t]; push_cast; ring
      rw [tr] at p
      have Apos : (0:ℝ) < A := by
        by_contra no
        have : (A:ℝ) = 0 := le_antisymm (not_lt.mp no) (Nat.cast_nonneg _)
        rw [this,mul_zero] at hA
        have : (0:ℝ) < ((P+4*(8*b^16+1) : ℕ):ℝ) := by positivity
        linarith
      have : (A*n:ℝ)*busy b val lock (val u+3) t u ≤ (A*n)*(c/2) := by
        have := mul_le_mul_of_nonneg_right hA npos.le
        nlinarith
      exact le_of_mul_le_mul_left this (mul_pos Apos npos)
    refine (up N (t+N) u hu (Nat.le_add_left _ _)).trans (a.trans ?_)
    rw [pow_succ]
    exact mul_le_mul_of_nonneg_left (by change _ + _ ≤ _; linarith) (pow_nonneg q0 r)

/-- **Theorem 8.23(b)**, abstract form, with the exponent. -/
theorem Clock.power (h : Clock b val pot lock c) {P L A : ℕ} (s : Scale b val pot P L) (start : val [] = 0)
    (hA : 2*((P+4*(8*b^16+1) : ℕ):ℝ) ≤ c*A) (hL : L+4 ≤ (1+A)^2) (k N : ℕ) (hk : 1 ≤ k) :
    reach b val k N [] ≤ 2*(k:ℝ)^(-(-Real.log (1-c/2)/(2*Real.log (1+A)))) ∧ 0 < -Real.log (1-c/2)/(2*Real.log (1+A)) := by
  have hb : 0 < b := by have := h.big; omega
  have cp := h.cpos; have ch := h.half
  let ρ := 1-c/2
  have ρ0 : 0 < ρ := by simp only [ρ]; linarith
  have ρ1 : ρ < 1 := by simp only [ρ]; linarith
  have Apos : 1 ≤ A := by
    rcases Nat.eq_zero_or_pos A with z|z
    · rw [z,Nat.cast_zero,mul_zero] at hA
      have : (0:ℝ) < ((P+4*(8*b^16+1) : ℕ):ℝ) := by positivity
      linarith
    · exact z
  let R : ℝ := (1+(A:ℝ))^2
  have a1 : (1:ℝ) ≤ A := by exact_mod_cast Apos
  have R1 : 1 < R := by simp only [R]; nlinarith
  have logA : 0 < Real.log (1+A) := Real.log_pos (by linarith)
  have logR : Real.log R = 2*Real.log (1+A) := by simp only [R]; rw [Real.log_pow]; push_cast; ring
  let δ := -Real.log ρ/(2*Real.log (1+A))
  have δ0 : 0 < δ := div_pos (neg_pos.mpr (Real.log_neg ρ0 ρ1)) (by linarith)
  have pw (j : ℕ) : (R^j)^(-δ) = ρ^j := by
    have R0 : 0 < R := by linarith
    rw [Real.rpow_def_of_pos (pow_pos R0 j),Real.log_pow,logR]
    have : (j:ℝ)*(2*Real.log (1+A))*(-δ) = j*Real.log ρ := by simp only [δ]; field_simp
    rw [this,← Real.log_pow,Real.exp_log (pow_pos ρ0 j)]
  refine ⟨?_,δ0⟩
  have kr : (1:ℝ) ≤ k := by exact_mod_cast hk
  have sq : 1 ≤ 2*ρ^2 := by simp only [ρ]; nlinarith
  have le1 : reach b val k N [] ≤ 1 := frLe hb N _ _ [] fun w _ _ => ind1 _
  have L1 : ((L+4 : ℕ):ℝ) ≤ R := by simp only [R]; exact_mod_cast hL
  have L0 : (0:ℝ) < ((L+4 : ℕ):ℝ) := by positivity
  by_cases g : (k:ℝ) < ((L+4 : ℕ):ℝ)
  · have : ρ^1 ≤ (k:ℝ)^(-δ) := by
      rw [← pw 1,pow_one]
      exact Real.rpow_le_rpow_of_nonpos (by linarith) (by linarith) (by linarith)
    have : ρ ≤ (k:ℝ)^(-δ) := by simpa using this
    have : 1 ≤ 2*ρ := by nlinarith
    exact le1.trans (by linarith)
  obtain ⟨j,hj,up⟩ := exists_nat_pow_near (x:=(k:ℝ)/((L+4 : ℕ):ℝ)) (by rw [le_div_iff₀ L0]; linarith) R1
  have main : reach b val k N [] ≤ ρ^j := by
    cases N with
    | zero => rw [reach,frZero,indF (by rw [start]; omega)]; positivity
    | succ N =>
      unfold reach; rw [Nat.add_comm N 1,frAppend hb]
      refine frLe hb 1 _ _ [] fun w hw hl => ?_
      rw [List.nil_append]
      refine h.epoch s hA k j w hl (by omega) ?_ N
      rw [hw,mul_one]
      rw [le_div_iff₀ L0] at hj
      have e : R^j = (((1+A)^j)^2 : ℕ) := by simp only [R]; push_cast; rw [← pow_mul,← pow_mul,mul_comm]
      rw [e] at hj
      have hj : ((1+A)^j)^2*(L+4) ≤ k := by exact_mod_cast hj
      have : 1 ≤ ((1+A)^j)^2 := Nat.one_le_pow _ _ (by positivity)
      nlinarith
  refine main.trans ?_
  have far : (k:ℝ) ≤ R^(j+2) := by
    rw [div_lt_iff₀ L0] at up
    rw [show j+2 = j+1+1 by ring,pow_succ]
    exact up.le.trans (mul_le_mul_of_nonneg_left L1 (by positivity))
  have := Real.rpow_le_rpow_of_nonpos (by linarith : (0:ℝ) < k) far (by linarith : -δ ≤ 0)
  rw [pw,pow_add] at this
  have pj : 0 < ρ^j := pow_pos ρ0 j
  change ρ^j ≤ 2*(k:ℝ)^(-δ)
  nlinarith
end
end Wide
