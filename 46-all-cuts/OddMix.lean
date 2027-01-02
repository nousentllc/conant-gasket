import OddReset
open Filter
open scoped Topology
namespace OddWalk
noncomputable section
variable {X D : Type} [AddCommGroup X]
variable {d : D → X →+ X} {G : X → Prop} {x u : X} {N n : ℕ}

/-- The states reachable from the common destination constitute a closed
    communicating class. Every nonempty closed subclass contains it. -/
def ClassOf (d : D → X →+ X) (u x : X) := ∃ n, Path d n u x
theorem uniqueClass (closed : ∀ i v, G v → G (d i v)) (hu : G u)
    (go : ∀ v, G v → Path d N v u) :
    (∀ i v, ClassOf d u v → ClassOf d u (d i v)) ∧
    (∀ v w, ClassOf d u v → ClassOf d u w → ClassOf d v w) ∧
    (∀ H : X → Prop, (∀ i v, H v → H (d i v)) → (∃ v, G v ∧ H v) →
      ∀ v, ClassOf d u v → H v) := by
  refine ⟨?_,?_,?_⟩
  · rintro i v ⟨m,h⟩; exact ⟨_,.step i h⟩
  · rintro v w ⟨_,p⟩ ⟨_,q⟩; exact ⟨_,(go v (p.stay closed hu)).join q⟩
  · rintro H g ⟨v,gv,hv⟩ w ⟨_,p⟩
    exact p.stay g ((go v gv).stay g hv)

theorem periodOne [Nonempty D] (closed : ∀ i v, G v → G (d i v)) (hu : G u)
    (go : ∀ v, G v → Path d N v u) (k : ℕ) (div : ∀ n, Path d n u u → k ∣ n) : k=1 := by
  obtain ⟨i⟩ := ‹Nonempty D›
  have p : Path d 1 u (d i u) := .step i (.nil _)
  have h := Nat.dvd_sub (div _ (p.join (go _ (closed i u hu)))) (div _ (go u hu))
  rw [Nat.add_sub_cancel] at h
  exact Nat.eq_one_of_dvd_one h

variable [Fintype D] [Nonempty D]
def avg (d : D → X →+ X) (f : X → ℝ) (x : X) :=
  (∑ i : D, f (d i x)) / Fintype.card D
def prob (D : Type) [Fintype D] := (Fintype.card D : ℝ)⁻¹
def Between (G : X → Prop) (f : X → ℝ) (l h : ℝ) :=
  ∀ x, G x → l ≤ f x ∧ f x ≤ h

variable {l h : ℝ} {f : X → ℝ}
theorem bounds (closed : ∀ i v, G v → G (d i v)) (b : Between G f l h) :
    Between G (avg d f) l h := by
  intro v gv
  have c : 0 < (Fintype.card D : ℝ) := by positivity
  rw [avg,le_div_iff₀ c,div_le_iff₀ c]
  constructor
  · simpa [mul_comm] using (Finset.sum_le_sum (s:=Finset.univ)
      (fun (i : D) _ => (b _ (closed i v gv)).1))
  · simpa [mul_comm] using (Finset.sum_le_sum (s:=Finset.univ)
      (fun (i : D) _ => (b _ (closed i v gv)).2))

theorem oneStep (closed : ∀ i v, G v → G (d i v)) (b : Between G f l h)
    (gx : G x) (i : D) :
    l + prob D*(f (d i x)-l) ≤ avg d f x ∧ avg d f x ≤ h + prob D*(f (d i x)-h) := by
  classical
  have c : 0 < (Fintype.card D : ℝ) := by positivity
  let s := Finset.univ.erase i
  have low : (Fintype.card D : ℝ)*l + (f (d i x)-l) ≤ ∑ j, f (d j x) := by
    have v := Finset.sum_le_sum (s:=s) (fun (j : D) _ => (b _ (closed j x gx)).1)
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    have e : (∑ _j ∈ s, l) = (Fintype.card D : ℝ)*l-l := by
      have t := Finset.add_sum_erase Finset.univ (fun _ : D => l) (Finset.mem_univ i)
      rw [Finset.sum_const,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,nsmul_eq_mul] at t
      rw [Finset.sum_const,nsmul_eq_mul]; unfold s; linarith
    rw [e] at v
    unfold s at v; linarith
  have high : (∑ j, f (d j x)) ≤ (Fintype.card D : ℝ)*h + (f (d i x)-h) := by
    have v := Finset.sum_le_sum (s:=s) (fun (j : D) _ => (b _ (closed j x gx)).2)
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    have e : (∑ _j ∈ s, h) = (Fintype.card D : ℝ)*h-h := by
      have t := Finset.add_sum_erase Finset.univ (fun _ : D => h) (Finset.mem_univ i)
      rw [Finset.sum_const,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,nsmul_eq_mul] at t
      rw [Finset.sum_const,nsmul_eq_mul]; unfold s; linarith
    rw [e] at v
    unfold s at v; linarith
  unfold avg prob
  constructor <;> field_simp <;> linarith

theorem pathBound (closed : ∀ i v, G v → G (d i v)) (gx : G x) (p : Path d n x u)
    (b : Between G f l h) :
    l + prob D^n*(f u-l) ≤ (avg d)^[n] f x ∧
    (avg d)^[n] f x ≤ h + prob D^n*(f u-h) := by
  induction p generalizing f with
  | nil => simp
  | @step n x y i p ih =>
    have a := ih gx (bounds closed b)
    have v := oneStep closed b (p.stay closed gx) i
    have pos : 0 ≤ prob D ^ n := by unfold prob; positivity
    rw [Function.iterate_succ_apply,pow_succ]
    constructor
    · linarith only [a.1,mul_le_mul_of_nonneg_left v.1 pos]
    · linarith only [a.2,mul_le_mul_of_nonneg_left v.2 pos]

theorem shrink (closed : ∀ i v, G v → G (d i v)) (go : ∀ v, G v → Path d N v u)
    (b : Between G f 0 1) (k : ℕ) :
    ∃ l h : ℝ, h-l = (1-prob D^N)^k ∧ ∀ m ≥ k*N, Between G ((avg d)^[m] f) l h := by
  have keep (a c : ℝ) (t : ℕ) (ht : Between G ((avg d)^[t] f) a c) :
      ∀ m ≥ t, Between G ((avg d)^[m] f) a c := by
    intro m hm
    induction m,hm using Nat.le_induction with
    | base => exact ht
    | succ m _ ih => rw [Function.iterate_succ_apply']; exact bounds closed ih
  induction k with
  | zero => exact ⟨0,1,by simp,keep _ _ _ (by simpa using b)⟩
  | succ k ih =>
    obtain ⟨a,c,e,w⟩ := ih
    let v := (avg d)^[k*N] f u
    refine ⟨a+prob D^N*(v-a),c+prob D^N*(v-c),?_,keep _ _ _ ?_⟩
    · rw [pow_succ,← e]; ring
    · rw [Nat.succ_mul,add_comm,Function.iterate_add_apply]
      exact fun x gx => pathBound closed gx (go x gx) (w _ le_rfl)

theorem mix (closed : ∀ i v, G v → G (d i v)) (hu : G u)
    (go : ∀ v, G v → Path d N v u) (b : Between G f 0 1) :
    ∃ c : ℝ, ∀ x, G x → Tendsto (fun n => (avg d)^[n] f x) atTop (𝓝 c) := by
  have p : 0 < prob D := by unfold prob; positivity
  have w : prob D ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast Fintype.card_pos (α:=D))
  have zero := tendsto_pow_atTop_nhds_zero_of_lt_one
    (sub_nonneg.mpr (pow_le_one₀ p.le w : prob D ^ N ≤ 1))
    (sub_lt_self (1:ℝ) (pow_pos p N))
  have close (ε : ℝ) (he : 0 < ε) :
      ∃ t, ∀ m ≥ t, ∀ n ≥ t, ∀ x, G x →
        dist ((avg d)^[m] f x) ((avg d)^[n] f u) < ε := by
    obtain ⟨k,hk⟩ := (zero.eventually (gt_mem_nhds he)).exists
    obtain ⟨a,c,e,h⟩ := shrink closed go b k
    refine ⟨k*N,?_⟩
    intro m hm n hn x hx
    have L := h m hm x hx
    have R := h n hn u hu
    rw [Real.dist_eq,abs_lt]
    change (1-prob D^N)^k < ε at hk
    constructor <;> linarith
  have cu : CauchySeq (fun n => (avg d)^[n] f u) := by
    apply Metric.cauchySeq_iff.mpr
    intro ε he
    obtain ⟨t,v⟩ := close ε he
    exact ⟨t,fun m hm n hn => v m hm n hn u hu⟩
  obtain ⟨c,hc⟩ := cauchySeq_tendsto_of_complete cu
  refine ⟨c,?_⟩
  intro x hx
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨t,v⟩ := close _ (half_pos he)
  filter_upwards [eventually_ge_atTop t,Metric.tendsto_nhds.mp hc _ (half_pos he)] with n hn h
  exact lt_of_le_of_lt (dist_triangle _ ((avg d)^[n] f u) _)
    (lt_of_lt_of_eq (add_lt_add (v n hn n hn x hx) h) (add_halves ε))

theorem oddInvariant (closed : ∀ i v, G v → G (d i v)) (hu : G u)
    (go : ∀ v, G v → Path d N v u) (b : Between G f 0 1)
    (odd : ∀ k : ℕ, Odd k → G (k • x)) :
    ∃ c : ℝ, ∀ k : ℕ, Odd k →
      Tendsto (fun n => (avg d)^[n] (fun y => f (k • y)) x) atTop (𝓝 c) := by
  obtain ⟨c,hc⟩ := mix closed hu go b
  refine ⟨c,?_⟩
  intro k hk
  have eq (n : ℕ) : (avg d)^[n] (fun y => f (k • y)) = fun y => (avg d)^[n] f (k • y) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply',ih,Function.iterate_succ_apply']
      funext y
      simp only [avg,map_nsmul]
  simp only [eq]
  exact hc _ (odd k hk)
end
end OddWalk
