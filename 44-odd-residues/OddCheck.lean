import OddRows
import OddTables

/-!
# The finite part of Proposition 8.9, modulo 8

One settling word and the digit pairs `(0,0)`, `(0,1)`, `(1,0)` serve every `b = 2 mod 4`.
-/

open Finset Conant OddGasket

namespace OddTab

/-- `kap` modulo 8 for `b = 4q+2`, orders at most 4. -/
def K (q e i j : ℕ) : ℕ := (kT.getD q []).getD (25 * e + 5 * i + j) 0
def J (q e i j : ℕ) : ℕ := match i with
  | 0 => K q e 0 (j + 1)
  | i + 1 => (K q e (i + 1) (j + 1) + 7 * K q e i j) % 8

abbrev R := ℕ → ℕ → ℕ → ℕ
def lit (L : List (List ℕ)) (q : ℕ) : R := fun k a c => (L.getD q []).getD (16 * k + 4 * a + c) 0
def s4 (f : ℕ → ℕ) : ℕ := (f 0 + f 1 + f 2 + f 3) % 8

/-- One digit pair, first along one axis, then along the other. -/
def st1 (q e f : ℕ) (r : R) : R := fun k l i =>
  match k with
  | 0 => s4 fun c => s4 (fun a => r 0 a c * K q e l a) * K q f i c + s4 (fun a => r 0 a c * J q e l a) * J q f i c
      + s4 (fun a => r 1 a c * J q e l a) * K q f i c
  | _ => s4 fun c => s4 (fun a => r 0 a c * K q e l a) * J q f i c + s4 (fun a => r 1 a c * K q e l a) * K q f i c

def wd (q : ℕ) : List (ℕ × ℕ) → R → R
  | [], r => r
  | d :: ds, r => st1 q d.1 d.2 (wd q ds r)

def same (r s : R) : Bool := (List.range 2).all fun k => (List.range 4).all fun l => (List.range 4).all fun i => r k l i == s k l i
def z : R := fun k a c => if k = 0 ∧ a = 2 ∧ c = 2 then 1 else 0
def W := Eight.settle
def times (m : ℕ) (r : R) : R := fun k a c => m * r k a c % 8

def settleOK (q : ℕ) : Bool :=
  same (wd q W z) (lit r1 q) && same (wd q W (lit r1 q)) (lit r2 q) && same (wd q W (lit r2 q)) (lit r3 q)
    && same (wd q W (lit r3 q)) (lit r3 q)
def testOK (A B : List (List ℕ)) (e f m q : ℕ) : Bool :=
  same (wd q W (st1 q e f (lit r3 q))) (lit A q) && same (wd q W (lit A q)) (lit B q)
    && same (wd q W (lit B q)) (times m (lit r3 q))

theorem settle_ok : ∀ q < 8, settleOK q = true := by decide +kernel
theorem test1 : ∀ q < 8, testOK a1 a2 0 0 1 q = true := by decide +kernel
theorem test3 : ∀ q < 8, testOK b1 b2 0 1 3 q = true := by decide +kernel
theorem test7 : ∀ q < 8, testOK c1 c2 1 0 7 q = true := by decide +kernel
end OddTab
