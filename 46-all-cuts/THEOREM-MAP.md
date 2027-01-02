# Conant gasket proof map

The base is [902da03](https://github.com/nousentllc/conant-gasket/tree/902da030b11ffa3c31c2bafee58b40ed28a40cff). Names are fully qualified. Each row describes a Lean theorem, including supporting lemmas. The 153 rows consist of 73 results for Theorem 8.23, 37 for the conditional argument in Proposition 8.9 and 43 for the unequal-cut argument. Several declarations support each numbered statement.

## Theorem 8.23, Steps 1 and 2

Take b = 4q+2. The statements cover all q ≥ 1 and also q = 0. The field is the 2-adic field. The symbol dy(j) means 2⁻ʲ. “Cost n” means a norm bound of 2ⁿ. A paired estimate at precision j and cost n also bounds the norm of the difference by 2ⁿ⁻ʲ. The colour is the integer pen tally embedded in the field. The line parameter is true for a row and false for a column.

The merged base supplies the inverse root and ε identities in `Cut.rootLaw` and `Cut.epsilonLaw`, the fixed point in `CutEq.halfLaw` and `CutEq.uniqueHalf`, the bound (T) in `Cut.decays`, and the formal series result in `CutShift.child` and `CutShift.colour`. Step 2(i–iii) uses `AllCuts.band`, `AllCuts.superdiag`, `AllCuts.superOdd`, `AllCuts.lower`, `AllCuts.diagonal`, `AllCuts.substitution` and `AllCuts.rowTwo` via `CutOps.matrixJ` and `CutOps.matrixS`. Part (iv) is `CutOps.jDiff` and `CutOps.sDiff`. These are pre-existing declarations and are excluded from the count.

### Step 1, precision arithmetic · Precision.lean

| Lean theorem | Statement |
|---|---|
| `Precision.Near.sym` | The paired precision estimate is symmetric in the cuts. |
| `Precision.Near.zero` | The zero coefficients meet every precision budget. |
| `Precision.Near.one` | Equal unit coefficients meet the zero-cost budget. |
| `Precision.Near.neg` | Negation preserves the estimate. |
| `Precision.Near.weaken` | Increasing the cost allowance preserves the estimate. |
| `Precision.Near.mul` | Products add the cost allowances. |
| `Precision.Near.add` | Addition preserves a common allowance by the ultrametric inequality. |
| `Precision.nearSum` | A finite sum preserves a common allowance. |
| `Precision.nearD` | An antidiagonal sum preserves a common allowance. |
| `Precision.natNorm` | A natural number has 2-adic norm at most one. |
| `Precision.lowerNorm` | A positive integer r has norm at least 2⁻⁽ʳ⁻¹⁾. |
| `Precision.distNat` | Congruence modulo 2ʲ gives distance at most 2⁻ʲ. |
| `Precision.chooseSmall` | If 2ʲ⁺¹ divides d and 1 ≤ r ≤ i+2, the norm of binom(d,r) is at most 2ⁱ⁻ʲ. |
| `Precision.chooseAux` | Vandermonde bounds the change of binom(a,i+2) after adding such a d. |
| `Precision.chooseNear` | The binomial estimate holds for two congruent cuts in either order. |

### Step 1, dependence on the cut · CutDependence.lean

| Lean theorem | Statement |
|---|---|
| `Cut.invNear` | Taking reciprocals of two inputs of norm 2⁻ᵃ preserves j bits at cost a given input distance at most 2⁻⁽ʲ⁺ᵃ⁾. |
| `Cut.powersNear` | For the i-th power of a root increment, the coefficient of degree k costs at most 2k−i in the paired estimate. |
| `Cut.extendTail` | The binomial tail may be extended by zero terms to compare two cuts. |
| `Cut.tailNear` | The tails for congruent cuts agree with allowance 2n+1. |
| `Cut.rootNear` | Degree n of the inverse root increment agrees with allowance 2n−1. |
| `Cut.epsNear` | Degree n of ε agrees within the cost used in (T). |
| `Cut.subNear` | Substituting both root increments respects the budget when the two starting indices are at least two. |
| `Cut.stepNear` | The τ recursion preserves the paired bound at every coefficient. |
| `Cut.dependence` | **Step 1, dependence on b.** For b ≡ b′ modulo 2ʲ⁺¹ and every index p, ‖sc(q,p)−sc(q′,p)‖ ≤ 2⁻ʲ. |

### Steps 1 and 2, identifying the pen matrices · CutMatrices.lean

| Lean theorem | Statement |
|---|---|
| `CutOps.smCoeff` | The pen coefficient κ from Lemma 2.2 equals the coefficient of (1+λ)ᵉ Gⁱ. |
| `CutOps.truncS` | The substitution at orders through n uses only a finite range of input coefficients. |
| `CutOps.asS` | The matrix of pen coefficients κ acts as S on every formal series. |
| `CutOps.shiftJ` | J is the difference of dropping a coefficient after S and applying S after dropping it. |
| `CutOps.asJ` | The pen coefficients for the second summation operator act as J on every formal series. |
| `CutOps.basisS` | The S coefficient on a monomial is the corresponding pen matrix entry. |
| `CutOps.basisJ` | The J coefficient on a monomial is the corresponding pen matrix entry. |
| `CutOps.scaleS` | Triangular input and output weights identify the scaled S entry with the raw entry. |
| `CutOps.scaleJ` | The same scaling identity holds for J. |

### Step 1, nonexpansion · CutNorm.lean

| Lean theorem | Statement |
|---|---|
| `CutNorm.Rows.zero` | A scaled entry vanishes past the support bound of the raw column. |
| `CutNorm.kapStop` | A pen coefficient vanishes above the degree of its defining polynomial. |
| `CutNorm.pairScale` | A product of two scaled matrices has the expected raw two-variable coefficients after rescaling. |
| `CutNorm.rawPair` | Removing the weights from a paired kernel gives successive X and Y actions. |
| `CutNorm.rawProd` | Removing the weights from convolution gives formal multiplication. |
| `CutNorm.rawAdd` | Removing the weights preserves addition. |
| `CutNorm.transferRaw` | The bounded transfer on Reach.F decodes to the precise formal CutShift.transfer. |
| `CutNorm.concrete` | **Step 1, transfer bound.** The scaled norm never increases for any input and every digit pair. |

### Step 1, actual pen cells · CutCells.lean

| Lean theorem | Statement |
|---|---|
| `CutCells.rowS` | Y-direction S is the finite row sum with the κ coefficients. |
| `CutCells.rowJ` | Y-direction J is the finite row sum with the second pen coefficients. |
| `CutCells.colS` | X-direction S is the corresponding column sum. |
| `CutCells.colJ` | X-direction J is the corresponding column sum. |
| `CutCells.intermediate` | The series Q at every index is the first half-step tally in the sum state. |
| `CutCells.sumsP` | The P series of the child sum state equals nextP. |
| `CutCells.sumsR` | The R series of the child sum state equals nextR. |
| `CutCells.intertwine` | The child sum state is carried to the formal transfer on φ. |
| `CutCells.cellSums` | **Step 1, pen rule.** At every actual child, both full series agree with nextP and nextR. |
| `CutCells.child_rule` | **Step 1, child law.** The series of the actual child is T applied to the parent series. |
| `CutCells.colour` | The constant coefficient of φ gives the actual P tally. |
| `CutCells.vanishes` | Scaled integer sum arrays tend to zero away from finite index sets. |
| `CutCells.unpack` | The weighted encoding of an integer array decodes to its formal series. |
| `CutCells.decode` | The weighted cell state decodes to φ. |
| `CutCells.weightedChild` | **Weighted child law.** The actual child state in Reach.F equals the bounded transfer of its parent. |
| `CutCells.weightedColour` | **Weighted colour law.** Entry (0,0) of the weighted state equals the cell’s integer P tally in the 2-adic field. |

### Step 1, the older size estimate · CutPrice.lean

| Lean theorem | Statement |
|---|---|
| `Cut.mainCost` | The product ε′ ε τ fits the older coefficient budget. |
| `Cut.corrCost` | The correction term with two root substitutions fits the older budget. |
| `Cut.rawTau` | The coefficient array satisfies the older bound by induction on the second exponent. |
| `Cut.denominator` | **Step 1, older bound.** At λᵖμˢ, p ≥ 1, the unscaled norm is at most 2 raised to 2p+s−2+⌊ps/2⌋. The p=0 coefficients vanish. |

### Step 2, one-level projection · CutLine.lean

| Lean theorem | Statement |
|---|---|
| `CutLine.small` | Divisibility by 2ⁿ gives a 2-adic norm bound of 2⁻ʳ for r ≤ n. |
| `CutLine.jDecay` | Scaled J entries on or below the diagonal have norm at most 2⁻ʳ at output index at least r+2. |
| `CutLine.sDecay` | Scaled S entries have norm at most 2⁻ʳ at output index at least r+2. |
| `CutLine.lead` | The leading J entry is the digit-independent factor (b−1)(b/2)ⁿ. |
| `CutLine.ssSmall` | The paired S term has error at most 2⁻ʳ times the norm outside radius r+1. |
| `CutLine.jsSmall` | The mixed J and S pair has that bound if its second output index is at least r+2. |
| `CutLine.mixSmall` | The term with τ times the mixed pair is small beyond the tail threshold plus r+2, using vanishing on the first axis. |
| `CutLine.tensorAction` | The J pair decomposes into actions parallel and perpendicular to the chosen line. |
| `CutLine.actionBound` | The along-line J action at k is bounded by the input through k+1. |
| `CutLine.leading` | The leading contribution to the J pair comes from line n+1 with factor uₙ and error at most 2⁻ʳ times the input norm. |
| `CutLine.projected` | The one-step error for the whole transfer is at most 2⁻ʳ times the input norm when n ≥ 2r+5. |
| `CutLine.shellL` | **Step 2, equation (L).** For norm at most one and n ≥ 11, the truncated projection agrees modulo 8 with uₙ times J on the next truncated line. |

## Proposition 8.9, conditional result

The proof uses a common arrival time. With a common length for the three test factors, pairing the tests supplies 1, 3, 5 and 7 modulo 8. Squaring a suitable factor supplies the next bit. This treats the group argument, period and convergence without a spectral decomposition.

To apply `OddWalk.cellLimit`, supply the row representation and its pairing with the cell state, an invariant set containing every odd multiple of the starting row, a power of two annihilating the row group, and a settling block. The block must have rank at most one modulo 2, send good rows to the same row modulo 2, fix its reference output modulo 8, and distinguish scalar residues there. Return factors 1, 3 and 7 must be witnessed at one length modulo 8. These conditions have not been verified here for the Conant matrices. In particular, a row group killed by 2 or 4 cannot distinguish all eight scalar residues. For r below 3 one can instead work at precision 8 with tests pulled back by reduction. This specialization remains open.

### Odd residues at higher precision · OddLift.lean

| Lean theorem | Statement |
|---|---|
| `OddLift.squareBit` | Squaring a suitable lift of 1+d determines the next binary digit. |
| `OddLift.highBit` | Multiplying by 1+n can correct the next bit of an odd class modulo an even n. |
| `OddLift.doublePrecision` | Concatenating three equal-length blocks lifts coverage from 2n to 4n when 4 divides n. |
| `OddLift.everyPower` | Coverage at length l modulo 8 lifts to length l·3ʳ modulo 2ʳ⁺³. |
| `OddLift.complete` | Coverage at a common length follows for every modulus 2ʳ. |

### Settling and returns · OddReset.lean

| Lean theorem | Statement |
|---|---|
| `OddWalk.Path.join` | Concatenating paths adds their lengths. |
| `OddWalk.Path.scale` | Multiplying a path by a natural scalar preserves its length. |
| `OddWalk.Path.stay` | An invariant set contains the entire path from any of its starting states. |
| `OddWalk.Same.refl` | Congruence in the additive row group is reflexive. |
| `OddWalk.Same.sym` | Congruence is symmetric. |
| `OddWalk.Same.trans` | Congruence is transitive. |
| `OddWalk.Same.map` | Additive maps preserve congruence. |
| `OddWalk.Same.scale` | Natural scaling preserves congruence. |
| `OddWalk.Reset.good` | Every iterate of the reference row stays in the specified invariant set. |
| `OddWalk.Reset.liftRank` | Under the rank and low-order hypotheses, n+1 settling blocks send a good row to an odd multiple of the reference iterate modulo 2ⁿ⁺¹. |
| `OddWalk.Reset.modEight` | The positive reference iterates are equal modulo 8. |
| `OddWalk.Reset.repeat` | A return factor modulo 8 persists through repeated settling. |
| `OddWalk.resetPath` | The n-fold settling block is reachable in n times the block length. |
| `OddWalk.Reset.collapse` | In a row group killed by 2ⁿ⁺¹ the congruence after settling is exact equality with an odd multiple. |
| `OddWalk.concat` | Return factors multiply under concatenation. |
| `OddWalk.Reset.returnFactor` | A certified word modulo 8 yields an actual return factor in that residue class. |
| `OddWalk.smulMod` | Scalars congruent modulo an annihilator act identically. |
| `OddWalk.Reset.common` | Coverage modulo 8 and settling give one common arrival time at the reference iterate. |

### The common class and convergence · OddMix.lean

| Lean theorem | Statement |
|---|---|
| `OddWalk.uniqueClass` | States reachable from the common destination form one closed communicating class contained in every closed set meeting the good states. |
| `OddWalk.periodOne` | Two consecutive return lengths force every common period divisor to equal one. |
| `OddWalk.bounds` | The uniform digit average preserves upper and lower bounds on an invariant set. |
| `OddWalk.oneStep` | A specified digit contributes at least its uniform share to the one-step bounds. |
| `OddWalk.pathBound` | A length-n path supplies its probability weight in both bounds. |
| `OddWalk.shrink` | The oscillation after k blocks of length N is bounded by (1−card(D)⁻ᴺ)ᵏ. |
| `OddWalk.mix` | All good initial rows give the same limiting expectation for each observable valued in [0,1]. |
| `OddWalk.oddInvariant` | Scaling the observable’s row argument by any odd natural gives the same limit if those initial rows are good. |

### Sufficient conditions on the row walk · OddCriterion.lean

| Lean theorem | Statement |
|---|---|
| `OddWalk.threeFactors` | Equal-length factors 1, 3 and 7 modulo 8 give all four odd classes after pairing. |
| `OddWalk.commonTime` | The reset and three finite word tests imply a common destination at a common time. |
| `OddWalk.criterion` | Under these hypotheses, odd-invariant convergence follows for every [0,1]-valued row statistic. |

### Return to actual cells · OddCells.lean

| Lean theorem | Statement |
|---|---|
| `OddWalk.commute` | A uniform finite average commutes with iterating the row average. |
| `OddWalk.Dual.reverse` | For a dual action, uniform descendant sampling and the row walk give identical averages at every depth. |
| `OddWalk.cellLimit` | **Conditional Proposition 8.9.** For actual pictures, bounded tests of odd multiples of X²Y²P have one common limit given the duality, reset and word hypotheses. |

## Theorem 6.7, unequal-cut Lemma 8.1

The cuts b and d apply to columns and rows respectively. The ring of colours is an arbitrary commutative ring. The two units are needed in the last theorem. This group proves the geometric rule, all child sums and the two-level obstruction used in the corrected unequal-cuts argument. It does not prove the classification of which prime powers fill the page or the exceptional positive-area and existence claims.

### The geometric rule · UnequalRule.lean

| Lean theorem | Statement |
|---|---|
| `Unequal.levels_zero` | At depth zero the picture is unchanged. |
| `Unequal.levels_succ` | The successor picture applies one mixed-radix pen step. |
| `Unequal.R_step` | The child R tally is Tₑ. |
| `Unequal.h_step_zero` | Old horizontal lines retain their colour. |
| `Unequal.h_step_pos` | New horizontal lines have colour Tₑ. |
| `Unequal.v_step_zero` | Old vertical lines retain their colour. |
| `Unequal.v_step_pos` | New vertical lines have colour P. |
| `Unequal.sum_h_block` | The sum over a partial horizontal block is its old colour plus f copies of Tₑ. |
| `Unequal.P_step` | The child P tally equals P+(d−1)YTₑ+fTₑ for row cut d. |
| `Unequal.inside_zero` | A cell is inside itself at depth zero. |
| `Unequal.Inside.child` | Legal digits give a child inside the starting cell. |
| `Unequal.Inside.parent` | Dividing coordinates by the respective cuts gives the parent inside the starting cell. |
| `Unequal.bubble_iff_quiet` | The geometric bubble condition is equivalent to vanishing P and every Tₑ at all descendants. |

### Mixed-radix summation · UnequalSums.lean

| Lean theorem | Statement |
|---|---|
| `Unequal.st_step` | All mixed-cut child sums follow the two-axis transfer with separate b and d for the two cuts. |
| `Unequal.kap_rec` | The κ coefficients recur by multiplication by G. |
| `Unequal.kap_zero_left` | The zeroth input column of κ is the digit’s binomial sequence. |
| `Unequal.k00` | κ(0,0) = 1. |
| `Unequal.k01` | κ(0,1) = e. |
| `Unequal.k02` | κ(0,2) = binom(e,2). |
| `Unequal.k11` | κ(1,1) = b. |
| `Unequal.k12` | κ(1,2) = binom(b,2)+be. |
| `Unequal.k22` | κ(2,2) = b². |
| `Unequal.j00` | The corresponding J coefficient at (0,0) is e. |
| `Unequal.j01` | The J coefficient at (0,1) is binom(e,2). |
| `Unequal.j10` | The J coefficient at (1,0) is b−1. |
| `Unequal.j11` | The J coefficient at (1,1) is binom(b,2)+be−e. |
| `Unequal.j21` | The J coefficient at (2,1) is b²−b. |
| `Unequal.t0` | Explicit half-step T formula at column order zero. |
| `Unequal.t1` | Explicit half-step T formula at column order one. |
| `Unequal.u0` | The first-stage substitution at order zero preserves P. |
| `Unequal.u1` | The first-stage substitution at order one gives eP+bXP. |
| `Unequal.cr0` | Child R at row order zero equals the intermediate tally. |
| `Unequal.cr1` | Child R at row order one uses f and d. |
| `Unequal.cr2` | Child R at row order two uses binom(f,2), binom(d,2)+df and d². |
| `Unequal.cp` | All child P sums decompose into substitution and J contributions. |
| `Unequal.cp0` | Explicit child P formula at row order zero. |
| `Unequal.cp1` | Explicit child P formula at row order one. |

### Two levels inside a bubble · UnequalZ.lean

| Lean theorem | Statement |
|---|---|
| `Unequal.At.mono` | Pointwise implication preserves a property at all sufficiently deep cells. |
| `Unequal.At.and` | Two properties at the same depth can be conjoined. |
| `Unequal.At.later` | A depth threshold can be increased by one. |
| `Unequal.At.child` | A property of all deep cells also holds at each of their children. |
| `Unequal.At.down` | A child implication advances the depth threshold by one. |
| `Unequal.lemma81` | **Unequal Lemma 8.1.** For cuts b,d ≥ 2 with b−1 and d−1 units, every descendant at least two levels inside a geometric bubble satisfies bd·X²Y²P = 0. |
