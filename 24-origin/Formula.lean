import TauSquare
import Residue
open Six Reach ReachBudget
namespace Cal

-- Integer arithmetic for the truncated window. All congruences are proved
-- afterwards, so these formulas use ordinary integer addition and multiplication.
abbrev Matrix := ℕ → ℕ → ℤ
def total (f : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => total f n + f n

def polyI (e i k : ℕ) : ℤ :=
  total (fun a => if i+a ≤ k then
    (↑(e.choose a * i.choose (k-i-a) * 2^(i-(k-i-a))) : ℤ) else 0) (e+1)

def ji (e : Bool) (k i : ℕ) : ℤ :=
  if 2*i < k then 0 else if i = k+1 then 1 else
  if i = 0 then (e.toNat : ℤ) else
  polyI (1+e.toNat) (i-1) k * 2^(tri k-tri i)
def pi (e : Bool) (k i : ℕ) : ℤ :=
  if 2*i+1 < k then 0 else polyI e.toNat i k * 2^(tri k-tri i)

def ten (A B x : Matrix) (k l : ℕ) : ℤ :=
  total (fun i => total (fun j =>
    if x i j = 0 then 0 else A k i * B l j * x i j) (l+2)) (k+2)

def cv (x : Matrix) (k l : ℕ) : ℤ :=
  total (fun i => total (fun j =>
    let a := table (k-i) (l-j)
    if a = 0 then 0 else a * 2^(i*(k-i)+j*(l-j)) * x i j) (l+1)) (k+1)

def letter (e f : Bool) (x : Matrix) (k l : ℕ) : ℤ :=
  ten (ji e) (ji f) x k l + ten (pi e) (pi f) x k l + cv (ten (ji e) (pi f) x) k l

def signed (x : Matrix) (k l : ℕ) : ℤ :=
  letter true true x k l - letter true false x k l -
  letter false true x k l + letter false false x k l

def readV (v : Residue.V) (i j : ℕ) : ℤ :=
  if h : i < 6 ∧ j < 6 then (v ⟨6*i+j,by omega⟩ : ℤ) else 0
end Cal
