# Why three colour pairs have equal weights

For halving with eight colours, the observed three-way equality follows from one random bit and stationarity at **half** levels. There is no need for a permutation of the 151 states. The same argument yields a conditional law at every first failed doubling. A different calculation explains the observed separation between one-edge frames.

## Forward law

A half-step with uniform digit $e$ cuts columns and transposes the grid. In the new orientation
$$ (P',R')=(R+XP+eP,P). $$
We observe running sums, rather than inherited colours of the old sides. Use strict sums through order four on each axis modulo eight. The coordinates close by the transfer lemma. Call a state settled odd if through order two its only odd entry is $z=X^2Y^2P$. Both half-steps preserve this condition.

Start at any settled odd state. In the limiting distribution all $P,R$ are either zero or four. Here is the key point. When $P=4$, the digit makes $P'$ equally likely to be 0 or 4, while $R'=4$. In stationarity, writing $q=\Pr(P=4)$, we have
$$ \Pr(0,4)=\Pr(4,4)=q/2,\qquad \Pr(4,0)=q-\Pr(4,4)=q/2. $$
This uses stationarity for a single half-step. Stationarity only for the product of two steps would not suffice.

### Exact checks behind the stationarity argument

Let $H_e$ denote a half-step matrix. Take the row module $O$ generated modulo eight by the observation $P$ and all its pullbacks. It closes by length five. Adjoin the row $R$ to get $J$, which is closed since $RH_e=P$. The checker constructs the rows by taking successive differences in the transfer formula of Lemma 2.2. For row reduction it selects a least-valuation pivot in each column, normalizes its odd part, eliminates this column and keeps the pivot times its annihilator for later columns. Thus elimination retains all relations even for nonunit pivots.

For chronological word $w=000100110101110000$ put $D$ diagonal with 2 on coordinates of order at most two and 1 elsewhere. Direct multiplication gives
$$ J H_{ww} D=0\pmod8. $$
Every difference of two settled odd inputs lies in the image of $D$. Consequently they have identical observed futures once driven by a shared occurrence of $ww$. Such a word occurs almost surely. This concerns equivalence under $J$, not equality of all raw coordinates.

Start from pure $z=1$, identify states by the values of the rows of $J$ and take both children until closed. Of 153 signatures, 151 form the unique terminal class. All communicate and the gcd of the differences between path lengths to the same state is one. The $O$ signatures of the terminal states are already distinct. Hence even sampling at full levels gives the same stationary distribution. The checker verifies positive rational weights summing to one and solving every balance equation exactly. There are 37 distinct weights. Summing them gives
$$ q=9520/18633,\qquad \Pr(0,0)=1451/6211,\qquad q/2=4760/18633. $$

More generally condition on a positive-area stratum where $2^{K-1}$ succeeds and $2^K$ first fails, $K\ge3$. In the repeated division in Theorem 8.2 one reaches a settled odd state after dividing by $2^{K-3}$, retaining orders through at least four. A finite prefix certifies settlement, after which the remaining digits are uniform. Applying the preceding argument from that stopping time gives the same law with 4 replaced by $2^{K-1}$ at modulus $2^K$. This does not describe earlier failures viewed at a higher modulus.

## Why the two single-edge frames split

Let the two starting values $(P,R)$ be $(1,0)$ or $(0,1)$, with higher sums zero. For $m=8,16$ follow the row of $z$ **backwards**, replacing a row $u$ by $uH_e$ modulo $m/4$. The distribution at even times gives the required full-level observation by reversal of independent digits. By Theorem 8.2 the two shares are stationary probabilities $\Pr(A=0)$ and $\Pr(B=0)$, where $A,B$ are the coefficients at $P,R$. Denote the coefficient at $YP$ by $C$ and put $U=A+C$. A unit input at $R$ produces $P=1$ and $YP=e$ after transposition, with all other coordinates zero. Thus the next $B$ is $A$ or $U$ with equal probability. It follows that
$$
 \mu_{10}-\mu_{01}
 =\tfrac12\{\Pr(A=0,U\ne0)-\Pr(A\ne0,U=0)\}.
$$

At modulus two the reverse half-step walk has 58 states, with one aperiodic recurrent class of 48. The exact joint masses for $(A,U)$ in order $00,01,10,11$ are $(11,5,5,19)/40$. The off-diagonal masses cancel. Both shares are $2/5$.

At modulus four the corresponding counts are 7,913 and 7,816. Separating transitions between zero and two from those between zero and odd residues gives two contributions **before** the factor one half, respectively
$$ -0.000180916061441,\qquad +0.000107066061983 $$
within $10^{-15}$ each. The extra distinction between residues zero and two breaks the cancellation. In particular
$$
 -0.000036924999730 < \mu_{10}(16)-\mu_{01}(16) < -0.000036924999729.
$$
The individual shares lie in $(0.199885578377821,0.199885578377822)$ and $(0.199922503377550,0.199922503377551)$, respectively.

For these intervals take the signed indicator of interest on the recurrent class and replace each value by the sum of the two successor values, 256 times. Divide the extrema by $2^{256}$. The stationary mean must lie between the resulting exact fractions because it is unchanged by averaging. The integer comparisons in [walls.js](walls.js) certify each bound without relying on floating point convergence. For the smaller chains integer iteration and rational reconstruction propose weights, verified subsequently by rational equalities.

The original numerical observations are in the archived Co-Scientist classification and visualization threads (1 part 2 and 5 part 3). The 151-state law is recorded in Section 8 of the complete manuscript. The half-step proof, coupling, first-failure extension and signed imbalance calculation are additions to that account.
