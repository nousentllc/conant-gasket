import Layer
open Six Reach ReachBudget Escape Mult
namespace Jet
noncomputable section

theorem trade (a b c d : ℕ) (B : ℝ) (hB : 0 ≤ B) (h : b+c ≤ a+d) :
    dy a * (2^b*B) ≤ 2^d*(dy c*B) := by
  have t : dy a * 2^b ≤ 2^d*dy c := by
    unfold dy
    rw [one_div_pow,one_div_pow,one_div_mul_eq_div,mul_one_div,
      div_le_div_iff₀ (by positivity) (by positivity),← pow_add,← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  rw [← mul_assoc,← mul_assoc]
  exact mul_le_mul_of_nonneg_right t hB

-- Below the diagonal the square-substitution band has two powers of the level.
theorem nearP (e : Bool) (n : ℕ) :
    poly e.toNat (n+1) (n+2) = (n+1)*2^n + e.toNat*2^(n+1) := by
  cases e <;> simp [poly,Finset.sum_range_succ,Nat.choose_one_right,
    show n+2-(n+1) = 1 by omega]

theorem pullLow (e : Bool) (q a : ℕ) (h : a < q) (hq : 2 ≤ q) :
    ‖pull e q a‖ ≤ dy (2*q-3) := by
  unfold pull
  split
  · rw [norm_zero]; exact (dypos _).le
  obtain ⟨n,rfl⟩ : ∃ n, q = n+2 := ⟨q-2,by omega⟩
  by_cases u : a = n+1
  · subst u
    have t : ((poly e.toNat (n+1) (n+2) : ℕ) : K)*2^(tri (n+2)-tri (n+1)) =
        ((n+1+2*e.toNat : ℕ) : K)*2^(2*n+1) := by
      rw [nearP,show tri (n+2)-tri (n+1) = n+1 by rw [tri]; omega]
      push_cast
      ring
    rw [t]
    exact dec _ _ _ (by omega)
  · apply dec
    have := mono a n (by omega)
    rw [tri,tri]
    omega

theorem pullDiag (e : Bool) (q : ℕ) : pull e q q = 2^q := by
  simp [pull,show ¬2*q+1 < q by omega,diagP]

def lineSum (A : Band) (u : ℕ → K) (k : ℕ) : K :=
  ∑ i ∈ Finset.range (k+2), A.coeff k i * u i

theorem lineBound (A : Band) (u : ℕ → K) (k : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (h : ∀ i ≤ k+1, ‖u i‖ ≤ b) : ‖lineSum A u k‖ ≤ b := by
  apply sumBound _ _ _ hb
  intro i hi
  rw [norm_mul]
  exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans
    (h i (Nat.le_of_lt_succ (Finset.mem_range.mp hi)))

theorem lineScale (A : Band) (c : K) (u : ℕ → K) (k : ℕ) :
    lineSum A (fun i => c*u i) k = c*lineSum A u k := by
  simp only [lineSum,Finset.mul_sum,mul_left_comm]

theorem lineSub (A : Band) (u v : ℕ → K) (k : ℕ) :
    lineSum A u k - lineSum A v k = lineSum A (fun i => u i-v i) k := by
  simp only [lineSum,mul_sub,Finset.sum_sub_distrib]

theorem rowFirst (A B : Band) (x : F) (n k : ℕ) :
    (tensor A B).op x (n,k) =
    ∑ a ∈ Finset.range (n+2), A.coeff n a * lineSum B (slice true x a) k := by
  change (tensor A B).run x (n,k) = _
  simp only [Kernel.run,tensor,lineSum,slice,point,↓reduceIte,Finset.sum_product,
    Finset.mul_sum,mul_assoc]

theorem colFirst (A B : Band) (x : F) (n k : ℕ) :
    (tensor A B).op x (k,n) =
    ∑ a ∈ Finset.range (n+2), B.coeff n a * lineSum A (slice false x a) k := by
  change (tensor A B).run x (k,n) = _
  simp only [Kernel.run,tensor,lineSum,slice,point,Bool.false_eq_true,↓reduceIte,
    Finset.sum_product_right,Finset.mul_sum,mul_assoc,mul_left_comm]

theorem envSlice {h : F} {B : ℝ} (hB : 0 ≤ B) (env : envelope h B) (r : Bool)
    (n k m : ℕ) (hn : n ≤ m) (hk : k ≤ m) : ‖slice r h n k‖ ≤ 2^m*B :=
  (env _).trans (raiseEnv _ _ (by cases r <;> simp [rad,point] <;> omega) B hB)

-- One normal application of P keeps the same line, with weight 2^q.
theorem normalPull {h : F} {B : ℝ} (hB : 0 ≤ B) (env : envelope h B) (r d : Bool)
    (A : Band) (q k : ℕ) (hq : 8 ≤ q) (hk : k ≤ 6) :
    ‖∑ a ∈ Finset.range (q+2), pull d q a * lineSum A (slice r h a) k -
      lineSum A (fun i => 2^q*slice r h q i) k‖ ≤ 2^10*(dy q*B) := by
  rw [Finset.sum_range_succ,localP d q (q+1) (by omega),zero_mul,add_zero,
    Finset.sum_range_succ,pullDiag,lineScale,add_sub_cancel_right]
  apply sumBound _ _ _ (mul_nonneg (by positivity) (mul_nonneg (dypos _).le hB))
  intro a ha
  have ha := Finset.mem_range.mp ha
  rw [norm_mul]
  exact (mul_le_mul (pullLow d q a ha (by omega))
    (lineBound A _ k (2^(q-1)*B) (by positivity)
      (fun i hi => envSlice hB env r a i _ (by omega) (by omega)))
    (norm_nonneg _) (dypos _).le).trans (trade _ _ _ _ _ hB (by omega))

def axisPart (d : Bool) (u : ℕ → K) (k : ℕ) : K :=
  ∑ a ∈ Finset.range (k+1), tau (k-a,0)*2^(a*(k-a)) * lineSum (J d) u a

def force (r d : Bool) (u : ℕ → K) (k : ℕ) : K :=
  if r then 3/2*lineSum (P d) u k else lineSum (P d) u k + axisPart d u k

theorem convOne (a b k q : ℕ) (ha : a ≤ k) (hb : b ≤ q) :
    convEntry tau (k,q) (a,b) = tau (k-a,q-b)*2^(a*(k-a)+b*(q-b)) := by
  rw [convEntry,ite_eq_left (show ((a,b):Grid) ≤ (k,q) from ⟨ha,hb⟩)]
  rfl

theorem tauFar (i q : ℕ) : ‖tau (i,q)‖ ≤ dy (q-3) :=
  (decays (i,q)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by simp))
theorem tauFarX (i q : ℕ) : ‖tau (q,i)‖ ≤ dy (q-3) :=
  (decays (q,i)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by simp))

theorem weighted (t : K) (ht : ‖t‖ ≤ 1) (n r : ℕ) (h : r ≤ n) : ‖t*2^n‖ ≤ dy r := by
  rw [norm_mul,norm_pow,normTwo]
  exact (mul_le_of_le_one_left (by positivity) ht).trans
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) h)

theorem weightLe (t : K) (n : ℕ) (b : ℝ) (h : ‖t‖ ≤ b) : ‖t*2^n‖ ≤ b := by
  rw [norm_mul,norm_pow,normTwo]
  exact (mul_le_of_le_one_right (norm_nonneg _)
    (pow_le_one₀ (by norm_num) (by norm_num))).trans h

theorem spread (b q : ℕ) (h : 1 ≤ b) (hb : b < q) : q-1 ≤ b*(q-b) := by
  obtain ⟨c,rfl⟩ : ∃ c, b = c+1 := ⟨b-1,by omega⟩
  obtain ⟨d,rfl⟩ : ∃ d, q = c+1+(d+1) := ⟨q-c-2,by omega⟩
  rw [Nat.add_sub_cancel_left]
  have t : (c+1)*(d+1) = c*d+c+d+1 := by ring
  omega

-- Columns. The normal coordinate is the second one.
theorem colConv {h : F} {B : ℝ} (hB : 0 ≤ B) (env : envelope h B) (e f : Bool)
    (q k : ℕ) (hq : 8 ≤ q) (hk : k ≤ 6) :
    ‖(convolution tau unit).op ((tensor (J e) (P f)).op h) (k,q) -
      axisPart e (fun i => 2^q*slice false h q i) k‖ ≤ 2^10*(dy q*B) := by
  have pos : 0 ≤ 2^10*(dy q*B) := mul_nonneg (by positivity) (mul_nonneg (dypos _).le hB)
  let y := (tensor (J e) (P f)).op h
  have eq : (convolution tau unit).op y (k,q) = ∑ a ∈ Finset.range (k+1),
      ∑ b ∈ Finset.range (q+1), convEntry tau (k,q) (a,b) * y (a,b) := by
    change (convolution tau unit).run y (k,q) = _
    simp only [Kernel.run,convolution,Finset.sum_product]
  change ‖(convolution tau unit).op y (k,q) - _‖ ≤ _
  rw [eq,axisPart,← Finset.sum_sub_distrib]
  apply sumBound _ _ _ pos
  intro a ha
  have ha := Finset.mem_range.mp ha
  rw [Finset.sum_range_succ,add_sub_assoc]
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · apply sumBound _ _ _ pos
    intro b hb
    have hb := Finset.mem_range.mp hb
    have g : ‖convEntry tau (k,q) (a,b)‖ ≤ dy (q-3) := by
      rw [convOne _ _ _ _ (by omega) (by omega)]
      by_cases z : b = 0
      · subst b
        exact weightLe _ _ _ (tauFar _ _)
      · have := spread b q (by omega) hb
        exact weighted _ ((coord _ _).trans unit) _ _ (by omega)
    have w : ‖y (a,b)‖ ≤ 2^7*B := by
      apply (Fast.scaledJP e f h B hB env (a,b)).trans
      rw [← mul_assoc,← pow_succ]
      exact raiseEnv _ _ (by simp only; omega) B hB
    rw [norm_mul]
    exact (mul_le_mul g w (norm_nonneg _) (dypos _).le).trans
      (trade _ _ _ _ _ hB (by omega))
  · rw [convOne _ _ _ _ (by omega) le_rfl,Nat.sub_self,mul_zero,add_zero,← mul_sub,norm_mul]
    apply (mul_le_of_le_one_left (norm_nonneg _)
      (weightLe _ _ _ ((coord _ _).trans unit))).trans
    change ‖(tensor (J e) (P f)).op h (a,q) - _‖ ≤ _
    rw [colFirst]
    exact normalPull hB env false f (J e) q a hq (by omega)

theorem tauOne (d : ℕ) (h : 0 < d) : tau (1,d) = 0 := by
  obtain ⟨n,rfl⟩ : ∃ n, d = n+1 := ⟨d-1,by omega⟩
  change coeff (1,n+1)*_ = _
  rw [linearX,zero_mul]

theorem axisOne : tau (1,0) = 1 := by
  change coeff (1,0)*2^wt (1,0) = (1:K)
  rw [axis,epsEq]
  norm_num [wt,tri,epsStep]

-- Rows. The normal coordinate is the first one, and the line next to the
-- diagonal contributes one half of the pulled line.
theorem rowConv {h : F} {B : ℝ} (hB : 0 ≤ B) (env : envelope h B) (e f : Bool)
    (q k : ℕ) (hq : 9 ≤ q) (hk : k ≤ 6) :
    ‖(convolution tau unit).op ((tensor (J e) (P f)).op h) (q,k) -
      1/2*lineSum (P f) (fun i => 2^q*slice true h q i) k‖ ≤ 2^10*(dy q*B) := by
  have pos : 0 ≤ 2^10*(dy q*B) := mul_nonneg (by positivity) (mul_nonneg (dypos _).le hB)
  let y := (tensor (J e) (P f)).op h
  have eq : (convolution tau unit).op y (q,k) = ∑ a ∈ Finset.range (q+1),
      ∑ b ∈ Finset.range (k+1), convEntry tau (q,k) (a,b) * y (a,b) := by
    change (convolution tau unit).run y (q,k) = _
    simp only [Kernel.run,convolution,Finset.sum_product]
  change ‖(convolution tau unit).op y (q,k) - _‖ ≤ _
  rw [eq]
  obtain ⟨m,rfl⟩ : ∃ m, q = m+1 := ⟨q-1,by omega⟩
  have top : ∑ b ∈ Finset.range (k+1), convEntry tau (m+1,k) (m+1,b) * y (m+1,b) = 0 := by
    apply Finset.sum_eq_zero
    intro b hb
    have hb := Finset.mem_range.mp hb
    rw [convOne _ _ _ _ le_rfl (by omega),Nat.sub_self,divX,zero_mul,zero_mul]
  have next : ∑ b ∈ Finset.range (k+1), convEntry tau (m+1,k) (m,b) * y (m,b) =
      2^m*y (m,k) := by
    rw [Finset.sum_range_succ,Finset.sum_eq_zero,zero_add,
      convOne _ _ _ _ (by omega) le_rfl]
    · simp [axisOne]
    · intro b hb
      have hb := Finset.mem_range.mp hb
      rw [convOne _ _ _ _ (by omega) (by omega),Nat.add_sub_cancel_left,
        tauOne _ (by omega),zero_mul,zero_mul]
  rw [Finset.sum_range_succ,top,add_zero,Finset.sum_range_succ,next,add_sub_assoc]
  apply (Padic.nonarchimedean _ _).trans
  apply max_le
  · apply sumBound _ _ _ pos
    intro a ha
    have ha := Finset.mem_range.mp ha
    apply sumBound _ _ _ pos
    intro b hb
    have hb := Finset.mem_range.mp hb
    have w : ‖y (a,b)‖ ≤ 2^(a+1)*B := by
      apply (Fast.scaledJP e f h B hB env (a,b)).trans
      rw [← mul_assoc,← pow_succ]
    rw [norm_mul,convOne _ _ _ _ (by omega) (by omega)]
    by_cases z : a = 0
    · subst a
      exact (mul_le_mul (weightLe _ _ _ (tauFarX _ _)) w (norm_nonneg _)
        (dypos _).le).trans (trade _ _ _ _ _ hB (by omega))
    · have s := spread a m (by omega) ha
      have t : a*(m+1-a) = a*(m-a)+a := by
        rw [show m+1-a = m-a+1 by omega,Nat.mul_succ]
      exact (mul_le_mul (weighted _ ((coord _ _).trans unit) _ _ le_rfl) w (norm_nonneg _)
        (dypos _).le).trans (trade _ _ _ _ _ hB (by omega))
  · change ‖2^m*(tensor (J e) (P f)).op h (m,k) - _‖ ≤ _
    rw [rowFirst,Finset.sum_range_succ]
    change ‖2^m*(_ + j e m (m+1) * _) - _‖ ≤ _
    rw [jshift,one_mul,lineScale,pow_succ,mul_add,
      show (1/2:K)*(2^m*2*lineSum (P f) (slice true h (m+1)) k) =
        2^m*lineSum (P f) (slice true h (m+1)) k by ring,add_sub_cancel_right,Finset.mul_sum]
    apply sumBound _ _ _ pos
    intro a ha
    have ha := Finset.mem_range.mp ha
    rw [← mul_assoc,norm_mul]
    have g : ‖(2:K)^m*(J e).coeff m a‖ ≤ dy (m+(m-2)) := by
      rw [norm_mul,norm_pow,normTwo,dy,pow_add]
      exact mul_le_mul_of_nonneg_left (jdec e m a _ (by omega) (by omega)) (by positivity)
    exact (mul_le_mul g (lineBound (P f) _ k (2^m*B) (by positivity)
      (fun i hi => envSlice hB env true a i _ (by omega) (by omega)))
      (norm_nonneg _) (dypos _).le).trans (trade _ _ _ _ _ hB (by omega))

theorem localForce {h : F} {B : ℝ} (hB : 0 ≤ B) (env : envelope h B) (r e f : Bool)
    (q k : ℕ) (hq : 9 ≤ q) (hk : k ≤ 6) :
    ‖slice r (Fast.leak e f h) q k -
      force r (along r e f) (fun i => 2^q*slice r h q i) k‖ ≤ 2^10*(dy q*B) := by
  cases r
  · change ‖(tensor (P e) (P f)).op h (k,q) +
      (convolution tau unit).op ((tensor (J e) (P f)).op h) (k,q) -
      (lineSum (P e) _ k + axisPart e _ k)‖ ≤ _
    rw [add_sub_add_comm]
    apply (Padic.nonarchimedean _ _).trans
    apply max_le _ (colConv hB env e f q k (by omega) hk)
    rw [colFirst]
    exact normalPull hB env false f (P e) q k (by omega) hk
  · change ‖(tensor (P e) (P f)).op h (q,k) +
      (convolution tau unit).op ((tensor (J e) (P f)).op h) (q,k) -
      3/2*lineSum (P f) _ k‖ ≤ _
    rw [show ∀ t : K, 3/2*t = t+1/2*t by intro t; ring,add_sub_add_comm]
    apply (Padic.nonarchimedean _ _).trans
    apply max_le _ (rowConv hB env e f q k hq hk)
    rw [rowFirst]
    exact normalPull hB env true e (P f) q k (by omega) hk

-- Pure evolution moves the normalized line down by one and halves it.
theorem moveFast {h : F} {B : ℝ} (hB : 0 ≤ B) (env : envelope h B) (r e f : Bool)
    (m k : ℕ) (hm : 8 ≤ m) (hk : k ≤ 6) :
    ‖2^m*slice r (Fast.pureStep e f h) m k -
      1/2*action (along r e f) (fun i => 2^(m+1)*slice r h (m+1) i) k‖ ≤
      2^3*(dy (m+1)*B) := by
  have s := lineScale (J (along r e f)) (2^(m+1)) (slice r h (m+1)) k
  change action _ _ k = _*action _ _ k at s
  rw [s,Fast.pureStep,tensorAction,Finset.sum_range_succ,jshift,one_mul,mul_add,
    show ∀ t : K, 1/2*(2^(m+1)*t) = 2^m*t by intro t; rw [pow_succ]; ring,
    add_sub_cancel_right,Finset.mul_sum]
  apply sumBound _ _ _ (mul_nonneg (by positivity) (mul_nonneg (dypos _).le hB))
  intro a ha
  have ha := Finset.mem_range.mp ha
  rw [← mul_assoc,norm_mul]
  have g : ‖(2:K)^m*j (normal r e f) m a‖ ≤ dy (m+(m-2)) := by
    rw [norm_mul,norm_pow,normTwo,dy,pow_add]
    exact mul_le_mul_of_nonneg_left (jdec _ m a _ (by omega) (by omega)) (by positivity)
  exact (mul_le_mul g (actionBound _ _ k (2^m*B) (by positivity)
    (fun i hi => envSlice hB env r a i _ (by omega) (by omega)))
    (norm_nonneg _) (dypos _).le).trans (trade _ _ _ _ _ hB (by omega))

theorem forceBound (r d : Bool) (u v : ℕ → K) (k : ℕ) (b : ℝ) (hb : 0 ≤ b)
    (h : ∀ i ≤ k+1, ‖u i-v i‖ ≤ b) : ‖force r d u k - force r d v k‖ ≤ 2*b := by
  have p := lineBound (P d) _ k b hb h
  rw [← lineSub] at p
  have half : ‖(3/2:K)‖ ≤ 2 := by
    rw [norm_div,normTwo]
    have t : ‖(3:K)‖ ≤ 1 := by simpa using Padic.norm_int_le_one (p:=2) 3
    linarith
  cases r
  · simp only [force,Bool.false_eq_true,↓reduceIte]
    rw [add_sub_add_comm]
    apply (Padic.nonarchimedean _ _).trans
    apply max_le (p.trans (by linarith))
    rw [axisPart,axisPart,← Finset.sum_sub_distrib]
    apply sumBound _ _ _ (by positivity)
    intro a ha
    have ha := Finset.mem_range.mp ha
    rw [← mul_sub,norm_mul,lineSub]
    exact (mul_le_of_le_one_left (norm_nonneg _)
      (weightLe _ _ _ ((coord _ _).trans unit))).trans
      ((lineBound _ _ a b hb (fun i hi => h i (by omega))).trans (by linarith))
  · simp only [force,↓reduceIte]
    rw [← mul_sub,norm_mul]
    exact mul_le_mul half p (norm_nonneg _) (by norm_num)
end
end Jet
