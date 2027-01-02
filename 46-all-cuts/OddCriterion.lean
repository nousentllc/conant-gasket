import OddMix
open Filter
open scoped Topology
namespace OddWalk
variable {D X : Type} [AddCommGroup X]
variable {s : X} {G : X → Prop} {d : D → X →+ X} {l m n : ℕ} {F : X →+ X}

/-- A word of common length l with a prescribed return factor modulo eight. -/
def Test (d : D → X →+ X) (F : X →+ X) (s : X) (l c : ℕ) :=
  ∃ B : X →+ X, (∀ v, Path d l v (B v)) ∧ Same 8 (F (B (F s))) (c • F s)

theorem threeFactors {R : ℕ → ℕ → Prop}
    (cat : ∀ {a b i j}, R a i → R b j → R (a+b) (i*j))
    (obtainFactor : ∀ c ∈ ({1,3,7} : Finset ℕ), ∃ a, R l a ∧ a ≡ c [MOD 8]) :
    OddLift.Covers R (l+l) 8 := by
  obtain ⟨a,ha,h1⟩ := obtainFactor 1 (by decide)
  obtain ⟨b,hb,h3⟩ := obtainFactor 3 (by decide)
  obtain ⟨c,hc,h7⟩ := obtainFactor 7 (by decide)
  intro t ht
  rw [Nat.odd_iff] at ht
  rcases (show t % 8 = 1 ∨ t % 8 = 3 ∨ t % 8 = 5 ∨ t % 8 = 7 by omega)
    with h|h|h|h
  · exact ⟨_,cat ha ha,(h1.mul h1).trans (show 1*1%8 = t%8 by omega)⟩
  · exact ⟨_,cat ha hb,(h1.mul h3).trans (show 1*3%8 = t%8 by omega)⟩
  · exact ⟨_,cat hb hc,(h3.mul h7).trans (show 3*7%8 = t%8 by omega)⟩
  · exact ⟨_,cat ha hc,(h1.mul h7).trans (show 1*7%8 = t%8 by omega)⟩

theorem commonTime (h : Reset F s G) (kill : ∀ t : X, (2^(n+1) : ℕ) • t = 0)
    (closed : ∀ i v, G v → G (d i v)) (p : ∀ v, Path d m v (F v))
    (tests : ∀ c ∈ ({1,3,7} : Finset ℕ), Test d F s l c) :
    ∃ u N, G u ∧ ∀ v, G v → Path d N v u := by
  have getFactor (c : ℕ) (hc : c ∈ ({1,3,7} : Finset ℕ)) :
      ∃ a, Returns d (F^[n+1] s) (l+(n+1)*m) a ∧ a ≡ c [MOD 8] := by
    obtain ⟨B,hB,t⟩ := tests c hc
    exact h.returnFactor kill closed p B hB t
  have cover := threeFactors (fun u v => concat u v) getFactor
  exact ⟨_,_,h.good (n+1),fun _ hv => h.common kill p cover hv⟩

/-- The abstract implication behind Proposition 8.9, for any observable in
    [0,1].  These are hypotheses on the row action, not certificate data. -/
theorem criterion [Fintype D] [Nonempty D]
    (h : Reset F s G) (kill : ∀ t : X, (2^(n+1) : ℕ) • t = 0)
    (closed : ∀ i v, G v → G (d i v)) (p : ∀ v, Path d m v (F v))
    (tests : ∀ c ∈ ({1,3,7} : Finset ℕ), Test d F s l c)
    (odd : ∀ k : ℕ, Odd k → G (k • s)) (f : X → ℝ) (b : Between G f 0 1) :
    ∃ c : ℝ, ∀ k : ℕ, Odd k →
      Tendsto (fun n => (avg d)^[n] (fun y => f (k • y)) s) atTop (𝓝 c) := by
  obtain ⟨u,N,hu,go⟩ := commonTime h kill closed p tests
  exact oddInvariant closed hu go b odd
end OddWalk
