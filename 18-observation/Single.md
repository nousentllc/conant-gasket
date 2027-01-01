# A sharp population bound from two zero-word counts

Fix D ≥ 4. Set a = 2^(D−2). Let S be the zero state of the two-register model from [the reduction](Reduction.md). With no restrictions on mixtures of reachable types, the largest difference in mass at S between two populations with the same single-path law is

    a / (a+1).

The conclusion already holds when the populations need only agree through D+1 cuts. Requiring agreement forever gives exactly the same answer. Through D cuts the diameter is 1.

| D | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|
| Sharp gap | 4/5 | 8/9 | 16/17 | 32/33 | 64/65 |

## Attainment

A row in the following identities denotes its whole probability law. Number positions from 0. For 0 ≤ k ≤ D−2, put two adjacent ones in y at k and k+1 for V_k, a single one in x at k+1 for X_k, and both patterns for W_k. All unspecified bits are zero. U has a one at the start of x and one at the end of y. The Lean names are double, late, both and wrap. All are reachable. See reachDelays and reachWrap, which pull back turns from the reachable states H, T and J.

Let L add one initial zero to a path. X_k first fires with certainty at index k+1. V_0 has the law of X_0, and W_0 has the law of L X_0. For k positive the two daughters of V_k have laws S and V_(k−1), those of W_k have laws X_(k−1) and W_(k−1), and both daughters of X_k have law X_(k−1). All these parents emit zero. Induction gives

    2^k V_k = (2^k − 1) S + X_k
    2^k W_k = (2^k − 1) X_k + L X_k.

At k = D−2 write V, X and W for the last members. U has daughters S and V. Hence 2a U = (2a−1) S + L X. Eliminating X and L X yields the identity checked by Fold.singleGap.

    a S + W = 2 U + (a−1) V.

Divide both sides by a+1 to obtain two probability mixtures. The three nonzero states are nonsilent. V can first fire at index D−1, W fires at D−1 or D, and U first fires at D with probability 1/(2a) and otherwise stays silent. In particular U and S agree through D emissions despite representing different silent fractions. The equality above holds for every finite word separately, including the empty word.

## Optimality

For a state i let z_h be its probability of h initial zeros. Consider the score

    F = 2^D (1 + z_D − 2 z_(D+1))
      = 2^D [Pr(first one before index D) + 2 Pr(first one at index D)].

Counts ct(w) include a harmless last binary choice and equal 2^length(w) times probability. Thus F is the integer 2^D + ct(0^D) − ct(0^(D+1)). S scores zero. **Every other D-bit state scores between 4 and 2^D+4 inclusive.** Reachability is unnecessary for this inequality.

* If the current output is zero, the next output is the same under either daughter. Indeed the parity of either new y is the old head of y. Any first hit before index D therefore has probability at least 2^−(D−2) if it is possible at all. A first hit at D has minimum positive probability 2^−(D−1). Either gives the lower bound. If neither is possible, one initial reset followed by resets forces x after its head to be zero and the old y head to be zero. The appended zero at the end of x fixes that last assertion. Consecutive turns now expose every original y bit through the next-output rule. They must all vanish, so the initial output also forces x's head to vanish.
* For the upper bound, write the excess over 2^D as 2^D times the probability of first firing at D minus 2^D times the probability of surviving silently through D inclusive. If one of the first D−2 choices was a reset, all y entries after its head became zero. Subsequent turns cannot yet bring an appended bit back to the head. Conditional on the first D−2 choices, survival through index D−1 is already determined. On survival the x head at D is zero. A turn at the next choice forces the y head used for output D to be zero, so the excess on this prefix is nonpositive. Only the all-turn prefix can contribute positive excess. Its probability is 2^−(D−2), giving at most 4. Fold.afterReset and Fold.cap implement this by induction.

For equal-law populations P,Q with silent masses p ≥ q, equality of the mean score implies

    4(1−q) ≤ E_Q F = E_P F ≤ (2^D+4)(1−p).
    (a+1)(p−q) ≤ a(1−q) ≤ a.

This applies directly to real probability weights by linearity. Fold.singleUpper proves the count version for equally sized finite lists of valid states. Rational weights reduce to lists by a common denominator. The real-weight argument here uses the pointwise bounds and finite summation. No assertion about sampled estimates is required.

## Consequence for the rank question

For 1 ≤ k ≤ D−2 the first identity gives D−2 independent relations. For 1 ≤ k ≤ D−3 the second gives D−3 more because L X_k = X_(k+1). Add the relation containing U. These 2D−4 relations are independent. The first-hit distributions distinguish all displayed types with positive k. Each X has a certain first hit, each V has one finite hit time and residual silence, each W has two consecutive hit times, and U has a later single finite hit time than every V. Eliminate the unique U coordinate, then each W, then each V. The linear lower bound leaves a substantial gap to the exponential conjecture. We verified these relations independently in [geometry.py](geometry.py) for D4–7.
