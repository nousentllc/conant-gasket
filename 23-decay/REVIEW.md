# Proof notes for the dyadic decay argument

Reference text is the [complete manuscript, lines 936–1105](https://github.com/nousentllc/conant-gasket/blob/92ab0d64937a130238f4b04f0e3204d53d8940e7/0-paper/conant_gasket_complete.tex#L936-L1105). Numbering below follows that version. The estimates use the 2-adic norm throughout. A digit pair is written in traversal order, with the x digit first.

## 1. The multiplier and the moving projection

Write $d_i=\binom i2$ and $c_i=d_i-(i-3)_+$. The stored coordinate is the raw coefficient multiplied by $2^{d_i+d_j}$. Thus the space in `Reach.Space` is $c_0$ over the discrete coefficient grid with the ordinary supremum norm of stored coordinates.

Let $s=\sqrt{1+\lambda}-1$ and $a=\lambda/(1+s)$, with $b$ the corresponding y series. The two initial coefficient recurrences solve $2s+s^2=\lambda$ and $(1+s)a=\lambda$. Write $t$ for $\tau$ after substitution of the two square root increments. Clearing the two unit denominators in the manuscript gives

$$\tau=a-ab\tau-b(\tau-a)t.$$

`Mult.step` implements the resulting triangular coefficient equation. The correction uses only terms of x degree at least two and positive y degree. The zero row, axis and first x coefficient identities in `Tau.lean` justify the support used in the definition. Uniqueness is proved for this coefficient recurrence. A general formal power series proof of the substitutions and the identity with the original cell transform is still needed.

The useful inequality is $c_p+c_i+2k-i\le c_{p+k}$ for $p\ge2$, $i\le k$, where $i=0$ implies $k=0$. This covers the cost of the substituted degree $k$. In the y coordinate the positive degree in the correction combines with the external factor $b$ to give the analogous offset. It follows that

$$|\widehat\tau_{ij}|\le 2^{-((i-3)_++(j-3)_+)}.$$

`Escape.tauY` additionally gives a factor of at least one half relative to the unit bound when $j>0$. For a full state $x$, either direction and any along-line coefficient, `Mult.boundary` bounds the discrepancy between the next slice at $n$ and the line action from $n+1$ by $2^{-r}\|x\|$ for $n\ge 2r+5$. There is no support assumption on the rest of $x$. For an iterated forced comparison use `Reach.moving` and `Reach.stableArrival` from folders 19 and 22. They still require initial, forcing and size estimates. In particular a one-step estimate relative to the full norm cannot simply be replaced by one relative to $M$ when the removed parts are much larger.

## 2. The six observations and a separate persistence result

The state of the line consists of the normalized sequence $s=Qs$, with $s_0=s_1=0$, and the two scalar source coefficients $\alpha,\beta$. The next sequence is $QJ_e s$ plus the projected source. The scalar update is $(\alpha/2,0)$ for one and $(0,-\beta/2)$ for zero. The surviving coefficient multiplies the following series before projection and scaling.

| Direction | Digit one | Digit zero |
|---|---|---|
| Column | $x+\varepsilon(x)$ | $x^{-2}-\varepsilon(x)/x$ |
| Row, with the variable renamed | $3x/2$ | $3x^{-2}/2$ |

`Line.observe` proves that the eight observations of `Reach.observed` are the actual outputs of the infinite recurrence. Agreement on six slots beginning at index two loses at most one slot per step. Even the longest word leaves the two required outputs. The six words are 01, 001, 0001, 10, 110 and 1110. The finite inverse controls the initial slots and both source coefficients. The backward estimate for 01 controls the remaining infinite tail. `Line.recovery` bounds the input size by twice a common upper bound on the six output sizes. `Line.injective` proves a zero kernel on bounded normalized inputs. Subtracting two input states then gives the usual injectivity assertion by linearity. The sharpness example $b_2+b_3$ is in the earlier `Sharp.lean`.

For the unforced normalized recurrence, `Bit.oneDimension` proves $2^t\le 2\,\mathrm{count}(s,t)$ at every finite depth when all coordinates have norm at most one and a coordinate of index at least two is a unit. The count uses the terminal threshold $1/2$.

* At indices at least three the backward shift error is at most one half. A unit above index three moves down to three, regardless of the digits, unless one can use a unit at two earlier.
* At index two the output is $5s_2+s_3$ or $7s_2+s_3$. A unit at three and a nonunit at two hence give a unit at two on both children.
* With a unit at two the difference of the children has norm $1/2$ at two and norm at most $1/4$ above it. These bounds persist for every common suffix. At least one word of each paired continuation passes.

For a nonzero $c_0$ input the maximum is attained. After normalization this count and nonexpansion give the infinite-time probability at least $1/2$ by continuity from above. This last conversion is a paper argument. The Lean root concerns the finite counts, which already suffice at a fixed arrival depth.

## 3. Isolating one persistent vector

`Escape.witness` recovers any coefficient in a square of radius $N$ without loss of norm at the constant coordinate of some word of length exactly $N$. The proof starts on the zero row, takes the digit difference there and then inducts on rows. Divisibility of $\tau$ by the x increment ensures that the convolution only needs earlier rows. The key point is a bound on the recovered coefficient, stronger than separation of distinct states.

Let $D=T_{11}-T_{10}-T_{01}+T_{00}$. On the first four coefficients $D$ leaves 00, 01 and 10 fixed and adds $2p$ at 11, where $p=x_{00}$. It contracts by at least one half on the subspace with these four coefficients zero. Consequently, if $|p|\ge 2^{-r}\|x\|$, then `Escape.isolateSix` proves

$$\|D^{r+4}(D-I)x-2pD^3b_{11}\|\le |p|/16.$$

Use $W=(01,01,11,01,11)$ and $z=T_W D^3b_{11}$. The desired `Escape.Good` criterion is $\|z\|\le1/4$, $|z_{22}|=1/4$ and every other coordinate with both indices at least two of norm at most $1/8$. `Escape.keep` proves the criterion persists under every letter. Thus the main term after any further suffix has norm $|p|/8$, strictly above the error bound.

**Arithmetic boundary.** `Escape.transfer6`, `power6` and `walk6` prove that integral scaled coefficients divisible by eight off the square $[0,5]^2$ stay so. Terms with high input already have the bound. For low input, a high output in a linear band gains three powers of two or more. In the convolution either the multiplier index is high or the cross exponent pays at least three powers. Thus the discarded tail is controlled even between successive applications of $D$.

The exact residue calculation gives $D^3 b_{11}$ with residues 1 at 11, 6 at 12 and 21, and 4 at 22. After $W$ the only nonzero residues are 4 at 00, 02, 10, 12, 22, 30 and 31. The nine `Residue` theorems prove eight steps and the final test on the generated matrices. `Page.calibrated` uses the infinite tail theorem and these residues. Its premise `Page.Calibration` is precisely the 36 inequalities $|z_{ij}-v_8[6i+j]|\le1/8$. The Python calculations corroborate the values. Lean still needs to derive them from `Reach.T` and `Mult.coeff`. The width-nine check overlaps the width-six check.

For a qualified coefficient $a$ in the radius-$N$ square, `Escape.corner` gives, for every finite suffix, a prefix of length $L=N+r+9$ or $L+1$ for which the surviving norm exceeds $|a|/16$. The prefix may depend on the suffix. `Page.poolCover` uses finiteness and nonexpansion to pass to infinite suffixes. If every candidate failed, taking the latest failure time would contradict the finite statement. Combining the union bound with cylinder restart gives survival probability at least $1/\mathrm{budget}(N,r)$, where the budget sums $4^{|u|}$ over both length classes. This argument uses the single signal test and avoids the fixed-space determinant for this implication.

## 4. Replacing compactness on the core side

Here is a direct path to escape when $M\le m$, conditional on the signal comparison. It bypasses a separate hitting statement in this case.

Let $a$ be a maximum in the radius-$R$ square, $m=|x_a|$. Suppose each exterior line $n$ has its first two coefficients at most $2^n m$ in norm and its projected residual along the assigned edge at most $m$. These are `Page.light`. Undoing $Q$ shows

$$|x_{ij}|\le 2^{\max(i,j)}m.$$

If $x\ne0$ then $m>0$. A word of length $R$ can move a coefficient at least as large as $m$ to the origin. Each step costs at most a factor of two in this coefficient bound. The two differences $\Delta J$ and $\Delta P$ have entries in input column $i$ of size at most $2^{-(i-2)_+}$. By the exact tensor expansion of $D$, this gives

$$\|D y\|\le4b \quad\text{whenever}\quad |y_{ij}|\le2^{\max(i,j)}b.$$

This is `Escape.regularize`. It preserves the constant coordinate. The resulting state has a qualifying origin with loss exponent $R+2$. One further digit in the expansion of $D$ recovers an actual word for each suffix. The same finite covering proof gives the explicit lower bound $1/\mathrm{budget}(R+1,R+2)$ for the original state. No fixed prefix is assumed to work for every suffix. This eliminates the coefficientwise compactness step for this route to escape. It does not establish the original reach statement in its full generality.

## 5. What is still needed on the heavy side

`Page.twoCases` uses the preceding bound or $\rho/\mathrm{budget}(R,r)$ after a disjoint family of qualifying cylinders with total mass at least $\rho$. A natural target in the heavy case is $r=6$ and $\rho=1/512$. A killing prefix of length at most four costs at most a factor 256. The six observations retain $M/2$ in the quotient and the one-dimensional count retains half of that on at least half the continuations. An error strictly below $M/4$ and total norm at most $16M$ would give a qualifying coefficient with relative size at least $1/64$.

These numbers are proposed bounds, not a theorem about the full transfer. To prove them one needs the exact decomposition into the fast part and remainder, the normal-direction source expansion with its remainder, bounds on leakage from opposite lines and the omitted ends of $1/x$, and the location of the surviving coefficient inside the arrival square. One must also handle lines that cross the target radius during the initial killing word. A small projected error alone does not guarantee this location.

## 6. From pens to the limit

The exponent $k$ in `Page.readyAt` is the paper's $K-1$. For integer pen sums $P,Q$ the weights are $d_i+d_j$ and $d_{i+1}+d_j$. In the convolution contributing $\tau Q$, a nonzero multiplier term has positive x degree. The cross exponent contributes the extra $i$ required by the second weight. Thus `Page.fromReady` proves $\|\varphi\|\le2^{-k}$ for the encoded ready state. At the origin $\varphi_{00}=P_{00}$, which proves nonvanishing given a nonzero integer count.

`Page.law` is the infinite product of uniform measures on pairs of bits. `Page.massFair` derives the restart relation for the survival event from finite cylinder masses by two monotone limits. `Page.dyadicDecay` concludes a limit of measures for any event family satisfying the explicit ready-cell inclusion and the other hypotheses in the README. To use the paper's $K\ge3$ convention one may fill the finitely many irrelevant initial indices with empty events. No exponential rate is claimed.
