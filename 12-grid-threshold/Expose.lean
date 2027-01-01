import Silence
namespace Gasket.Machine
open Sheet SeedProof Settlement
variable {n : Nat}
abbrev Data (n : Nat) := Orders n → Nat
def M (n : Nat) := 2^(n+1)
def cur (hn : 2 ≤ n) (j : Nat) (le : j ≤ n) : Fin n :=
  ⟨if j=n then 0 else j,by split <;> omega⟩
def val (hn : 2 ≤ n) (d : Vec n) (x : State n) (j : Nat) (le : j ≤ n) :=
  before d x j (cur hn j le)
def pool : Nat → Data n → Data n
| 0, f => f
| j+1, f => fun y => if h : j < n then
    pool j f (putAt y ⟨j,h⟩ 0) + pool j f (putAt y ⟨j,h⟩ 1) else 0
def pair (k : Fin n) (f : Data n) : Data n :=
  fun y => f (putAt y k 0) + f (putAt y k 1)

theorem move (k : Fin n) (j : Nat) (le : j ≤ k.val) (f : Data n) (y : Orders n) :
    pool j (pair k f) y = pair k (pool j f) y := by
  induction j generalizing y with
  | zero => rfl
  | succ j ih =>
    let i : Fin n := ⟨j,by omega⟩
    have swap (a b : Nat) : putAt (putAt y k a) i b = putAt (putAt y i b) k a := by
      funext l; have ne : k ≠ i := by intro e; have z : k.val = j := congrArg Fin.val e; omega
      unfold putAt; grind
    have eq (g : Data n) (u : Orders n) : pool (j+1) g u = pair i (pool j g) u := by
      simp only [pool,show j < n by omega,dite_true]; rfl
    rw [eq]
    change pool j (pair k f) (putAt y i 0) + pool j (pair k f) (putAt y i 1) = _
    rw [ih (by omega),ih (by omega)]
    simp only [pair,eq,swap]
    omega

theorem modadd {a b c d m : Nat} (h : a%m = b%m) (g : c%m = d%m) :
    (a+c)%m = (b+d)%m := by rw [Nat.add_mod,h,g,← Nat.add_mod]

theorem pool_eq (j : Nat) (f g : Data n) (y : Orders n)
    (h : ∀ z : Orders n, (∀ i, if i.val < j then z i ≤ 1 else z i = y i) →
      f z % M n = g z % M n) : pool j f y % M n = pool j g y % M n := by
  induction j generalizing y with
  | zero => exact h y (by simp)
  | succ j ih =>
    rw [pool,pool]
    split
    · apply modadd <;> apply ih <;> intro z hz <;> apply h <;> intro i <;>
        have a := hz i <;> unfold putAt at a <;> grind
    · rfl

theorem scale (j : Nat) (f : Data n) (c : Nat) (y : Orders n) :
    pool j (fun z => c*f z) y = c * pool j f y := by
  induction j generalizing y with
  | zero => rfl
  | succ j ih => simp only [pool,ih]; split <;> simp [Nat.mul_add]

def tail (n j : Nat) (i : Fin n) := if i.val < j then 0 else 1
theorem tail_sum (j : Nat) (hj : j ≤ n) : sum (tail n j) = n-j := by
  induction j with
  | zero =>
    have aux (l : List (Fin n)) : (l.map (tail n 0)).sum = l.length := by
      induction l with
      | nil => rfl
      | cons a l ih => rw [List.map_cons,List.sum_cons,ih]; simp [tail,Nat.add_comm]
    simp [sum,aux]
  | succ j ih =>
    let k : Fin n := ⟨j,by omega⟩
    have a := ih (by omega)
    rw [take_out _ k] at a
    have eq : (fun i => if i=k then 0 else tail n j i) = tail n (j+1) := by
      funext i; unfold tail k; grind
    rw [eq,show tail n j k = 1 by simp [tail,k]] at a
    omega

theorem light (p : Nat) (l : Fin n) (act : ∀ i, gap p l i = 0) (j : Nat) (hj : j ≤ n)
    (y : Orders n) (hy : ∀ i : Fin n, y i ≤ if i.val < j then 1 else 2) :
    weight p l y ≤ n-j := by
  rw [← tail_sum j hj]
  apply sum_le
  intro i; rw [act,Nat.add_zero]
  apply Nat.le_trans (mono (hy i))
  unfold tail; split <;> decide

theorem lift_dvd {a j : Nat} (w : Nat) (hw : w ≤ n-j) (_hj : j ≤ n)
    (ha : 2^(n+1-w) ∣ a) : M n ∣ 2^(n-j) * a := by
  have h := Nat.mul_dvd_mul_left (2^(n-j)) ha
  rw [← Nat.pow_add] at h
  exact Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) h

theorem dropCopy (a b c m : Nat) (dv : m ∣ c*a) :
    (c*(a+b))%m = (c*b)%m := by
  rw [Nat.mul_add,Nat.add_mod,Nat.mod_eq_zero_of_dvd dv,Nat.zero_add,Nat.mod_mod]

theorem putAt_self (y : Orders n) (k : Fin n) (t : Nat) : putAt y k t k = t := by simp [putAt]

theorem active (hn : 2 ≤ n) (d : Vec n) (x : State n) (p : layer 0 n x)
    (q : quiet (n+1) x d) (r : ready x) (k : Fin n) (y : Orders n)
    (j : Nat) (hj : j ≤ n) (hy : ∀ i : Fin n, y i ≤ if i.val < j then 1 else 2) :
    (2^(n-j) * val hn d x (k.val+1) (by omega) y) % M n =
    (2^(n-j) * row true (y k) (d k) (fun t => before d x k.val k (putAt y k t))) % M n := by
  let l := cur hn (k.val+1) (by omega)
  have e : inc n k.val = l.val := rfl
  have ne : l.val ≠ if k.val = n then 0 else k.val := by
    unfold l cur; dsimp; grind
  have deep' := deeper x d p q k.val (by omega) l ne (.inr r)
  have z := copy_bound k l (d k) _ _ deep' y
  have g (i : Fin n) : gap (k.val+1) l i = 0 := by unfold gap l cur; dsimp; grind
  have h := lift_dvd _ (light _ l g j hj y hy) hj z
  change (2^(n-j) * before d x (k.val+1) l y) % M n = _
  rw [before,dite_eq_left k.isLt]
  simp only [axis,e,ite_true]
  exact dropCopy _ _ _ _ h

theorem zeros (hn : 2 ≤ n) (x : State n) (p : layer 0 n x)
    (q : quiet (n+1) x nilv) (r : ready x) (j : Nat) (hj : j ≤ n) :
    (2^(n-j) * pool j (val hn nilv x j hj) (fun _ => 2)) % M n =
    (2^n * x ⟨0,by omega⟩ (fun _ => 2)) % M n := by
  induction j with
  | zero =>
    have e : cur hn 0 hj = ⟨0,by omega⟩ := by apply Fin.ext; simp [cur,show 0 ≠ n by omega]
    simp [pool,val,e,before]
  | succ j ih =>
    let k : Fin n := ⟨j,hj⟩
    let f := val hn nilv x (j+1) hj
    have eq : pool (j+1) f (fun _ => 2) = pool j (pair k f) (fun _ => 2) := by
      rw [move k j (by exact Nat.le_refl _)]; simp only [pool,show j<n by omega,dite_true]; rfl
    rw [← ih (by omega),eq,← scale,← scale]
    apply pool_eq
    intro y hy
    have bd (t : Nat) (ht : t ≤ 1) (i : Fin n) :
        putAt y k t i ≤ if i.val < j+1 then 1 else 2 := by
      have a := hy i
      unfold putAt k; grind
    have a := active hn nilv x p q r k _ (j+1) hj (bd 0 (by decide))
    have b := active hn nilv x p q r k _ (j+1) hj (bd 1 (by decide))
    have put (t u : Nat) : putAt (putAt y k t) k u = putAt y k u := by
      funext i; by_cases e : i=k <;> simp [putAt,e]
    have ret : putAt y k 2 = y := by
      funext i; have h := hy i; unfold putAt k; grind
    let g := before (nilv : Vec n) x j k
    have dv := partial_layer nilv x n j (by omega) p k (putAt y k 1)
    have wt := light j k (activeGap k) (j+1) hj _ (bd 1 (by decide))
    have dv' := lift_dvd (n:=n) (j:=j+1) (weight j k (putAt y k 1)) wt hj
      (a:=2*g (putAt y k 1)) (by
        rw [show n+1-weight j k (putAt y k 1) = (n-weight j k (putAt y k 1))+1 by omega,
          Nat.pow_succ,Nat.mul_comm 2]
        exact Nat.mul_dvd_mul dv (Nat.dvd_refl _))
    have e : cur hn j (by omega) = k := by apply Fin.ext; simp [cur,k,show j ≠ n by omega]
    rw [pair,Nat.mul_add]
    refine (modadd a b).trans ?_
    have pow : 2^(n-j) = 2^(n-(j+1))*2 := by rw [← Nat.pow_succ,show (n-(j+1)).succ=n-j by omega]
    simp only [putAt_self, row,shift,put,ret,nilv,Bool.false_eq_true,ite_true,ite_false,Nat.add_zero]
    rw [pow]
    change (2^(n-(j+1))*g (putAt y k 1) + 2^(n-(j+1))*(g y+(g y+g (putAt y k 1)))) % M n = _
    rw [← Nat.mul_add,show g (putAt y k 1)+(g y+(g y+g (putAt y k 1))) =
      2*g (putAt y k 1)+2*g y by omega,dropCopy _ _ _ _ dv',Nat.mul_assoc]
    simp only [val,e,g]

theorem ones (hn : 2 ≤ n) (x : State n) (p : layer 0 n x)
    (q : quiet (n+1) x allv) (r : ready x) (j : Nat) (hj : j ≤ n)
    (y : Orders n) (hy : ∀ i, y i ≤ 1) (lo : ∀ i : Fin n, i.val < j → y i = 0) :
    val hn allv x j hj y % M n = pool j (x ⟨0,by omega⟩) y % M n := by
  induction j generalizing y with
  | zero =>
    have e : cur hn 0 hj = ⟨0,by omega⟩ := by apply Fin.ext; simp [cur,show 0 ≠ n by omega]
    simp [pool,val,e,before]
  | succ j ih =>
    let k : Fin n := ⟨j,hj⟩
    have eq : cur hn j (by omega) = k := by apply Fin.ext; simp [cur,k,show j ≠ n by omega]
    have a := active hn allv x p q r k y n (by omega) (fun i => by simpa [i.isLt] using hy i)
    have zero : y k = 0 := lo k (Nat.lt_succ_self j)
    have b (i : Nat) (hi : i ≤ 1) :
        before allv x j k (putAt y k i) % M n = pool j (x ⟨0,by omega⟩) (putAt y k i) % M n := by
      have h := ih (by omega) (putAt y k i)
        (by intro l; unfold putAt; split; exact hi; exact hy _)
        (by intro l hl; have ne : l ≠ k := by intro e; subst l; exact Nat.lt_irrefl _ hl
            simp [putAt,ne,lo l (by omega)])
      simpa [val,eq] using h
    simp only [Nat.sub_self,Nat.pow_zero,Nat.one_mul,zero,row,allv,ite_true] at a
    refine a.trans ?_
    simp only [pool,show j<n by omega,dite_true]
    rw [Nat.add_comm]
    exact modadd (b 0 (by decide)) (b 1 (by decide))
end Gasket.Machine
