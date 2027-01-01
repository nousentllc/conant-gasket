# R22 | Can a blank-page valuation jump by two?

**Candidate computer-assisted proof for review, 1 January 2027.** For the binary blank page, the certificate below gives v(ud) ≤ v(u)+1 for every finite address u and digit d. The argument concerns the actual blank orbit. Arbitrary admissible input vectors can jump by two, as R21 shows. No statistical inference is used.

The computational part is checked by audit.py. The infinite tail estimate and the reduction to the finite checks are mathematical arguments in this note. No new Lean theorem is claimed. The application to exponential decay uses the existing conditional theorem R18.unitExponential (33-power-law/R18Rate.lean, checkout 453d8db). Review the conventions, tail and finite checker before changing the paper.

## Why the length of a run no longer matters

Claude isolated a last flat step followed by a run of single rises before a hypothetical first larger jump. Gemini suggested looking at the high coordinates that shift into the small square. The mod-16 cancellation of output coordinates 14 and 34 holds, but mod 32 the sum also has a contribution 8 times input coordinate 23. A radius cutoff alone does not control this. The useful consequence of a stronger tail is that one can track 30 coordinates modulo 32 and allow **every** lift to modulo 64 at the next rise.

The extra information is the pair of parities on either side of a rise, together with its digit. Twelve such triples have attached affine congruences. Starting from a flat with a predecessor, the congruences hold on every relevant triple and propagate indefinitely. A triple ending at zero parity is excluded. This bypasses the need to classify every possible word with a given number of rises.

## 1. Conventions and profile

Use the scaled coefficients of Page.blank = 1 + tau and the operator Reach.T in Operators.lean. The digit 2e+f acts by

    T = J_e ⊗ J_f + P_e ⊗ P_f + tau * (J_e ⊗ P_f).

Here * is scaled convolution. A state of valuation v is divided by 2^v to give a primitive integral vector. An F step leaves v unchanged. An R step increases v by one. An X step increases v by at least two. Contraction excludes negative increments.

Let r=max(a,c), tri(i)=i(i−1)/2 and Q(r)=ceil((3r²−26r+7)/8). Require valuation at least q(a,c) after normalization. For r≤5 use the table below with rows a and columns c.

    0 0 0 2 4 6
    0 0 0 2 3 6
    0 0 0 1 3 4
    0 0 1 2 4 5
    2 2 3 4 5 6
    3 3 4 6 6 6

For 6≤r≤11 take q=r+1. For r≥12 take q=Q(r)−1.

**Claim.** The seed satisfies this profile and each F or R preserves it. The first two digits are flat irrespective of their values.

For output r≤11 only inputs through radius 12 occur. The checker tests the seed and the first two flats. For each positive-weight row of T, weight the input columns by 2^q. All entries are divisible by 2 to the output weight. After that division the parity row vanishes on the positive-weight columns and kills every input parity giving an even raw output. The latter condition requires just the eleven weight-zero coordinates, because the other outputs are always even. This gives the extra bit for division on R. Weight-zero rows on R use the definition of R. Precision 16 is sufficient since the largest output weight tested here is 12.

For r≥12 the scaled tau gains at least Q(r) by R18.rawTau and R18.quadRad, and tau is integral everywhere. This proves the seed bound. For each bare tensor choose an axis attaining r. A source index i on that axis is at most r+1. At r+1 the input supplies Q(r) by growth of Q. At r the diagonal band supplies at least r−2 in addition to the input weight, by the J and P bounds used in Sharp.dj and Sharp.dp. Below r the scaling gives tri(r)−tri(i) and the input supplies at least Q(i)−1. The integer difference tri(t)−Q(t)=floor((t²+22t−7)/8) increases by at least one each step. The other axis is integral. Thus the bare tensor gains Q(r).

In the convolution split the chosen axis as i+j=r, i from JP and j from tau. At either endpoint the preceding bounds suffice. For positive i,j the factors supply at least Q(i) and Q(j) respectively. For JP at low radius this is checked explicitly in audit.py. At high radius use the bare tensor estimate and Q(maximum index) ≥ Q(i). The cross term supplies ij. Before rounding, the two bounds plus ij exceed the bound at r by (2ij+7)/8. Hence the raw result gains Q(r), leaving q after one division. This proves the claim by induction until a first X.

## 2. Backward parity restriction

Let J be the 30 entries with q≤5 in lexicographic order, and T_d now denote the corresponding restricted matrix modulo 64. Omitted source coordinates are zero modulo 64. All the output information used below is evaluated before division or uses at most five bits after one division. At each new step the profile restores this guarantee.

Encode parity in the following order, with the first position the least significant bit.

    00 01 02 10 11 12 20 21 22 30 31

Write P_a for the resulting 30-vector with zeros elsewhere. Define

    D = {2, 18, 576, 578, 594, 1728, 1730, 1746}.

For a nonflat step with digit d and normalized input x, label the input by a and the parity of T_d x / 2 by b. A first X gives b=0. Suppose the input has a preceding digit u. Then x = T_u z / 2 where z is the preceding normalized vector if that preceding step rose, or twice that vector if it was flat. Either z satisfies the profile. Consequently

    2 T_u z = 4 P_a  (mod 8)
    T_d T_u z = 4 P_b  (mod 8).

For each u,d the parity part of rules.json supplies separating rows. audit.py multiplies them by the weighted map above and checks zero mod 8. For each b in D or zero it tests all 2048 possible a against these necessary equations. Every surviving a lies in D or is zero. Since x is primitive, a is nonzero. No sufficiency of the separators is needed.

It follows backwards from X that every input label on the final uninterrupted nonflat segment lies in D. There is a last flat and it has a predecessor, since both initial steps are flat.

## 3. Forward induction

Each key (a,d,b) in the rules section has a matrix L. Its meaning is L times the column (x,1) is zero mod 32. The complete list of keys is

    (2,0,2)       (2,1,2)         (2,0,594)      (2,1,1746)
    (18,2,18)     (18,3,18)       (18,2,578)     (18,3,1730)
    (578,0,578)   (594,2,594)     (1730,1,1730)  (1746,3,1746)

We prove that every triple in the hypothetical segment is on the list and satisfies its matrix. Crucially, no key ends at zero.

**Entry.** Let the last flat be t and its predecessor u. As in section 2 take a profile vector z with T_u z even. The first input after the flat is x=H z / 2 for H=T_t T_u. For each relevant triple impose

    H z = 2 P_a  (mod 4)
    T_d H z = 4 P_b  (mod 8).

The checker proves these hypotheses impossible or derives the listed matrix condition, with the factor 2 cleared. This covers 1,728 implications. Digits failing T_d P_a even are impossible immediately.

**Step.** Suppose the current listed triple is (a,d,b) at normalized state z. It is a single rise because b is nonzero. Impose the profile, current matrix, z=P_a mod 2 and T_d z=2P_b mod 4. Use H=T_d in the entry calculation, with b now the next input label. Check every next digit and every following label in D or zero. These 144 implications prove propagation. In particular, fresh high bits were never set to zero without a profile bound.

**Contradiction.** The terminal X must have a listed triple ending at zero. There is none. Thus no first X exists.

## 4. How to audit the certificate

All affine equations use a final constant coordinate 1. A congruence modulo m dividing 64 is multiplied by 64/m. To prove a row consequence the checker finds multipliers and explicitly verifies their linear combination of the original hypotheses modulo 64. To prove impossibility it derives 0=1 modulo 2. The solver need not be complete. An incorrect pivot decision cannot certify a false row combination. The parity separators are checked separately by direct multiplication. All operands are reduced at small moduli, with exact integer arithmetic. The two operator generators use rational arithmetic before reduction.

Run bash replay.sh in a scratch copy with Python 3 and NumPy, assertions enabled. audit.py reads the supplied certificate without importing the discovery program. jumps.py uses the two-step multiplier recurrence and tensor products. rebuild.py uses the half-step identity of Lemma 8.19, powers of the square-root series and unscaled monomial expansion. The two agree on the 169 seed entries and all 114,244 matrix entries modulo 65536. The same implication checker passes with both. These are two operator implementations sharing one checker. For optional rediscovery run python3 discover.py 16 in a separate copy. It overwrites rules.json.

## 5. Consequence and limits

With the paper's convention of 2^(k+1) colours, R18.unitExponential yields

    μ_k ≤ (1 − 1/(10·4^64))^j   whenever   178257920 j + 6 ≤ k.

Take j=floor((k−6)/178257920) for k≥6. This gives exponential decay in k, with a very small exponent. It does not establish the proposed asymptotic constant or a sharp rate. No result about arbitrary doodles follows.

The Lean work still needed is the strengthened profile, the correspondence between the integer tables and the infinite operator, certificate replay, and the first-violation argument. The exported R20 and R21 declarations do not certify these new steps. This draft and its code are for independent review.
