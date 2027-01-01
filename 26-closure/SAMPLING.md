# Ten fixed observations at precision four

**Claim.** For histories from the binary blank picture, ten fixed suffix observations of the vertical count P modulo four suffice to predict P modulo four after every further suffix. Nine fixed suffix observations cannot do this. The history may have any finite length. A probe returns one residue modulo four. Neither adaptive sampling nor a Cartesian-product constraint is imposed in the proof of sufficiency. The lower bound addresses nonadaptive probes only.

This is a computer-assisted argument. [Direct.py](Direct.py) proves the finite premises by enumeration with assertions. [Ten.lean](Ten.lean) checks the last sum-free and counting steps given the collision implication. The calculation of the 3,503 states, their signatures and the collision implication is external to Lean. The older binary model has a separate [kernel proof of exactly 35 states](Census.lean).

## From the integer rule

Work directly with Conant.St.child in [Transfer.lean](../2-lean/ConantGasket/ConantGasket/Transfer.lean) and [the blank seed and snoc rule](../24-origin/Encode.lean). This argument does not require the analytic identification of the transfer orbit. Write d(i)=i(i−1)/2. Retain coordinates P(i,j) modulo 4 shifted right by d(i)+d(j) bits, and R(i,j) with exponent d(i+1)+d(j). Equivalently, with array index p in {0,1}, the modulus is

$$m(p,i,j)=2^{\max(0,2-d(i+p)-d(j))}.$$

Modulus one carries no information. Thirteen entries remain, six modulo four and seven modulo two. They form an additive group of order 524,288. A retained output at (k,l) uses only input indices i≤k+1, j≤l+1. The program evaluates the integer coefficient of each such input, including discarded entries. For each digit pair and each output, the program checks that the output modulus divides this coefficient times the input modulus. Hence the four maps descend to homomorphisms on the finite group. This proves the cutoff for every step by induction. Byte wraparound preserves congruence modulo two and four.

The program uses the binomial identity in Ink.binomialKap and the defining difference for jap. Breadth-first closure from both constant entries equal to one gives 3,503 states and stabilizes after depth nine. All assertions and the observed counts are in [residues.txt](receipts/residues.txt).

## Which states can P distinguish?

Let H send a group element to its 64 readings after all suffixes of length three. Row j uses the three base-four digits of j, most significant first, including leading zeros. Digit 2e+f denotes (e,f). The full-group kernel of H has four elements. Its generators toggle P(2,1) together with R(1,1), and P(2,0) together with R(1,0). The program checks each kernel element has P(0,0)=0 and remains in the kernel after each digit pair. Thus any two states with equal H are indistinguishable by every finite suffix, including the empty suffix. The converse holds because length-three words are themselves suffixes.

| Fixed suffix length | Reachable signatures |
|---|---:|
| 1 | 256 |
| 2 | 3,194 |
| 3 | 3,444 |
| 4 | 3,444 |

Indices **46, 2, 40, 38, 61, 59, 39, 29, 10, 37** give 3,444 distinct ten-tuples. These recover the observable class. They cannot distinguish all 3,503 internal states. Equivalently the base-four words are 232, 002, 220, 212, 331, 323, 213, 131, 022, 211.

## Why nine fail even with longer suffixes

Let Z be the set of the 3,444 reachable signatures. Form the set D of differences of all pairs in Z agreeing modulo two, divided by two and reduced modulo two. Include zero. Enumeration yields 1,970 elements. Project to coordinates 0,1,2,3,4,8,10,17,21,32,40, with the first as the low bit. These identify D injectively. The program also constructs a linear inverse E on the entire 11-bit space, by XOR of pairs of observed differences. It verifies both inverse identities on the specified domains. Every basis image is a sum of elements of D, so E has image exactly span(D).

For every vector v in the 11-bit space, 2E(v) belongs to the image group of H. Every suffix evaluation factors additively through H by the invariant-kernel test. Its restriction to the subgroup 2E(v) has values 0 and 2. Divide by two to get one binary linear functional. Any n fixed suffix probes give a map into n bits on this subgroup.

If two distinct inputs produce the same bits, their XOR must belong to the 78 omitted vectors. Otherwise there are two reachable signatures differing by twice that nonzero difference and the probes fail to separate them. This is precisely the collision premise in Probe.lower. [Direct.py](Direct.py) compares the omitted list and mask with the Lean source. Probe.sumFree verifies no XOR of two omitted vectors is omitted. Three distinct inputs in one fibre would violate this by taking their three pairwise differences. Consequently 2,048 ≤ 2·2ⁿ and n≥10.

## Independent cross-checks

[Residues.py](Residues.py) starts separately from R11's rational multiplier and transfer matrices, closes the six-by-six model and compares all 3,444 signatures with the direct calculation. [Pictures.py](Pictures.py) builds the literal horizontal and vertical pictures instead. Every one of [22,369,620 cells](receipts/pictures.txt) at depths one through twelve agrees modulo four. The finite-depth comparison is a regression check. The arbitrary-depth argument relies on the exact descended maps and the invariant kernel.
