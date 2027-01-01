import Mono
import Ordered
import Unordered
namespace Atlas
open Lineage.Histogram
def radix (j : Nat) := 2^(56*j)
def amount (v i : Nat) := get 56 v i
def combine (c : Sample) (v : Nat) (f : Nat → List Nat) :=
  ((List.range c.types.width).map (fun i => amount v i * ((f i).map radix).sum)).sum
def transfer (v : Nat) := combine D1.spec v (outputs D1.ordered)
def collect (v : Nat) := combine D1.spec v (fun i => [grouping D1.g D1.ordered D1.free i])
def vector : Nat → Nat
| 0 => 1
| n+1 => transfer (vector n)
def binsAt (v k n : Nat) (s : Sorter) :=
  (((List.range k).map fun j => amount v (col s.back j)).filter (· > 0)).map (· * 8^(17-n))
def checkData (v n : Nat) (a b : Data) (p r : Sorter) :=
  every (perm p 367) 367 && every (perm r 45) 45 &&
  binsAt v 367 n p == counts a && binsAt (collect v) 45 n r == counts b
end Atlas
