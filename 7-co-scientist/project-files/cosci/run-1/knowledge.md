# Abstract & Intersectional Structure of the Conant Gasket

**Knowledge Base** · Generated on December 31, 2026 by Google Hypothesis Generation. AI can be inaccurate; double check it.

**Sources analyzed:** 2295

## Conant's Gasket and Baseline Algebraic Formulation

### Origin and Literature Status

The iterative square dissection known as the Conant gasket originated from a posting on October 5, 2019, and code for generating it was written on October 12, 2019 [cite: 151]. On October 29, 2019, the name Conant Gasket was proposed following an observation that the structure generalizes the Sierpinski gasket [cite: 151]. Preliminary notes on the structure and associated sequences were compiled on August 23, 2020 [cite: 151], a talk on the subject was presented at the Experimental Math Seminar at Rutgers University on September 10, 2020 [cite: 152], and an algebraic treatment was published as a technical report in 2023 [cite: 153]. No pertinent peer-reviewed literature on the Conant gasket is known [cite: 154].

### Iterative Dissection and Integer Grid Formulation

The original iterative dissection begins with a unit square and proceeds through alternating vertical and horizontal passes [cite: 151]. First, a vertical line is drawn from bottom to top (or top to bottom), dividing the square in half [cite: 151, 155]. Second, from the left edge halfway up, a horizontal line is drawn from left to right, stopping upon reaching the vertical line [cite: 151, 155]. Third, returning to the starting edge, vertical lines are drawn at the midpoints of the remaining intervals, specifically at the $1/4$ and $3/4$ points for the second pass [cite: 151, 155]. Whenever a drawn vertical line reaches an existing line, it stops, skips to the next line, and starts again, stopping the next time it reaches a line, repeating until reaching the opposite edge [cite: 155]. Fourth, returning to the left edge, horizontal lines are drawn from left to right at the midpoints of the remaining intervals using the same stop, skip, and start-again rule until reaching the right edge [cite: 155]. The third and fourth steps are then repeated iteratively [cite: 151].

In an equivalent grid-based formulation, even generations $G_n$ of the original Conant sequence are configurations of vertical and horizontal unit segments drawn between adjacent points in the non-negative integer grid, with coordinate values ranging from $0$ through $2^n$ [cite: 154]. Starting from $G_0$ as a unit square, $G_{n+1}$ is generated from $G_n$ in three steps: magnifying $G_n$ by doubling coordinate values, weaving $2^n$ odd verticals (vertical lines at odd horizontal coordinates) from bottom to top, and weaving $2^n$ odd horizontals (horizontal lines at odd vertical coordinates) from left to right [cite: 154]. Intermediate figures with newly woven verticals but not horizontals appear between successive $G_n$ [cite: 154]. The union and limit as $n$ approaches infinity of all $G_n$ forms a non-periodic tiling of the first quadrant by rectangles [cite: 154].

### Relational Operator Decomposition and Boolean Segment Functions

In the algebraic formulation, the composite generation operator $C$ is expressed using magnification $M$, vertical weave $W_v$, and horizontal weave $W_h$ as $C = M ; W_v ; W_h$, where `;` denotes relational-algebra operator composition applied in left-to-right order [cite: 154]. The ultimate Conant gasket $G$ is the fixed point of $C$ that contains $G_0$, where the initial condition can be reduced to specifying only that two bars emanate from $(0,0)$ [cite: 154]. Decomposing magnification into a horizontal stretch $S_h$ followed by a vertical stretch $S_v$ gives $C = S_h ; S_v ; W_v ; W_h = (S_h ; W_v) ; (S_v ; W_h)$, where the two parenthesized pairs correspond to Conant's odd and even generations, respectively [cite: 154]. Introducing the transposition operator $T$, this becomes $C = (T ; S_v ; W_h ; T) ; (S_v ; W_h) = (T ; S_v ; W_h)^2 = Q^2$, where $Q$ is the functional square root of $C$ [cite: 154]. The left half of $G_{n+1}$, denoted $H_{n+1}$, equals $Q(G_n)$, and the sequence $Q^k(G_0)$ for $k = 0, 1, 2, \dots$ yields $G_0, H_1, G_1, H_2, G_2, \dots$, with $G$ as the fixed point of $Q$ containing $G_0$ and the $(2n-1)$-st generation of the original sequence equal to $T(H_n)$ [cite: 154].

The segment functions $v(i, j)$ and $h(i, j)$ can be treated as Boolean-valued functions with Boolean addition interpreted as exclusive-or modulo 2 [cite: 154]. Boundary conventions for out-of-range arguments in the underlying recurrences are $v(i, -2) = 0$, $v(i, -1) = 0$, and $h(-1, j) = 0$ [cite: 154]. Repeated application of the recurrences equates $v(0, j)$ to $v(0, 0) = 1$ and $h(i, 0)$ to $h(0, 0) = 1$, reproducing the property that the edges of the first quadrant are marked by continuous lines [cite: 154]. For horizontal segments at height $2^n$, $h(i, 2^n) = \text{bit}(n, i) + 1 \pmod 2$, where $\text{bit}(n, i)$ is the $2^n$'s bit of the binary representation of $i$, meaning that length-$2^n$ intervals of bars and gaps alternate on horizontal $2^n$ [cite: 154].

### Enumeration and Associated Sequences

The number of regions $a(n)$ after $n$ generations of the iterative square dissection is cataloged as OEIS sequence A328078, beginning with 1, 2, 3, 5, 9, 15, 27, 48, 91, 169, 325, 618, 1201, 2319, 4527, 8804 [cite: 151]. For $n > 12$, $a(n)$ satisfies the linear recurrence $a(n) = 2a(n-1) + 2a(n-2) - 6a(n-3) + 7a(n-4) - 4a(n-5) - 12a(n-6) + 20a(n-7) - 12a(n-8) + 12a(n-10) - 16a(n-11) + 8a(n-12)$, with generating function $(1 - 3x^2 + x^3 - 2x^4 - 5x^5 + 8x^6 - x^7 - 4x^8 + 8x^9 - 4x^{10} + 4x^{12}) / ((1 - x)(1 + x^2)(1 - 2x^2)(1 - x - 2x^2 + 2x^3 - 4x^4 + 4x^6 - 4x^7))$ [cite: 151]. The number of facets in the even generations $G_n$ is enumerated by OEIS A328080, a bisection of A328078 [cite: 154, 156]. Related OEIS sequences include A328079 (first differences), A328081 (numbers of regions of each size), A337642 (coordination sequence), and A337780 (length of drawn lines) [cite: 151].

---

## Multidimensional Automaticity, Regularity, and Christol-Salon Theory

### Multidimensional Kernels and Automata

A one-dimensional sequence $(a_n)_{n \ge 0}$ is $k$-automatic ($k \ge 2$) if it is generated as the output of a $k$-DFAO (deterministic finite automaton with output) reading the base-$k$ expansion of $n$, or equivalently by Eilenberg's theorem, if its $k$-kernel $K_k(a) := \{(a_{k^i n + j})_{n \ge 0} : i \ge 0, 0 \le j < k^i\}$ is finite [cite: 157]. The states of the minimal automaton generating $(a(n))_{n \ge 0}$ are in bijection with the elements of its $p$-kernel [cite: 159]. A sequence is $k$-automatic if and only if it is the coding of a fixed point of a $k$-uniform morphism [cite: 160]. The set of $p$-automatic sequences over a ring is closed under pointwise arithmetic operations and extraction of subsequences indexed by arithmetic progressions [cite: 161], and remains $k$-automatic after modifying finitely many terms [cite: 162]. If $A$ is an alphabet with an associative operation $*$ and $(x_n)_{n \ge 0}$ is $k$-automatic on $A$, then the running sum or running product sequence $(y_n := x_{n-1} * x_{n-2} * \dots * x_0)_{n \ge 1}$ is $k$-automatic [cite: 158].

Salon extended this characterization to $d \ge 1$ dimensions: a map $f: \mathbb{N}^d \to \Delta$ into a finite set $\Delta$ is $k$-automatic if and only if its $k$-kernel—the smallest set containing $f$ closed under $(v_{n_1, \dots, n_d}) \mapsto (v_{k \cdot n_1 + r_1, \dots, k \cdot n_d + r_d})$ for $0 \le r_1, \dots, r_d < k$—is finite [cite: 157]. In Salon's construction, the automaton $\mathcal{A} = (Q, \Sigma_k^d, \delta, q_0, \Delta, \tau)$ with $\Sigma_k = \{0, 1, \dots, k-1\}$ reads $d$-tuples of base-$k$ digits in parallel [cite: 157]. This extends to $k$-automatic subsets of $\mathbb{Z}^d$ by adjoining $+$ and $-$ to $\Sigma_k$, and to $[-p, p]$-automatic sequences on $\mathbb{Z} \times \mathbb{N}$ via finiteness of the $[-p, p]$-kernel under the decimation operators $\overline{\Lambda}_{i,j}$ [cite: 7, 157]. Multidimensional $k$-automatic sequences can equivalently be generated by iterating morphisms whose images of letters are $d$-dimensional cubes of constant size [cite: 164]. For two sequences $(a_{\underline{x}})$ and $(b_{\underline{x}})$ with finite $q$-kernels, the $q$-kernel of their termwise product is contained in the tensor product of their $q$-kernels and is finite [cite: 165]. A $c$-periodic sequence $(m_1, \dots, m_n) \bmod c$ has a finite $q$-kernel whose cardinality is independent of the choice of values [cite: 165].

For integer base $k$ numeration systems, recognizable subsets of $\mathbb{N}^d$ are characterized by first-order formulas in Büchi arithmetic $\langle \mathbb{N}, 0, 1, +, V_p \rangle$ extending Presburger arithmetic $(\mathbb{N}, 0, 1, +)$ [cite: 167]. Every Presburger formula is realized by a finite automaton, and it is decidable in polynomial time whether a minimal DFA over $(A_b^d)^*$ accepts a rational subset of $\mathbb{N}^d$ [cite: 168].

### Multivariate Christol and Furstenberg Theorems

Christol's theorem states that a formal power series $\sum_{n=0}^\infty a_n t^n \in \mathbb{F}_q[[t]]$ over a finite field $\mathbb{F}_q$ ($q = p^k$) is algebraic over $\mathbb{F}_q(t)$ if and only if $(a_n)_{n \ge 0}$ is $q$-automatic [cite: 169]. Given a nonzero polynomial $P \in \mathbb{F}_q[x, y]$ with $P(x, F) = 0$, height $h := \deg_x P$, and degree $d := \deg_y P$, Bridy's theorem bounds the number of states in the minimal automaton computing $a(n)$ by $(1 + o(1))q^{hd}$ as $q, h$, or $d$ grows [cite: 159]. Furstenberg's theorem states that an algebraic series $\phi(X) \in \mathbb{F}_q((X))$ over $\mathbb{F}_q(X)$ is the diagonal $\mathcal{D}(R(X, Y))$ of a bivariate rational function $R(X, Y) \in \mathbb{F}_q(X, Y)$ [cite: 171]. Consequently, if $\sum_{n=0}^\infty a(n)t^n \in K[[t]]$ is algebraic over a finite field $K$, then the level set $\{n \in \mathbb{N} \mid a(n) = x\}$ is $p$-automatic for every $x \in K$ [cite: 157].

Salon generalized Christol's theorem to multivariable formal power series over finite fields: a power series $F = \sum_{n_1, \dots, n_d \ge 0} u(n_1, \dots, n_d) X_1^{n_1} \cdots X_d^{n_d}$ over $\mathbb{F}_q$ is algebraic over $\mathbb{F}_q(X_1, \dots, X_d)$ if and only if $u$ is $q$-automatic [cite: 172]. For $P(X, Y), Q(X, Y) \in \mathbb{F}_q[X, Y]$ where $Q(X, Y)$ has a non-zero constant term, the $p$-kernel of the coefficient sequence of $P(X, Y)/Q(X, Y)$ is finite [cite: 171]. Sharif and Woodcock and Harase independently extended Christol's theorem to multivariable power series over infinite ground fields of positive characteristic [cite: 173]. Diagonals of multivariate algebraic power series over fields of positive characteristic remain algebraic [cite: 170].

### Extensions to Prime-Power Moduli and Mahler Equations

For prime-power moduli $p^\alpha$ ($\alpha \ge 1$), Denef and Lipshitz proved that a sequence $a : \mathbb{Z}_{\ge 0} \to \mathbb{Z}/p^\alpha\mathbb{Z}$ is $p$-automatic if and only if there exists $b : \mathbb{Z}_{\ge 0} \to \mathbb{Z}_p$ such that $a(n) \equiv b(n) \pmod{p^\alpha}$ for all $n \ge 0$ and $\sum b(j)X^j$ is algebraic over $\mathbb{Z}_p[[X]]$ [cite: 174]. If a $k$-dimensional power series $f(x_1, \dots, x_k) \in \mathbb{Z}_p[[x_1, \dots, x_k]]$ is algebraic over $\mathbb{Z}_p(x_1, \dots, x_k)$ or $\mathbb{Z}_p[x_1, \dots, x_k]$, then its coefficient sequence modulo $p^\alpha$ is $p$-automatic for every $\alpha \ge 1$ [cite: 175]. Similarly, for $R, Q \in \mathbb{Z}_p[x_1, \dots, x_k]$ with $Q(0, \dots, 0) \not\equiv 0 \pmod p$, $\alpha \ge 1$, and a set partition $B$ of $\{1, \dots, k\}$, the $|B|$-dimensional coefficient sequence of $\mathcal{D}_B(R/Q) \bmod p^\alpha$ is $p$-automatic [cite: 175]. The upper bound on the minimal automaton size for an algebraic sequence modulo $p^\alpha$ is of the order of $p^{\alpha^3 h d}$, where $h$ and $d$ are the height and degree of the minimal annihilating polynomial modulo $p$ [cite: 159]. For the diagonal of a rational function in $k$ variables with degrees bounded by $L$, the state count is bounded by $|\mathcal{S}| \le p^{\alpha(p^{\alpha-1}L+1)^k}$ [cite: 175]. An arithmetic analogue of Christol's theorem replaces $\mathbb{F}_q[[t]]$ with the ring of Witt vectors $W_{O_K}(O_{\overline{K}})$ over the ring of integers $O_K$ of a number field $K$ [cite: 176].

Over commutative rings, Christol's theorem generalizes by replacing algebraic equations with Mahler equations and automaticity with regularity [cite: 169]. A $k$-Mahler operator with coefficients in a ring $\mathcal{H}$ is an element of the Ore algebra $\mathcal{H}\langle \phi_k, \phi_k^{-1} \rangle$ satisfying $\phi_k f(z) = f(z^k) \phi_k$ [cite: 177]. All regular power series satisfy Mahler equations [cite: 178], and for an algebraic series $f$ of degree $d$ over $\mathbb{F}_p(x)$, the linear dependence of $f, f^p, \dots, f^{p^d}$ over $\mathbb{F}_p(x)$ yields a Mahler equation of order $K \le d$ that translates into a divide-and-conquer recurrence for $f_n$ [cite: 179].

### Regular Sequences and Linear Representations

A sequence taking values in a commutative Noetherian ring $R$ is $q$-regular if the $R$-submodule generated by its $q$-kernel is finitely generated [cite: 180]. Over $\mathbb{Q}$ or $\mathbb{C}$, $f$ is $q$-regular if and only if there exist a vector-valued sequence $v : \mathbb{N}_0 \to \mathbb{C}^D$ whose first component is $f$ and matrices $A_0, \dots, A_{q-1}$ such that $v(qn + r) = A_r v(n)$ [cite: 181]. A $k$-regular sequence is $k$-automatic if and only if it takes only finitely many values [cite: 178], in which case an automaton can be computed from its linear representation using the semigroup trick and minimized via Schützenberger's algorithm [cite: 183]. Every $q$-recursive sequence is $q$-regular [cite: 181]. In the multidimensional setting, $(U, K)$-regular sequences $f: \mathbb{N}^d \to \mathbb{K}$ over a $d$-tuple of Pisot numeration systems admit explicit computable linear representations [cite: 184].

---

## Linear Cellular Automata and Two-Dimensional State-Space Systems

### Laurent Polynomial and Matrix Representations

A cellular automaton is a tuple $\langle S, (\mathbb{L}, +), T, f \rangle$ with finite state set $S$, $D$-dimensional lattice $\mathbb{L}$, neighborhood $T$, and local rule $f$ [cite: 185]. A linear cellular automaton (LCA) over $\mathbb{Z}_m^n$ has local rule $f(x_{-r}, \dots, x_r) = [\sum_{i=-r}^r M_i \cdot x_i]_m$ defined by matrices $M_i \in \text{Mat}(n, \mathbb{Z}_m)$ [cite: 186]. In one dimension, configurations in $\mathbb{Z}_m^{\mathbb{Z}}$ correspond to formal power series, finitary configurations correspond to Laurent polynomials $R_m := \mathbb{Z}_m[X, X^{-1}]$, and finitary LCAs act as $R_m$-module endomorphisms $a \mapsto A(X) \cdot a$ [cite: 187]. In two dimensions, linear local rules over $\mathbb{Z}_m$ correspond bijectively to Laurent polynomials in $\mathbb{Z}_m[x, x^{-1}, y, y^{-1}]$, and configurations in $\mathbb{Z}_m^{\mathbb{Z}^2}$ correspond to $\mathbb{Z}_m[[x, x^{-1}, y, y^{-1}]]$ [cite: 188]. For $d$-dimensional LCAs over $\mathbb{Z}_{p^l}^D$, the rule is a $D \times D$ matrix $T$ over $\mathbb{Z}_{p^l}[u_i, u_i^{-1}]_{1 \le i \le d}$, and the Cayley-Hamilton theorem yields $T^m = \sum_{j=0}^{m-1} \sum_{\vec{i} \in I} \lambda_{\vec{i},j} u^{\vec{i}} T^j$ [cite: 189]. In any commutative algebra of characteristic $p^l$, $(\sum_i X_i)^{p^{n+l-1}} = (\sum_i X_i^{p^n})^{p^{l-1}}$ for any $n > 0$ [cite: 189].

Under null boundary conditions on a finite $n$-dimensional grid of size $m_1 \times \dots \times m_n$ over $\mathbb{Z}_p$, a prolonged $\eta$-nearest neighborhood LCA has transition matrix $T_n$ constructed recursively via Kronecker products: $T_1 = S_{m_1}(l_1, r_1)$ and $T_k = I_{m_k} \otimes T_{k-1} + S_{m_k}(l_k, r_k) \otimes I_{\dim T_{k-1}}$ for $2 \le k \le n$. In 3D, two eigenvalues can sum to the negation of a third, causing irreversibility that does not occur in 2D [cite: 190]. For 2D finite CAs over $\mathbb{Z}_p^{mn}$ under Moore or von Neumann neighborhoods with mixed boundary conditions, reversibility conditions have been characterized [cite: 191].

A sequence of elements in $\mathbb{F}_q$ is $p$-automatic if and only if it is a column of a spacetime diagram of an LCA with memory over $\mathbb{F}_q$ with eventually periodic initial conditions in both directions [cite: 144]. An LCA over $\mathbb{F}_p$ with eventually constant initial conditions generates a $p$-automatic 2D spacetime diagram [cite: 144]. For an LCA over $\mathbb{Z}/m\mathbb{Z}$ generated by $C(x) \in (\mathbb{Z}/m\mathbb{Z})[x]$ with eventually constant initial conditions, the 2D spacetime diagram is $p$-automatic if and only if the set of prime divisors of $m$ for which $C(x) \bmod p$ is not a monomial is either $\{p\}$ or empty [cite: 144].

### Primary Factorization Over Finite Rings

Any finite commutative ring $R$ with identity decomposes as a direct product of finite commutative local rings $R \cong R_{(1)} \times \cdots \times R_{(\rho)}$ [cite: 193]. For modular rings, $\mathbb{Z}/m\mathbb{Z} \cong \prod_{i=1}^l \mathbb{Z}/p_i^{n_i}\mathbb{Z}$ via the Chinese Remainder Theorem [cite: 195]. Over $\mathbb{Z}/p^k\mathbb{Z}$, the group is cyclic, so additive cellular automata coincide with linear cellular automata [cite: 196]. If $\gcd(p, q) = 1$, an additive CA $(\mathbb{Z}_{pq}^{\mathbb{Z}}, F)$ is topologically conjugated to the product CA $(\mathbb{Z}_p^{\mathbb{Z}} \times \mathbb{Z}_q^{\mathbb{Z}}, [F]_p \times [F]_q)$, so properties preserved under product and topological conjugacy lift from $\mathbb{Z}_{p^k}$ to $\mathbb{Z}_m$ [cite: 194]. For a finitary LCA $S$ over $\mathbb{Z}_m$, when $m = p^k$ is a prime power, algebraic entropy satisfies $h_{alg}(S) = h_{alg}(\sigma^{\deg(S)})$, which fails for non-prime-power composite $m$ such as $\mathbb{Z}_6$ with $\lambda_{-1} = 4, \lambda_0 = 3$ [cite: 187].

### Dynamical Regimes, Nilpotency, and Decidability

For an LCA $F$ over $(\mathbb{Z}/m\mathbb{Z})^n$ with associated matrix $A$, sensitivity to initial conditions, non-equicontinuity, and the infinitude of the matrix semigroup $|\{A^1, A^2, \dots\}| = \infty$ are equivalent [cite: 196]. Sensitivity, equicontinuity, injectivity, surjectivity, topological transitivity, ergodicity, and positive expansivity are decidable for LCAs over $(\mathbb{Z}/m\mathbb{Z})^n$ and additive CAs over finite abelian groups [cite: 196, 197]. For Frobenius LCAs over $\mathbb{Z}_{p^k}^n$, sensitivity holds if and only if $\deg^+[p(X)] > 0$ or $\deg^-[p(X)] < 0$, where $\deg^\pm$ tracks extreme monomial degrees whose coefficients are not divisible by $p$ [cite: 186].

For a 1D LCA $\Delta$ over $(\mathbb{Z}/m\mathbb{Z})^n$ with Laurent polynomial matrix $M(X)$, $\Delta$ is surjective if and only if $p \nmid \det M(X)$ for every prime $p \mid m$ [cite: 198]. For a finitary LCA over $\mathbb{Z}_{p^k}$, surjectivity, bijectivity, invertibility with an LCA inverse, and $|\text{supp}^*(S)| = 1$ are equivalent [cite: 187]. Over $\mathbb{Z}_{p^k}$ ($k \ge 2$), $T_{f[l,r]}$ with $f = \sum_{i=l}^r \lambda_i x_{n+i} \pmod{p^k}$ is invertible when $\gcd(p, \lambda_r) = 1$ and $p \mid \lambda_i$ for all $i \ne r$ [cite: 199]. For surjective additive CAs over $\mathbb{Z}_{p^k}^{\mathbb{Z}}$ with $L = \min\{j : \gcd(a_j, p) = 1\}$ and $R = \max\{j : \gcd(a_j, p) = 1\}$, $L = R = 0$ implies equicontinuity with dense strictly temporally periodic points $STP(F)$ [cite: 194]. For $n \ge 2$, $n$-dimensional CAs are never positively expansive [cite: 200].

A map $f: X \to X$ is nilpotent if $f^{n_0} = c$ is constant for some $n_0 \ge 1$ [cite: 201]. For a linear CA $\tau$ on a linear-sofic subshift $\Sigma \subset A^G$ over a field, nilpotency is equivalent to $\tau^{n_0} = 0$ and to the limit set reducing to the zero configuration [cite: 201]. For CAs on $\mathbb{Z}^d$ with $d \ge 2$, the nilpotency problem and reversibility are undecidable in general [cite: 191]. For group CAs in $d$ dimensions, valid spacetime diagrams $ST(F) \subseteq \mathbb{G}^{\mathbb{Z}^{d+1}}$ form a $(d+1)$-dimensional group shift, making injectivity, surjectivity, nilpotency, periodicity, eventual periodicity, equicontinuity, and sensitivity decidable [cite: 203].

### Two-Dimensional Roesser and Fornasini-Marchesini Models

The 2D quarter-plane causal linear Roesser state-space model partitions the state into horizontal $x_h(n_1, n_2)$ and vertical $x_v(n_1, n_2)$ components:
$$\begin{bmatrix} x_h(n_1+1, n_2) \\ x_v(n_1, n_2+1) \end{bmatrix} = \begin{bmatrix} A_{11} & A_{12} \\ A_{21} & A_{22} \end{bmatrix} \begin{bmatrix} x_h(n_1, n_2) \\ x_v(n_1, n_2) \end{bmatrix} + \begin{bmatrix} B_1 \\ B_2 \end{bmatrix} u(n_1, n_2)$$
with $y(n_1, n_2) = C_1 x_h + C_2 x_v + D u$ [cite: 204]. Both the Attasi and Fornasini-Marchesini models embed into the Roesser model [cite: 206]. The Fornasini-Marchesini model II takes the form $x(i+1, j+1) = A_0 x(i,j) + A_1 x(i+1, j) + A_2 x(i, j+1) + B u(i, j)$ [cite: 207]. The Cayley-Hamilton theorem extends to 2D Roesser systems: only transition matrices $T_{k,l}$ in $[0, n_1] \times [0, n_2]$ are linearly independent [cite: 208].

For 2D linear systems over finite fields, distinct notions of reachability exist: local reachability (full row rank of the reachability matrix $\mathcal{R}$) and modal reachability (right factor-primeness of $[I_s - A_1 z_1 - A_2 z_2; B_1 z_1 + B_2 z_2]^T$), which are not equivalent in 2D [cite: 209]. Over an arbitrary commutative ring $R$, duality between observability of $(C, A)$ and controllability of $(A^T, C^T)$ fails in general: controllability of $(A^T, C^T)$ implies observability of $(C, A)$, but the converse can fail because an injective $R$-module map need not be residually injective modulo maximal ideals [cite: 210]. Over a principal ideal domain $R$, a sequence with finite Hankel matrix rank $n$ admits a reachable and observable realization of rank $n$ [cite: 211, 212]. For multidimensional sequences, the Berlekamp-Massey-Sakata and SCALAR-FGLM algorithms compute kernels of multi-Hankel matrices to find minimal Gröbner bases of linear recurrence relations [cite: 213].

### Multidimensional Shifts of Finite Type and Group Shifts

A $\mathbb{Z}^d$-subshift of finite type (SFT) is defined by a finite set of forbidden patterns [cite: 214]. Unlike 1D SFTs, 2D SFTs can be nonempty without periodic points, and the tiling/non-emptiness problem is undecidable [cite: 216]. In contrast, group shifts $X \le \mathcal{A}^{\mathbb{Z}^2}$ over a finite group $\mathcal{A}$ satisfy the descending chain condition (Kitchens-Schmidt), have dense periodic configurations, and have decidable tiling and extension problems [cite: 216]. For a finite abelian group $G$, the $\mathbb{Z}^2$-action $\sigma_G$ on $X_G = \{x \in G^{\mathbb{Z}^2} \mid x_{n,m} + x_{n+1,m} = x_{n,m+1}\}$ has periodic point data that uniquely determines $G$ up to isomorphism [cite: 218]. Markov subgroups of $(\mathbb{Z}/2\mathbb{Z})^{\mathbb{Z}^2}$ form modules over Laurent polynomial rings, where shifts correspond to multiplication by monomials [cite: 219].

---

## Discrete Prefix-Sum Operators, Pascal Matrices, and Section Operators

### Lower-Triangular Toeplitz and Nilpotent Matrix Algebras

An $n \times n$ lower-triangular Toeplitz matrix $V = v I_n + \sum_{k=1}^{n-1} v_k Z^k$ is generated by the nilpotent lower shift matrix $Z$ ($Z_{i,j} = 1_{i=j+1}$) [cite: 220, 221]. The set $\mathbb{L}^n$ of $n \times n$ lower-triangular Toeplitz matrices forms a commutative subalgebra, coinciding with matrices commuting with $Z$ [cite: 221]. An $M \times M$ lower-triangular Toeplitz matrix with constant diagonal $a_0$ decomposes as $a_0 I_M + N$ where $N^M = 0$; when $a_0$ is invertible, its inverse is a finite polynomial in $N$ [cite: 223, 224]. For circulant matrices $T_{n,m}$ over $\mathbb{Z}_p$, nilpotency holds if and only if $p \mid m$ and $n \mid m p^k$ for some $k \ge 0$, with nilpotency index $\lceil p^a / (p^b - 1) \rceil$ where $p^a \mid n$ and $p^b \mid m$ [cite: 225].

For a square matrix $A$ over a finite field $K$, $A$ admits a generalized Jordan canonical form $\text{diag}(J_1, \dots, J_t)$ [cite: 226]. The tensor product of Jordan blocks satisfies $J_r(\alpha) \otimes J_s(\beta) \sim \bigoplus_{t \ge 1} c_{r,s,t} J_t(\alpha\beta)$ [cite: 227]. Over a Galois ring $GR(p^r, s)$ with maximal ideal $\mathfrak{m}$, the Smith Normal Form $D = SAT$ exists and is well-defined, with diagonal entries $d_j \in \mathfrak{m}^{i_j} \setminus \mathfrak{m}^{i_j+1}$ ($0 \le i_1 \le \dots \le r$) [cite: 229]. Over a finite chain ring (a finite local ring with principal maximal ideal, including $\mathbb{Z}/p^k\mathbb{Z}$ and Galois rings), McCoy's rank coincides with the largest $r$ such that a unit $r \times r$ minor exists, and every matrix admits a unique rank profile matrix [cite: 231].

### Pascal Matrices Modulo Primes and Prime Powers

The lower-triangular Pascal matrix $P_n = (\binom{i-1}{j-1})_{1 \le i,j \le n}$ factors over $\mathbb{Z}$ as $E_{n-1} \cdots E_1$ where $E_k = I + \sum_{j=k}^{n-1} e_{j+1} e_j^T$ [cite: 232]. Modulo a prime $p$, $Pasc_{p^r}(\mathbb{F}_p) = Pasc_p(\mathbb{F}_p)^{\otimes r}$ [cite: 233]. By Lucas's theorem, for base-$p$ expansions $m = \sum m_i p^i$ and $n = \sum n_i p^i$, $\binom{m}{n} \equiv \prod \binom{m_i}{n_i} \pmod p$ [cite: 234]. Equivalently, $\binom{m}{n} \equiv 0 \pmod p$ if and only if at least one digit $n_i > m_i$ [cite: 234]. The number of nonzero entries in row $n$ of Pascal's triangle modulo $p$ is $\prod_{i=0}^l (n_i + 1)$ (which is $2^{s(n)}$ for $p = 2$, where $s(n)$ is the binary sum of digits) [cite: 235].

By Kummer's theorem, the $p$-adic valuation $\nu_p\binom{n}{m}$ equals the number of carries when adding $m$ and $n - m$ in base $p$, or $\frac{S_p(m) + S_p(n-m) - S_p(n)}{p-1}$ [cite: 237]. Modulo prime powers $p^k$ ($k \ge 2$), Pascal's triangle is not a limit of tensor powers, but remains $p$-automatic and can be generated by 2D morphisms [cite: 238]. Modulo $p^k$, holes in the modulo $p^{k-1}$ Sierpinski pattern are progressively filled with additional triangles [cite: 239]. For $p \ge 5$ and $0 \le n_0, m_0 < p$, Davis and Webb proved $\binom{np^k+n_0}{mp^k+m_0} \equiv \binom{np^{\lfloor (k-1)/3 \rfloor}}{mp^{\lfloor (k-1)/3 \rfloor}} \binom{n_0}{m_0} \pmod{p^k}$ [cite: 240]. For arbitrary $p^\alpha$, the number of nonzero entries modulo $p^\alpha$ in row $n$ is $p$-regular and expressible as a polynomial in block digital functions $|n|_w$ [cite: 242]. For powers of $2$, the symmetry $\nu_2\binom{n+t}{t} = \nu_2\binom{2^\lambda - 1 - t}{n}$ transfers row counts to columns [cite: 242]. Modulo $2^\alpha$ ($\alpha \in \{2, 3\}$) and odd $r$, the count $a_{2^\alpha, r}(n)$ of entries congruent to $r$ in row $n$ is either $0$ or a power of $2$ [cite: 237].

### Binomial Transforms and Discrete Integration

The forward difference operator $\Delta f(x) = f(x+1) - f(x)$ satisfies $\Delta \binom{x+a}{k} = \binom{x+a}{k-1}$ [cite: 243] and has a right inverse discrete integration (prefix-sum) operator $(Rx)_1 = 0$, $(Rx)_{n+1} = \sum_{i=1}^n x_i$ [cite: 244]. Iterated summation of binomial coefficients satisfies $\sum_{l=0}^p \binom{l+k-1}{k-1} = \binom{p+k}{k}$ [cite: 245]. In the $\mathbb{Z}_m$-module $\mathbb{Z}_m^{\mathbb{N}}$, any periodic sequence decomposes uniquely into an idempotent sequence and a nilpotent sequence (vanishing under finite $\Delta$), where nilpotent sequences are finite sums of iterated prefix sums of constant sequences [cite: 246]. By the Chinese Remainder Theorem, a sequence $f$ over $\mathbb{Z}_m$ is nilpotent if and only if each $p_i$-part $f_{p_i}$ is nilpotent, with nilpotency index $\eta(f) = \max_i \eta(f_{p_i})$ and period $\tau(f) = \text{lcm}_i \tau(f_{p_i})$ [cite: 246].

If $b_n = \sum_{k=0}^n \binom{n}{k} a_k$ and $a_n = \sum_{k=0}^n (-1)^{n-k} \binom{n}{k} b_k$, their generating functions satisfy $B(x) = \frac{1}{1-x} A(\frac{x}{1-x})$ [cite: 247]. In particular, $\sum_{n=k}^\infty \binom{n}{k} x^{n-k} = (1-x)^{-k-1}$ [cite: 248].

### Cartier and Section Operators on Power Series

For base $k \ge 2$ and $0 \le r < k$, the univariate Cartier (or section/decimation) operator $\Lambda_{k,r}$ (also denoted $S_r$) acts on formal power series by $\Lambda_{k,r}(\sum_{n \ge 0} a_n z^n) = \sum_{n \ge 0} a_{kn+r} z^n$ [cite: 178, 249]. A power series $f(z) \in k[[z]]$ is $k$-regular if and only if the vector space generated by iterated applications of $\Lambda_{k,r}$ to $f(z)$ is finite-dimensional [cite: 178]. For prime radix $p$, $S_r$ satisfies the product rule $S_r[f(x)g(x)] = \sum_{s+t \equiv r \pmod p} x^{\lfloor (s+t)/p \rfloor} S_s f(x) S_t g(x)$, and $S_r[f(x)h(x^p)] = S_r[f(x)] h(x)$ [cite: 179]. On formal derivatives in characteristic zero, $\varphi_p(\sum a_k x^k) = \sum a_{pk} x^k$ satisfies $\varphi_p \circ \theta_i = p \theta_i \circ \varphi_p$ for $\theta_i = x_i \partial_{x_i}$; a series $h$ is a formal derivative if and only if $\varphi_p^s(h) \equiv 0 \pmod{p^s}$ for all $s \ge 1$ [cite: 250].

On rational functions $\omega = g(x)/f(x)^k$, the Cartier operator $\mathscr{C}_p$ produces a rational function with denominator $\prod_{y: y^p = x} f(y)^k$ [cite: 251]. Modulo prime powers $p^\alpha$, if $f, g \in \mathbb{Z}_p[[x_1, \dots, x_k]]$ and $r \in \{0, \dots, p-1\}^k$, then $\Lambda_r(g(x) \cdot f(x)^{p^\alpha}) \equiv \Lambda_r(g(x)) \cdot f(x)^{p^{\alpha-1}} \pmod{p^\alpha}$ [cite: 175]. For rational functions $Q(x)/P(x)$ where $p \nmid P_0$, choosing $\rho$ with $r - 1 \le \rho - \lceil \rho/p \rceil$ yields a $p$-linear scheme generating coefficients modulo $p^r$ because $\Theta_p(x^{u-l}/P(x)^\rho)$ stays within the finite monomial basis supported in $\rho B(\Delta)$ modulo $p^r$ [cite: 252]. Shearing bivariate series via $x \mapsto xy^{-1}$ emulates the Cartier operator on Laurent polynomials $\mathcal{R}_{p^\alpha}[x, y, y^{-1}]$ via $S \mapsto \Lambda_{r,0}(S Q^{p^\alpha - p^{\alpha-1}})$ [cite: 159].

Several structural gaps exist in the literature regarding these operators:
- Explicit closed-form formulas for the Jordan block sizes and multiplicities of the lower-triangular Pascal matrix $P_n$ modulo $p$ or $p^k$, the Smith normal form invariant factors of $P_n - I_n$ over $\mathbb{Z}/p^k\mathbb{Z}$, and the multiplicative order of $(I - Z)^{-1}$ on sequences of length $b^n$ modulo $p^k$ are not resolved in the retrieved sources.
- Explicit radix-$b$ section operator evaluations $S_{f_0}$ on $(\sum_{f=0}^{b-1} \binom{f}{s} z^f) F(z^b) / (1 - z)^j$ over $\mathbb{Z}/p^k\mathbb{Z}$ for arbitrary $b \ge 2$ and closed-form expressions for the coefficients $c_i(b, j, s, f_0)$ in $(Y^j G)(bq + f_0) = \sum_{i=0}^j c_i (Y^i F)(q)$ are not resolved.
- Spectral, Jordan, and nilpotent decompositions of the finite-rank $b$-adic transfer matrix acting on $\{(Y^i F)(q)\}_{0 \le i \le j}$ over $\mathbb{Z}/p^k\mathbb{Z}$, contrasting $p \nmid b$ with $p \mid b$, and exact nilpotency indices for $Y^j$ on truncated sequences of length $b^n$ over $\mathbb{Z}/p^k\mathbb{Z}$ are not resolved.

### Hensel Lifting and Witt Vectors

Hensel's lemma lifts simple roots of $g(X)$ from $\mathbb{Z}/p\mathbb{Z}$ to $\mathbb{Z}/p^e\mathbb{Z}$ and $\mathbb{Z}_p$ [cite: 254]. In the multivariate setting for $m$ polynomials in $n$ variables, a zero modulo $p^{k-1}$ lifts modulo $p^k$ and to $\mathbb{Z}_p^n$ via $f(x + p^{k-1}t) \equiv f(x) + D_f(x) \cdot p^{k-1}t \pmod{p^k}$ when the Jacobian $D_f(x)$ satisfies a rank condition [cite: 254]. For multivariate functions $F : \mathbb{Z}_p^n \to \mathbb{Z}_p$, a multidimensional Hensel lifting lemma holds for classes of $p^\alpha$-Lipschitz and $1$-Lipschitz functions characterized via their van der Put coefficients [cite: 255]. In $\mathbb{Z}_p^n$ ($n \ge 2$), if $f, g \in \mathbb{Z}_p[x_1, \dots, x_n]$ satisfy $f(a) \equiv g(a) \equiv 0 \pmod p$ and the Jacobian $J((f,g), a)$ has rank $2$ modulo $p$, then for $k \ge l > 0$, the Haar measure of $\{x \in a + (p\mathbb{Z}_p)^n \mid f(x) \equiv 0 \pmod{p^k}, g(x) \equiv 0 \pmod{p^l}\}$ is $p^{-n-k-l+2}$ [cite: 256].

The Witt polynomials $W_n(x_0, \dots, x_n) = \sum_{i=0}^n p^i x_i^{p^{n-i}}$ define the ring of $p$-typical Witt vectors, where polynomials $f_i$ express the $i$-th component of $f(\hat{x} + p^l \hat{z})$ in terms of $x$ and truncations $\rho_{i+1}(\hat{z})$ [cite: 257, 258]. The ring of big Witt vectors $W(A) = (1 + tA[[t]])^\times$ contains the rational Witt vectors $W^{\text{rat}}(A)$ as a dense subgroup in the $t$-adic topology [cite: 260].

---

## p-Adic Dynamics, Mahler Expansions, and Profinite Completions

### Profinite and 1-Lipschitz Dynamics

On $\mathbb{Z}_p = \varprojlim \mathbb{Z}/p^n\mathbb{Z}$, each cylinder $a + p^N \mathbb{Z}_p$ has normalized Haar measure $p^{-N}$, whose pushforward under reduction modulo $p^n$ is the uniform probability measure on $\mathbb{Z}/p^n\mathbb{Z}$ [cite: 261]. A map $T: G \to G$ on a profinite group is quotient-preserving if the cosets of open normal subgroups $N$ through which $T$ factors form a base for the topology; multiplication by $GL_2(\mathbb{Z}_p)$ on $\mathbb{Z}_p^2$ is quotient-preserving [cite: 262]. For a second-countable profinite group $G$, a quotient-preserving map $T$ is measure-preserving and ergodic with respect to Haar measure if and only if each induced map $T_N$ on $G/N$ is minimal (single-cycle) [cite: 262].

A function $f: \mathbb{Z}_p^n \to \mathbb{Z}_p$ is 1-Lipschitz (compatible) if $|f(x) - f(y)|_p \le |x - y|_p$, equivalently $x \equiv y \pmod{p^k} \implies f(x) \equiv f(y) \pmod{p^k}$ for all $k \ge 1$ [cite: 263, 264]. A 1-Lipschitz map $F: \mathbb{Z}_p^n \to \mathbb{Z}_p^n$ is measure-preserving (respectively ergodic) with respect to normalized Haar measure if and only if it is bijective (respectively transitive, i.e., a single cycle) modulo $p^k$ for all $k \ge 1$ [cite: 263]. All 1-Lipschitz functions $\mathbb{Z}_p^n \to \mathbb{Z}_p^n$ have zero topological and metric entropy, and any ergodic 1-Lipschitz map is uniquely ergodic and never weak mixing [cite: 263]. An affine map $f(z) = az + b$ on $\mathbb{Z}_p$ is ergodic if and only if $b \not\equiv 0 \pmod p$ and $a \equiv 1 \pmod p$ [cite: 263], and is a finite automaton function if and only if $a, b \in \mathbb{Z}_p \cap \mathbb{Q}$ [cite: 263]. The class of 1-Lipschitz functions $\mathbb{Z}_p \to \mathbb{Z}_p$ coincides with synchronous automaton functions over $\mathbb{F}_p$ [cite: 266].

A polynomial $f \in \mathbb{Z}_p[x]$ of degree $\ge 2$ induces a minimal decomposition $\mathbb{Z}_p = \mathcal{P} \sqcup \mathcal{M} \sqcup \mathcal{B}$ into a finite set of periodic points $\mathcal{P}$, at most countably many clopen minimal subsystems $\mathcal{M}_i$ (which are Legendre sets), and their attracting basins $\mathcal{B}$ [cite: 267]. The $p$-adic shift $\mathcal{S}^k(x) = \lfloor x/p^k \rfloor$ on $\mathbb{Z}$ extends continuously to $\mathbb{Z}_p$ [cite: 269].

### Mahler Series and van der Put Bases

By Mahler's theorem, every continuous function $f: \mathbb{Z}_p \to \mathbb{Z}_p$ (or $\mathbb{Q}_p$) has a unique uniformly convergent Mahler expansion $f(x) = \sum_{n=0}^\infty a_n \binom{x}{n}$ with $|a_n|_p \to 0$, where $a_n = \Delta^n f(0) = \sum_{j=0}^n (-1)^{n-j} \binom{n}{j} f(j)$ [cite: 270, 271]. In the multivariate setting, $f: \mathbb{Z}_p^n \to \mathbb{Z}_p$ is continuous if and only if it admits a uniformly convergent series $\sum a_{i_1, \dots, i_n} \binom{x_1}{i_1} \cdots \binom{x_n}{i_n}$ with $a_{i_1, \dots, i_n} \to 0$, and is 1-Lipschitz if and only if $|a_{i_1, \dots, i_n}|_p \le p^{-\nu(i_1, \dots, i_n)}$ where $\nu(i_1, \dots, i_n) = \max_k \lfloor \log_p i_k \rfloor$ [cite: 263]. Under the Iwasawa isomorphism $\mathbb{Z}_p[[\mathbb{Z}_p]] \cong \mathbb{Z}_p[[T]]$, the Mahler basis is dual to $(\binom{[1]-[0]}{n})_{n \in \mathbb{N}}$ [cite: 273].

The van der Put basis $\{\chi(m, x)\}_{m \ge 0}$ of $C(\mathbb{Z}_p, \mathbb{Q}_p)$ consists of characteristic functions of clopen balls $m + p^{l(m)} \mathbb{Z}_p$ where $l(0) = 0$ and $l(m) = \lfloor \log_p m \rfloor + 1$ for $m > 0$. Every continuous function $f$ has a unique expansion $f(x) = \sum_{m=0}^\infty B_m \chi(m, x)$ with $B_m = f(m) - f(m_-)$ for $m \ge p$ (where $m_-$ removes the most significant base-$p$ digit) and $B_m = f(m)$ for $m < p$ [cite: 274]. A function $f: \mathbb{Z}_p \to \mathbb{Z}_p$ is 1-Lipschitz if and only if $|B_m|_p \le p^{-\lfloor \log_p m \rfloor}$ for all $m \ge 0$ [cite: 275]. For $p = 2$, $f$ modulo $2^3$ is given by $\sum_{m=0}^7 2^{\lfloor \log_2 m \rfloor} b_m \chi(m, x)$, and transitivity criteria modulo $8$ (Larin's criterion) are expressed directly in terms of Mahler or van der Put coefficients [cite: 274].

### p-Adic Path Set Fractals and Profinite Automata

A $p$-adic path set fractal $Y = \phi(\mathcal{P}) \subset \mathbb{Z}_p$ is the image of infinite labeled paths from the initial state of a finite directed graph $\mathcal{G}$ under the $p$-adic radix map [cite: 140, 276]. Its Hausdorff dimension is $d_H(Y) = \log_p \sigma(A(\mathcal{G}))$, where $\sigma(A(\mathcal{G}))$ is the spectral radius of the adjacency matrix of $\mathcal{G}$ [cite: 140].

Profinite automata extend finite automata to $\mathbb{Z}_p$: a profinite automaton $(\mathcal{S}, \Sigma_p, \delta, \overline{s}, \mathbb{Z}_p, \tau)$ has the property that its projection modulo $p^\alpha$ is equivalent to a finite automaton for every $\alpha \ge 0$ [cite: 277]. For sequences in $\mathbb{Z}_p$ whose projections modulo $p^\alpha$ are $p$-automatic for all $\alpha \ge 0$, compatible finite automata form an inverse limit yielding a profinite automaton [cite: 277].

---

## Asymptotic Densities, Measures, and Fractal Geometry

### Densities in Automatic and Morphic Sets

For $A \subseteq \mathbb{N}$, the asymptotic (natural) density is $d(A) = \lim_{n \to \infty} |A \cap [1, n]|/n$, and the logarithmic density is $\delta(A) = \lim_{n \to \infty} \frac{1}{\log n} \sum_{k \le n, k \in A} \frac{1}{k}$ [cite: 279]. For automatic sequences, logarithmic densities always exist for every letter [cite: 280]. Ordinary asymptotic densities need not exist, depending on the final strongly connected components of the automaton; however, whenever the asymptotic density of an automatic sequence exists, it is a computable rational number [cite: 280]. More generally, the upper and lower asymptotic densities of any automatic set are recursively computable rational numbers [cite: 282]. By contrast, asymptotically 2-automatic sequences can achieve any real frequency $\theta \in [0, 1]$ [cite: 281], and non-uniform morphic sets can have irrational algebraic densities (such as $1/\rho^2$ for the Fibonacci word, where $\rho = (\sqrt{5}+1)/2$) [cite: 282].

For a primitive, nonperiodic $d$-dimensional substitution of constant length $K = l_1 \cdots l_d$, letter frequencies are given by the normalized right Perron eigenvector of the $M \times M$ substitution matrix [cite: 283]. When a primitive 2D substitution tiling has an irrational expansion factor $\lambda$, tile frequencies are irrational [cite: 284]. In 2D direct product substitutions $\theta \times \theta$, it is conjectured that the coincidence density fails to exist whenever both eigenvalues of $M_\theta$ have modulus strictly greater than $1$ [cite: 285].

The Cobham-Semenov theorem states that a subset $X \subseteq \mathbb{N}^d$ is both $k$-recognizable and $l$-recognizable for multiplicatively independent $k$ and $l$ if and only if it is semi-linear (definable in Presburger arithmetic) [cite: 286]. In the density setting, if a $k$-automatic sequence and an $l$-automatic sequence (for multiplicatively independent $k, l$) coincide almost everywhere (outside a set of upper density zero), then both coincide almost everywhere with a periodic sequence [cite: 288].

### Absorbing Markov Chains and Finite-State Transducers

A 2-deterministic, 2-complete 2-automaton induces a Markov chain on its state set $Q$ where each transition has weight $1/|A|$ or $1/|B|$ [cite: 289]. In an absorbing Markov chain with $t$ transient states and $r$ absorbing states, ordering transient states first gives the canonical transition matrix $P = \begin{pmatrix} Q & R \\ 0 & I_r \end{pmatrix}$ [cite: 290]. The matrix $I - Q$ is invertible, and the fundamental matrix $N = (I - Q)^{-1} = \sum_{k=0}^\infty Q^k$ gives absorption probabilities $B = NR$ and expected absorption times $t = Nc$ where $c = (1, \dots, 1)^T$ [cite: 290]. In probabilistic verification of a finite Markov chain $\mathcal{M}$ against an $\omega$-regular property represented by a deterministic Rabin automaton $\mathcal{A}$, the probability of satisfaction equals the probability of reaching an accepting bottom strongly connected component (BSCC) in $\mathcal{M} \otimes \mathcal{A}$ [cite: 293].

For an arbitrary finite automaton $\mathfrak{A}$ over $\{0, \dots, p-1\}$, its limit plot $\mathcal{P}(\mathfrak{A})$ in the unit square $\mathbb{I}^2$ satisfies a 0-1 Lebesgue measure dichotomy: either $\alpha(\mathfrak{A}) = 0$ (equivalently, $\mathcal{P}(\mathfrak{A})$ is nowhere dense in $\mathbb{I}^2$), or $\alpha(\mathfrak{A}) = 1$ (equivalently, $\mathcal{P}(\mathfrak{A}) = \mathbb{I}^2$) [cite: 263]. Infinite paths reaching a minimal subautomaton in finite steps correspond to a disjoint union of $p$-adic balls of nonzero radii, whereas paths never reaching a minimal subautomaton form a set of Haar measure $0$ [cite: 263]. Under the Monna map, $p$-adic Haar measure $\mu$ on $\mathbb{Z}_p$ is preserved as Lebesgue measure $\lambda$ on $[0, 1]$ [cite: 263].

### Perron-Frobenius Theory and Self-Affine Sets

For a primitive transfer matrix, the Perron-Frobenius theorem guarantees a simple positive real eigenvalue equal to the spectral radius $\rho$ [cite: 294]. For a graph-directed iterated function system (GD-IFS) with similarity maps on nonoverlapping sets, the Hausdorff dimension $t_*$ satisfies Moran's equation $\Phi(t_*) = 1$, and for a shift of finite type with adjacency matrix $A$ and scale $N$, $N^{\delta_A} = r(A)$ [cite: 297].

For Bedford-McMullen self-affine carpets on an $n \times m$ grid ($n \ge m$) with $t_j$ chosen rectangles in row $j$, $\dim_H(S) = \log_m(\sum_{j=0}^{m-1} t_j^{\log_n m})$, which coincides with the box-counting dimension if and only if the carpet has uniform fibres [cite: 298, 299]. For an integral self-affine set $T(A, D) \subset \mathbb{R}^n$ satisfying $A(T) = \bigcup_{d \in D} (T + d)$ with expanding integer matrix $A$ and $D \subset \mathbb{Z}^n$, the Lebesgue measure $\lambda(T)$ is always a rational number and can be computed exactly from the uniform Bernoulli measure of left-infinite paths in a finite directed graph (the nucleus of $\Gamma(A, K)$) [cite: 300]. For closed $k$-automatic subsets $X = V_k(\mathcal{A}) \subseteq [0, 1]^n$ recognized by a closed, trim automaton $\mathcal{A}$, $d_H(X) = d_B(X) = \frac{1}{\log k} h(L(\mathcal{A}))$ [cite: 301].

### Scaling Limits and Fractal Dimensions of Spacetime Diagrams

For a $p^m$-state linear cellular automaton from a single-site seed $x_0$, the scaled nonzero support $\lim_{k \to \infty} S(p^k - 1)/p^k$ exists [cite: 302]. For Rule 150, this limit set has Hausdorff dimension $\log(1 + \sqrt{5})/\log 2$ [cite: 302]; for Pascal's triangle modulo 2, the Sierpinski triangle has Hausdorff dimension $\ln 3 / \ln 2$ [cite: 303]. In $D$-dimensional discrete spin systems with linear update rule $x(t+1)_r = x(t)_r + \sum_{j=1}^{D-1} x(t)_{r-e_j} \pmod p$, the admissible configurations form a fractal code of dimension $\mathcal{D}_p^{(D)} = \log\left(\frac{p(p+1)\cdots(p+D-1)}{D!}\right)/\log p$ [cite: 304]. For 1D LCAs over finite abelian groups formulated as matrix substitution systems, the fractal dimension of the spacetime diagram is the base-$2$ logarithm of the second largest eigenvalue of the substitution transition matrix [cite: 3]. For sequences encoding coefficients of powers of a polynomial $f$ over $\mathbb{F}_p$, the double sequence is $p$-automatic and the fractal dimension is $\log_p(\lambda)$, where $\lambda$ is the Perron-Frobenius eigenvalue of an associated integer matrix [cite: 305]. For the Conant gasket specifically, exact zero-set density or measure formulas for $(b, m) = (2, 8)$ or $(2, 2^k)$ are not resolved in the retrieved literature.

---

## Non-Abelian and Three-Dimensional Generalizations

### Racks, Quandles, and Biquandles

A right rack $(X, \triangleleft)$ satisfies right self-distributivity $(x \triangleleft y) \triangleleft z = (x \triangleleft z) \triangleleft (y \triangleleft z)$ with bijective right translations $x \mapsto x \triangleleft y$, and it is a quandle if additionally $x \triangleleft x = x$ [cite: 306]. Left shelves are defined via $x \triangleright (y \triangleright z) = (x \triangleright y) \triangleright (x \triangleright z)$ [cite: 307]. On a module $A$ over $\mathbb{Z}[t, t^{-1}]$, $x \triangleright y = tx + (1-t)y$ defines an Alexander (affine) quandle [cite: 310]. On an arbitrary non-abelian group $G$, conjugation $g \triangleleft h = h^{-1}gh$ defines a conjugation quandle [cite: 311], $a * b = ba^{-1}b$ defines the core quandle [cite: 310], and $x * y = f(xy^{-1})y$ for $f \in \text{Aut}(G)$ defines a generalized Alexander quandle [cite: 312].

A birack $(X, \sigma)$ is a non-degenerate set-theoretic solution $\sigma(x, y) = (\sigma^1(x, y), \sigma^2(x, y))$ of the Yang-Baxter equation, meaning $\sigma^1(x, \cdot)$ and $\sigma^2(\cdot, y)$ are bijective [cite: 314]. It is a biquandle if there exists a bijection $s: X \to X$ such that $\{(x, y) : \sigma(x, y) = (x, y)\} = \{(x, s(x)) : x \in X\}$ [cite: 314]. A rack $(X, \triangleleft)$ yields an elementary (one-sided) set-theoretic Yang-Baxter solution $r_\triangleleft(x, y) = (y, x \triangleleft y)$ in which one component passes unchanged [cite: 306, 315]. Conversely, any elementary solution defines a self-distributive groupoid on $X$, which is a rack if non-degenerate [cite: 315]. For a finite group $X$ and a function $\rho: X \to X$, $r(x, y) = (xy\rho(x)^{-1}, \rho(x))$ is a left non-degenerate Yang-Baxter solution if and only if $\rho$ is a metahomomorphism satisfying $\rho(xy\rho(x)^{-1}) = \rho(x)\rho(y)\rho^2(x)^{-1}$ [cite: 316].

Shadow colorings of planar diagrams by a quandle $X$ assign colors to both arcs and complementary regions: at a crossing with arcs $a, b, a * b$ and source region $r$, the remaining regions are colored $r * a, r * b, (r * a) * b$ [cite: 317]. There is a bijection between biquandle colorings and quandle colorings for classical and surface links [cite: 318]. Rack cohomology $H_R^k(S; A)$ and quandle cohomology define state-sum invariants, with non-abelian 2-cocycles taking values in non-abelian groups [cite: 319].

### Braces, Skew Braces, and Set-Theoretic Yang-Baxter Solutions

A left brace $(A, +, \cdot)$ is an abelian group $(A, +)$ with a second group operation $\cdot$ satisfying $a(b + c) + a = ab + ac$ [cite: 321]. Every non-degenerate involutive Yang-Baxter solution arises from a left brace [cite: 322]. A skew left brace $(A, \cdot, \circ)$ drops the requirement that $(A, \cdot)$ is abelian, requiring $a \circ (bc) = (a \circ b)a^{-1}(a \circ c)$ [cite: 323]. Every skew left brace yields a set-theoretic Yang-Baxter solution $r_B(a, b) = (-a + a \circ b, (-a + a \circ b)^{-1} \circ a \circ b)$ [cite: 311]. On arbitrary groups $G$, $\mathbb{Y}_1(x, y) = (yxy, y^{-1})$, $\mathbb{Y}_2(x, y) = (x^{-1}, xyx)$, $\mathbb{Y}_3(x, y) = (yx^{-1}y, y)$, and $\mathbb{Y}_4(x, y) = (x, xy^{-1}x)$ are Yang-Baxter maps [cite: 324].

In 2D grid models, shadow line constructions for skew RSK dynamics upgrade colors when two lines of the same color $C$ meet [cite: 325], while Miura-type transformations relate Yang-Baxter maps on edges to 3D-consistent quad maps on vertices [cite: 326]. Inverse limits of compatible Yang-Baxter or $n$-simplex solutions over $\mathbb{Z}/p^k\mathbb{Z}$ define solutions over $\mathbb{Z}_p$ [cite: 315].

### Discrete Connections and Higher Lattice Gauge Theory

On $\Gamma$, a discrete $G$-connection for a group $G$ assigns $g_e \in G$ to each edge [cite: 327]. In 2-lattice gauge theory, the gauge group is replaced by a crossed module $\mathcal{H} = (\partial: H \to G, \triangleright)$ (a strict 2-group) satisfying equivariance $\partial(g \triangleright h) = g \partial(h) g^{-1}$ and the Peiffer identity $\partial(h_1) \triangleright h_2 = h_1 h_2 h_1^{-1}$, where edges are colored by $G$ and faces by $G \times H$ [cite: 329]. A fake-flat 2-gauge configuration defines a 2D surface holonomy invariant under homotopy relative to the boundary [cite: 331], satisfying a non-abelian Fubini theorem covariant under the dihedral symmetries of the square [cite: 333]. For 3-lattice gauge theory, a 2-crossed module $L \xrightarrow{\delta} H \xrightarrow{\alpha} G$ corresponds to a Gray 3-groupoid [cite: 329].

### Zamolodchikov Tetrahedron Equation and 3D Lattice Formulations

The Zamolodchikov tetrahedron equation for a map $T: W^3 \to W^3$ is $T^{123} \circ T^{145} \circ T^{246} \circ T^{356} = T^{356} \circ T^{246} \circ T^{145} \circ T^{123}$ on $W^6$ [cite: 334]. For any associative ring $\mathcal{A}$, $T(X, Y, Z) = (X, Y + XZ, Z)$ and $\tilde{T}(X, Y, Z) = (X, Y + ZX, Z)$ are tetrahedron maps on $\mathcal{A}^3$ [cite: 334]; for a unital ring $A$ and invertible $K \in A$, $\mathbb{T}_K(X, Y, Z) = (X, YK + XZ, KZK^{-1})$ is an invertible tetrahedron map [cite: 324]. On any group $G$, the ternary operation $T(x, y, z) = xy^{-1}z$ forms a heap (ternary rack), and an affine ternary rack on a $\mathbb{Z}[t^{\pm 1}, s]$-module is $T(x, y, z) = tx + sy + (1 - t - s)z$ [cite: 336]. Non-commutative birational tetrahedron maps arise from Desargues lattices [cite: 337] and correspondences from the local Yang-Baxter equation [cite: 338]. Tracing out or evaluating one space reduces the tetrahedron equation to the Yang-Baxter equation [cite: 339].

---

## Open Questions and Patterns

### 1. Ten Most Broad and Relevant Open Questions (Sorted by Importance for the Goal)

1. **Prime-power bubble shares ($b = 2, m = 2^k$):** For $b = 2$ and $m = 2^k$, why do bubbles cover exactly $17/40$ of the page when $m = 8$ (where cell fates are decided by the parity of $X^2 Y^2 P$ once all other prefix sums of order at most $2$ are even), and what are the exact bubble shares for general $m = 2^k$ (such as $m = 16$, where the share is approximately $0.2138787$)?
2. **Cross-disciplinary theorem for the no-bubble regime:** Is there a known theorem that gives the main no-bubble result at once, for example about automatic sequences, linear cellular automata over finite fields, or iterated prefix sums mod $p$?
3. **Soundness and boundaries of the no-bubble theorem:** Is the theorem (that if a prime $L$ divides $m$ but not $b$, a blank page never produces a bubble, and if $L$ also does not divide $b - 1$, no starting picture with every piece of its top edge nonzero mod $L$ produces a bubble) and its proof correct, or is there an error, gap, or counterexample?
4. **Zero-configuration obstruction in linear cellular automata over $\mathbb{F}_p$:** What is a complete characterization of the pairs consisting of a linear cellular automaton over a prime finite field $\mathbb{F}_p$ and a $p$-automatic initial configuration whose space-time shift space contains the constant zero configuration (and thereby avoids finitely supported invariant measures)?
5. **Multivariate Christol theorem and quantitative automaton/algebraic complexity:** In the multivariate Christol theorem over finite fields and perfect fields of positive characteristic, what is the sharp quantitative relationship between the algebraic complexity of a power series and the minimal state complexity of the finite automaton generating its coefficients (or the smallest dimension of an invariant finite-dimensional vector space containing the series)?
6. **Prime-power congruence automata and Congruence Linear Schemes scaling:** How do the state-space size of congruence automata and the implied constant in their $O(\log n)$ evaluation time scale as the prime $p$ and exponent $\alpha$ grow for combinatorial sequences arising from algebraic generating functions or diagonals of multivariate rational functions, and can alternative representations such as Congruence Linear Schemes mitigate this growth for large prime-power moduli?
7. **Exact enumeration of the Conant gasket (OEIS A328078):** Does the number of regions at generation $n$ of the Conant gasket (OEIS A328078) provably satisfy the conjectured rational generating function and order-12 linear recurrence empirically matched to the first $40$ terms?
8. **Fractal geometry and facet taxonomy of the Conant gasket:** What is the complete taxonomy of rectangular facet shapes in the Conant gasket, and how can its conjectured fractal properties be rigorously proved?
9. **Ergodicity and measure-preservation of $p$-adic 1-Lipschitz functions in the van der Put basis:** What are the necessary and sufficient conditions and explicit coefficient formulas—extending the known $p = 2$ criteria—for a 1-Lipschitz function on the ring of $p$-adic integers $\mathbb{Z}_p$ represented by a van der Put series to be ergodic with respect to the Haar measure for a general prime $p$?
10. **Prime-power extensions of binomial partial-sum generating functions:** Can generating-function methods in prime characteristic, which yield simple proofs and closed forms for partial sums of central binomial coefficients and Catalan numbers over finite ranges modulo a prime $p$, be extended to provide simpler proofs or evaluations for the more general congruences of these partial sums modulo powers of a prime?

---

### 2. Analysis of Each Open Question

#### Question 1: Why do bubbles cover $17/40$ of the page for $(b, m) = (2, 8)$, and what are the exact shares for $(b, m) = (2, 2^k)$?

* **What is known:** For $b = 2, m = 8$, exhaustive computation gives an exact bubble coverage of $17/40$, and cell fates are determined by the parity of $X^2 Y^2 P$ once all other iterated prefix sums of order at most $2$ are even. For $b = 2, m = 16$, the bubble share is approximately $0.2138787$. In the coprime regime ($L \mid m, L \nmid b$), bubbles cannot exist because the leading coefficient $c_j = b^j$ in the $Y^j$-subdivision lemma is invertible mod $L$; when $b = 2$ and $m = 2^k$, $b^j = 2^j$ becomes nilpotent modulo $2^k$.
* **What is not known:** An analytic derivation of $17/40$ for $m = 8$, whether the bubble share for every $m = 2^k$ is rational, how the minimal finite-state transition system scales with $k$, and the asymptotic behavior of the bubble share as $k \to \infty$ (i.e., in the $2$-adic limit $\mathbb{Z}_2$).
* **Promising Research Direction 1 (Finite-state Markov / automaton transfer-matrix absorption):** Model the truncated state vector of iterated prefix sums $(X^a Y^c P, X^a Y^c R) \pmod{2^k}$ (with valuation-capped orders $a, c < k$) as a finite $2$-automaton whose four child transitions $(e, f) \in \{0, 1\}^2$ induce a rational transition matrix $M_k$, making the bubble share an exact rational absorption probability or Perron–Frobenius eigenvector component.
  * *Supporting claims:* Automatic sequences correspond to finite automata reading base-$k$ digits, and explicit transition-matrix eigenvector calculations yield exact rational densities (e.g., unique normalized eigenvectors for eigenvalue $2$ giving rational densities). Adamczewski, Drmota, and Müllner transfer density results from primitive automatic sequences to general automatic sequences, showing densities are computable rational numbers in structured regimes. Transfer operators push probability densities forward under dynamical transformations.
* **Promising Research Direction 2 (Prime-power congruence automata and $p$-adic limiting density):** Treat the $(2, 2^k)$ cell states as prime-power reductions of a $2$-adic algebraic/Mahler system or rational diagonal, and compute the bubble coverage as a $2$-adic Haar measure limit analogous to the limiting density $\mathrm{dens}(p)$ of sequences modulo $p^\lambda$.
  * *Supporting claims:* A $k$-dimensional sequence of $p$-adic integers with an algebraic multivariate generating function over $\mathbb{Z}_p(x_1, \dots, x_k)$ is $p$-automatic modulo every prime power $p^\alpha$. Rowland and Yassawi developed finite-automaton methods for prime-power congruences of diagonals of rational functions, and also used piecewise $p$-adic interpolation to $\mathbb{Z}_p$ to compute exact rational limiting densities modulo $p^\lambda$ (e.g., $\mathrm{dens}(11) = 145/264$ for Fibonacci residues).
* **Unexpected Research Direction (Prime-power Kummer carry partitions and stationary-phase localization):** Analyze the iterated prefix-sum operators $X^a Y^c$, whose kernels are binomial coefficients $\binom{y-x-1}{j-1}$, using prime-power generalizations of Fine's theorem (via Kummer's carry theorem) and the $p$-adic method of stationary phase to isolate which $2$-adic residue classes vanish modulo $2^k$.
  * *Supporting claims:* Kummer's theorem links the $p$-adic valuation of $\binom{n}{k}$ to base-$p$ addition carries, and Fine's theorem generalizes to prime powers $p^\alpha$ by expressing nonzero binomial counts as sums over integer partitions. The $p$-adic method of stationary phase restricts exponential sums modulo $p^n$ to congruence loci $f_1(x) \equiv 0 \pmod{p^{n-\kappa}}$ that are invariant under $p^\kappa$-translations.

---

#### Question 2: Is there a known theorem (automatic sequences, LCAs, or iterated prefix sums mod $p$) that gives the no-bubble result at once?

* **What is known:** The proof in `co-scientist-brief.md` works modulo a prime $L \mid m$ with $L \nmid b$, splitting into $L \mid b - 1$ (an invertible affine map on $(P, R)$) and $L \nmid b(b-1)$ (where $Y^j$ propagates vanishing upward because $B b^j$ is invertible mod $L$, contradicting the nonzero top edge). Computer checks for small coprime $(b, m)$ show no uncrossed cell survives more than $3$ levels.
* **What is not known:** Whether this no-bubble theorem is a direct corollary of an existing theorem on multidimensional automatic/regular sequences, Mahler/Cartier operators over $\mathbb{F}_L$, or linear cellular automata over finite fields.
* **Promising Research Direction 1 (Cartier/Mahler operator invariance over $\mathbb{F}_L$):** Recast the subdivision map $(p, q) \mapsto (bp+e, bq+f)$ as a bivariate Mahler functional equation over $\mathbb{F}_L[[x, y]]$ and the prefix sums $X, Y$ as multiplication by $(1-x)^{-1}, (1-y)^{-1}$, then apply Cartier decimation operators to test whether a bubble corresponds to a forbidden zero-block in an algebraic power series.
  * *Supporting claims:* Over $\mathbb{F}_p$, Mahler equations are equivalent to algebraic equations via the Frobenius endomorphism, and the Cartier operator $U_p$ (which decimates $a_n \mapsto a_{pn}$) connects Dwork theory and Christol's theorem. Applying Cartier operators $\Lambda_r$ to a Mahler annihilator yields finite-dimensional linear recurrences, and multivariate Christol's theorem equates $q$-automaticity with algebraicity over $\mathbb{F}_q(t)$.
* **Promising Research Direction 2 (Linear cellular automata and substitution subshifts over $\mathbb{F}_L$):** Realize the $(b, L)$ level-by-level evolution as a 2D/columnar linear cellular automaton (or length-$b$ substitution factor) over $\mathbb{F}_L$ and apply theorems on when the spacetime shift space can or cannot contain arbitrarily large all-zero blocks.
  * *Supporting claims:* A sequence over $\mathbb{F}_q$ (characteristic $p$) is $p$-automatic if and only if it appears as a column of the spacetime diagram of a linear cellular automaton with memory from eventually periodic initial conditions. Length-$p$ substitution subshifts are topological factors of LCAs, and existing results give explicit conditions (such as $\phi(1) = 0$) for when an LCA spacetime contains arbitrarily large zero words.
* **Unexpected Research Direction (Cobham-type base-independence mismatch):** Exploit the mismatch between the subdivision base $b$ and the prime modulus $L$ ($L \nmid b$, so $b$ and $L$ are multiplicatively independent) to investigate whether any $b$-automatic zero-bubble structure over $\mathbb{F}_L$ is obstructed by Cobham-type rigidity.
  * *Supporting claims:* Cobham's theorem states that a sequence automatic in two multiplicatively independent bases must be ultimately periodic, with a density-one strengthening showing coincidence on a density-one set forces coincidence with a periodic sequence.

---

#### Question 3: Is the no-bubble theorem and its proof correct, or is there an error, gap, or counterexample?

* **What is known:** The proof relies on (i) the recurrence $R' = T_e = R + (b-1)XP + eP$, $P' = P + (b-1)Y(T_e) + fT_e$, (ii) a binomial-expansion Lemma giving $(Y^j G)(bq+f_0) = \sum_{i=0}^j c_i (Y^i F)(q)$ with $c_j = b^j$ for $s = 0$, and (iii) an induction on $j$ over all levels $n \ge n_0$ inside a bubble cell $C$. Computer checks confirmed no bubbles for eight coprime pairs $(b, m)$ and verified the Lemma's coefficients for $b \le 12, j \le 8$.
* **What is not known:** Whether subtle boundary edge cases ($q = 0$, left-edge cells $p = 0$), the $e$-dependence in $Y(T_e)$ across children, or the global-vs-local scope of the induction across levels $n$ and $n+1$ hide a gap, or whether relaxing the boundary condition (e.g., allowing some top-edge colours to be $0 \pmod L$ when $L \mid b-1$ vs $L \nmid b-1$) produces counterexamples.
* **Promising Research Direction 1 (Discrete cochain / Forman subdivision verification of the recurrence):** Reformulate $(h, v)$ as a discrete 1-cochain on the $b^n \times b^n$ cubical mesh and the ray-crossing rule as an explicit subdivision cochain operator, checking exactness, boundary terms ($p=0, q=0$), and the order of vertical-then-horizontal subdivision algebraically.
  * *Supporting claims:* Discrete differential $p$-forms act linearly on chains with exterior derivative $D$ satisfying $D^2 = 0$; Forman subdivision $K$ of a cubical mesh $M$ gives a bijective correspondence between cochains in $K$ and discrete differential forms in $M$ preserving orientation, and cochains integrate quantities over assemblies of cells via duality pairings $\langle \phi^p, c_p \rangle$.
* **Promising Research Direction 2 (Exact $b$-regular / polynomial-operator verification of the $Y^j$-induction):** Express $X$ and $Y$ as formal power series / finite-difference operators in $\mathbb{F}_L[e, f]$ acting on the module of $b$-regular sequences, verifying whether the triangular system $\sum_{k<q} \binom{q-k-1}{j-1} P(p, k) = 0$ and the shift from level $n+1$ to $n$ require any hidden uniformity in $e$ or $p$.
  * *Supporting claims:* $k$-regular sequences over a Noetherian ring $R$ are characterized by finitely generated $k$-kernel modules and linear representations $(u, \mu, v)$; multivariate power series computations modulo successive powers align with homogeneous-degree lazy evaluation, enabling exact symbolic verification of every induction step.
* **Unexpected Research Direction (Reversible/bijective automaton characterization of the $L \mid b-1$ boundary case):** Analyze the $L \mid b-1$ case—where $R' = R + eP, P' = P + fR'$ is an invertible map—through the lens of time-reversible automata and $p$-adic isometries to classify all boundary conditions that avoid bubbles even when the top edge has zeros.
  * *Supporting claims:* A 1-Lipschitz function on $\mathbb{Z}_p^n$ is isometric if and only if it is bijective, which is equivalent to the corresponding automaton being time-reversible, and for locally 1-Lipschitz rational functions measure-preservation is equivalent to being an invertible local isometry.

---

#### Question 4: Complete characterization of LCA-over-$\mathbb{F}_p$ and $p$-automatic initial-condition pairs whose spacetime contains the constant zero configuration

* **What is known:** For any $p$-automatic initial condition $u$, there exists an LCA $\Phi$ over $\mathbb{F}_p$ such that $ST_\Phi(u)$ contains arbitrarily large all-zero words. Conversely, if an LCA $\Phi$'s generating polynomial satisfies $\phi(1) = 0$, there exists an initial condition $u$ producing arbitrarily large all-zero words. Substitutions with coincidences are not the only ones generating shift spaces containing the all-zero configuration.
* **What is not known:** A complete necessary-and-sufficient criterion on pairs $(\Phi, u)$—especially for LCAs with arbitrary left radius rather than left radius $0$—guaranteeing whether the constant zero configuration lies in the spacetime shift space (which directly parallels whether a bubble can form in the $(b, m)$ gasket).
* **Promising Research Direction 1 (Frobenius/Mahler factorization of LCA generating polynomials):** Translate the LCA evolution on a $p$-automatic initial condition into a bivariate algebraic power series over $\mathbb{F}_p[[x, t]]$ and characterize arbitrarily large zero blocks via vanishing of Cartier/Mahler projections and prime factors of $\phi(x)$.
  * *Supporting claims:* Every $p$-automatic sequence over $\mathbb{F}_p$ is an algebraic power series (Christol's theorem) and simultaneously a Mahler series via Frobenius ($g(x^p) = g(x)^p$); $p$-automatic sequences coincide with columns of spacetime diagrams of LCAs with memory from eventually periodic initial conditions.
* **Promising Research Direction 2 (Topological factor maps from $p$-substitutions and invariant-measure obstructions):** Use the realization of length-$p$ substitution subshifts as topological factors of LCAs to classify when the zero fixed point lies in the factor image, linking bubble avoidance to the presence or absence of finitely supported invariant measures.
  * *Supporting claims:* The subshift generated by a length-$p$ substitution can be realized as a topological factor of a linear cellular automaton, and automatic sequences are equivalently projections of fixed points of constant-length morphisms; subshifts generated by automatic sequences also obey orthogonality properties (Müllner–Lemańczyk / Adamczewski–Drmota–Müllner).
* **Unexpected Research Direction (Soliton cellular automata and integrable crystal obstructions):** Compare zero-block persistence in additive LCAs over $\mathbb{F}_p$ with conserved zero-background regions in soliton cellular automata (SCAs) to test whether nonlinear or non-abelian generalizations of the $(b, m)$ ray-crossing rule exhibit soliton-like persistent bubbles.
  * *Supporting claims:* Soliton cellular automata (such as the Takahashi–Satsuma automaton and its multi-value generalizations) possess stable configurations moving at constant velocity in a zero background and can be described by perfect crystals for the quantum affine algebra $U_q'(A_n^{(1)})$.

---

#### Question 5: Sharp quantitative relationship between algebraic complexity and minimal automaton state complexity in the multivariate Christol theorem

* **What is known:** A multivariate formal power series $f(t) \in \mathbb{F}_q[[t_1, \dots, t_n]]$ is algebraic over $\mathbb{F}_q(t_1, \dots, t_n)$ if and only if its multidimensional coefficient sequence is $q$-automatic (i.e., has a finite $q$-kernel / finite automaton). Over $\mathbb{F}_p$, if $f$ is algebraic of degree $d$, then $f, f^p, \dots, f^{p^d}$ are linearly dependent over $\mathbb{F}_p(t)$.
* **What is not known:** Sharp quantitative bounds relating the algebraic degree and height (polynomial degree in $t$) of a multivariate series to the minimal number of states in the generating $q$-automaton or minimal dimension of the Cartier-invariant subspace—crucial for bounding the state-space complexity of 2D $(b, m)$ gaskets.
* **Promising Research Direction 1 (Cartier-module dimension bounds via iterated $\Lambda_r$ operators):** Compute sharp upper and lower bounds on the dimension of the finite-dimensional vector space spanned by iterated Cartier operators acting on a multivariate Mahler/algebraic annihilator.
  * *Supporting claims:* Applying $m+1$ Cartier operators $\Lambda_{r_0}, \dots, \Lambda_{r_m}$ to a boosted Mahler operator $\Gamma_m f = 0$ expresses iterated Cartier images as finite linear combinations of $f(z^{k^{i-1}})$; Cartier operators on curves also satisfy explicit order-reduction inequalities ($\mathrm{ord}_{Q_1}(C(\omega)) \ge 1, \mathrm{ord}_{Q_2}(C(\omega)) = 0$).
* **Promising Research Direction 2 (Denef–Lipshitz rational-diagonal reduction):** Bound the automaton size by lifting an $n$-variable algebraic series to the diagonal of an $(n+1)$-variable rational series and bounding the number of states in the resulting diagonal-extraction automaton.
  * *Supporting claims:* Denef and Lipshitz established that any algebraic power series in $n$ variables can be written as the diagonal of a rational power series in $n+1$ variables, and this directly drives algorithmic finite-automaton construction for congruences modulo $p^\alpha$.
* **Unexpected Research Direction (Height-gap classification of Mahler-to-regular complexity):** Use the characteristic-$0$ height-gap theorem for $k$-Mahler functions as a blueprint to classify state-complexity jumps when lifting from $\mathbb{F}_p$ to $\mathbb{Z}/p^\alpha\mathbb{Z}$ and $\mathbb{Z}_p$.
  * *Supporting claims:* A height-gap theorem for $k$-Mahler functions identifies five distinct achievable growth behaviors with gaps, characterizing $k$-regular functions as precisely those with $O(\log n)$ coefficient height, within the hierarchy $k\text{-automatic} \subset k\text{-regular} \subset k\text{-Mahler}$.

---

#### Question 6: State-space scaling of prime-power congruence automata and Congruence Linear Schemes as $p$ and $\alpha$ grow

* **What is known:** For combinatorial sequences arising from algebraic generating functions or diagonals of multivariate rational functions, reductions modulo $p^\alpha$ are $p$-automatic, and Rowland–Yassawi automata and Congruence Linear Schemes (CLS) enable $O(\log n)$ evaluation once constructed.
* **What is not known:** How the automaton state-space size and evaluation constants scale as $p$ and $\alpha$ increase, and whether CLS or module-based representations avoid exponential blowup in $\alpha$ (which is directly felt in computing $(b, m) = (2, 2^k)$ bubble shares for $k = 3, 4, 5, \dots$).
* **Promising Research Direction 1 (Congruence Linear Schemes and $k$-regular matrix representations):** Replace explicit finite-state automata over $\mathbb{Z}/p^\alpha\mathbb{Z}$ with linear representations $(u, \mu, v)$ (matrix morphisms over $\mathbb{Z}/p^\alpha\mathbb{Z}$) whose matrix dimension grows polynomially in $\alpha$ rather than exponentially like the full finite-state set.
  * *Supporting claims:* $k$-regular sequences admit compact linear representations $a_n = u \mu(w) v$ over a Noetherian ring $R$, and a $k$-regular sequence is $k$-automatic iff it takes finitely many values. Congruence Linear Schemes extend automatic automaton generation for fast logarithmic-time prime-power congruence evaluation.
* **Promising Research Direction 2 ($p$-adic lifting modulo successive powers of $p$ via lazy multivariate evaluation):** Exploit the $p$-adic filtration $\mathbb{Z}/p^\alpha\mathbb{Z}$ to construct the mod-$p^\alpha$ scheme incrementally from mod-$p^{\alpha-1}$, separating the base $\mathbb{F}_p$ kernel from carry-induced $p$-adic corrections.
  * *Supporting claims:* Solving multivariate power series systems modulo successive powers of an ideal/operator corresponds directly to computing homogeneous parts of increasing degree in a lazy evaluation scheme, and $a$-adically complete rings admit systematic power-series expansions with respect to quotient representatives.
* **Unexpected Research Direction (Modular-form and Hecke-operator compression modulo prime powers):** Investigate whether certain prime-power congruence structures admit Hecke-operator annihilators modulo $p^\alpha$, drastically compressing their congruence behavior across primes.
  * *Supporting claims:* For $k$-regular partition functions modulo prime powers $m^{j+1}$, explicit cusp forms $f_{k,m,j}$ match the generating series modulo $m^{j+1}$ and are annihilated modulo $m_i^{j_i}$ by Hecke operators $T(l_i^j)$ for positive-density sets of primes.

---

#### Question 7: Does the Conant gasket region-count sequence (OEIS A328078) provably satisfy its conjectured rational generating function and order-12 linear recurrence?

* **What is known:** The Conant gasket ($b = 2, m = 2$) is a non-periodic tiling of the first quadrant by rectangles that is the fixed point of a construction operator $C$, with Boolean XOR rules for $v, h$, and proved slabwise periodicity. OEIS A328078 lists a conjectured rational generating function and an order-12 linear recurrence matched to the first $40$ terms, alongside related sequences (A328080 facets, A328081 region sizes, A337642 coordination, A337780 line length).
* **What is not known:** A rigorous proof that the order-12 linear recurrence and rational generating function hold for all $n$, and whether analogous rational generating functions exist for general $(b, m)$ gaskets.
* **Promising Research Direction 1 (Transfer-matrix / slabwise-periodicity proof of rationality):** Convert the proved slabwise periodicity of the Conant gasket into a finite-state transfer matrix across dyadic slabs, whose resolvent $(I - x M)^{-1}$ directly yields a rational generating function and bounded-order linear recurrence.
  * *Supporting claims:* Slabwise periodicity of the Conant gasket has already been identified and proved, and prior conjectures on transposition and ruler ticks were proved using recurrences. Mapping discrete lattice/ladder recursions to finite-dimensional transfer/Jacobi operators reduces growth and counting to exact rational/spectral operator identities.
* **Promising Research Direction 2 (Boolean XOR cochain / fixed-point operator decomposition):** Use the fact that $G$ is the fixed point of the construction operator $C$ (with $G_n \supset G_k$ for $k \le n$ and Boolean XOR segment functions) to derive a finite system of linear functional equations for the generation-$n$ facet and region counts.
  * *Supporting claims:* In the algebraic formulation of the Conant gasket, $v$ and $h$ are Boolean-valued functions under XOR, each generated unit square is treated identically to $G_0$, and $G_n$ contains all earlier generations $G_k$.
* **Unexpected Research Direction (Rationality via simultaneous algebraicity and Mahler-equation satisfaction):** Prove that the generating function of A328078 satisfies both a $2$-Mahler functional equation (from the dyadic subdivision of $G_n$) and an algebraic equation in characteristic $0$, which forces it to be rational.
  * *Supporting claims:* In characteristic $0$, a formal power series that is simultaneously algebraic and a Mahler series must be a rational function.

---

#### Question 8: Complete taxonomy of rectangular facet shapes and rigorous proof of the Conant gasket's fractal properties

* **What is known:** The limit of generations $G_n$ tiles the first quadrant by rectangles; Robert Fathauer and N. J. A. Sloane highlighted it as a generalization of the Sierpinski gasket; slabwise periodicity is proved, and empirical sequences track facet counts (A328080) and region sizes (A328081).
* **What is not known:** A complete classification of all possible rectangular facet aspect ratios/sizes, rigorous proofs of the fractal dimension and self-similarity/symmetry-patch laws, and how facet geometry changes for general $(b, m)$.
* **Promising Research Direction 1 (Generalized Sierpinski carpet / fractal dimension framework):** Analyze the surviving (uncrossed) rectangular cells and their dyadic/base-$b$ subdivision rules as a generalized Sierpinski carpet (GSC) or self-similar fractal tiling, computing its exact Hausdorff/box dimension as a function of $(b, m)$ (analogous to Pascal's triangle mod $p$).
  * *Supporting claims:* Pascal's triangle modulo $p$ has exact fractal dimension $\log(p(p+1)/2)/\log p$ via Lucas's theorem and Kummer carries; Sierpinski gaskets and carpets generalize by deleting multiple generator elements (defining generalized Sierpinski carpets in $d$ dimensions).
* **Promising Research Direction 2 (Multidimensional $2$-automatic language characterization of facet boundaries):** Encode the corner coordinates and dimensions of every rectangular facet in base $2$ and show that the set of facet shapes is recognized by a finite multidimensional $2$-automaton, making facet taxonomy decidable.
  * *Supporting claims:* A subset $S \subset \mathbb{Z}^d$ is $p$-automatic if accepted by a finite automaton over $\Sigma_p^d$; multidimensional $q$-automatic sequences are equivalent to images of fixed points of $q$-substitutions and to algebraic multivariate power series over $\mathbb{F}_q$.
* **Unexpected Research Direction (Harmonic metric / discrete Laplacian analysis on the Conant gasket):** Equip the Conant gasket cubical mesh and its Forman subdivision with a discrete Laplacian and Hodge star to construct an intrinsic harmonic metric (analogous to Kigami's harmonic gasket) that distinguishes geometric symmetry patches and facet strata.
  * *Supporting claims:* Kigami generalized the Sierpinski gasket via harmonic functions to produce the harmonic gasket; on a mesh of convex cells with cubical corners and its Forman subdivision, a fixed inner product on cochains yields an adjoint coboundary, discrete Laplacian, and Hodge star.

---

#### Question 9: Necessary and sufficient van der Put coefficient criteria for ergodicity (and measure-preservation) of 1-Lipschitz functions on $\mathbb{Z}_p$ for general primes $p$

* **What is known:** Automata functions on $\mathbb{Z}_p$ are precisely 1-Lipschitz functions. A 1-Lipschitz map $F : \mathbb{Z}_p^n \to \mathbb{Z}_p^n$ is measure-preserving iff bijective mod $p^k$ for all $k$, and ergodic iff transitive mod $p^k$ for all $k$ (which is equivalent to minimality and unique ergodicity on $\mathbb{Z}_p$). For $p = 2$, Yurova and Anashin et al. gave an ergodicity criterion in the van der Put basis (using characteristic functions $\chi_n(x)$ of $p$-adic cylinders), which is better suited to T-functions and 1-Lipschitz maps than the Mahler basis.
* **What is not known:** Necessary and sufficient van der Put (and Mahler) coefficient formulas for measure-preservation and ergodicity for arbitrary primes $p > 2$—which directly governs the $p$-adic dynamical behavior of $(b, m) = (p, p^k)$ subdivision operators on $\mathbb{Z}_p^2$.
* **Promising Research Direction 1 (Cylindrical van der Put transition graphs mod $p^k$):** Because van der Put basis functions $\chi_n(x)$ are characteristic functions of $p$-adic balls/cylinders—which correspond directly to level-$k$ grid cells $(bp+e, bq+f)$—formulate the bijectivity/transitivity conditions mod $p^k$ as inductive local permutation/single-cycle constraints on the van der Put coefficients $B_n^f$.
  * *Supporting claims:* Every continuous function $f \in C(\mathbb{Z}_p)$ expands uniquely as $f(x) = \sum_{n \ge 0} B_n^f \chi_n(x)$, where $\chi_n(x)$ are characteristic functions of $p$-adic cylindrical subsets; Anashin, Khrennikov, and Yurova use van der Put series to study measure-preservation, ergodicity, and fast evaluation of T-functions and 1-Lipschitz maps.
* **Promising Research Direction 2 (Uniform differentiability mod $p$ and minimal-level reduction):** Extend the Mahler-coefficient ergodicity criterion for uniformly differentiable mod $p$ functions to general 1-Lipschitz functions by translating minimal-level reduced-function conditions into the van der Put basis.
  * *Supporting claims:* Calculations on Mahler's coefficients characterize uniformly differentiable mod $p$ functions on $\mathbb{Z}_p$, and an ergodicity criterion exists in terms of the minimal level of the reduced functions with explicit conditions for each prime $p$.
* **Unexpected Research Direction (Transfer operators on $p$-adic Lipschitz spaces and Bruhat–Tits buildings):** Lift the 1-Lipschitz automaton dynamics on $\mathbb{Z}_p^2$ to multiparameter transfer operators on Lipschitz spaces over compact quotients of Bruhat–Tits / Euclidean buildings to detect measure-preservation and ergodicity via joint point spectra.
  * *Supporting claims:* Geodesic flows generalize to multiparameter flows on compact quotients of Euclidean/Bruhat–Tits buildings (constructed from $p$-adic groups), where commuting transfer operators act on Lipschitz spaces and their Taylor spectrum lies in the joint point spectrum outside an arbitrarily small neighborhood of zero.

---

#### Question 10: Extending prime-characteristic generating-function methods for partial sums of binomial coefficients to prime-power moduli

* **What is known:** Over $\mathbb{F}_p$, Sandro Mattarei obtained closed forms for truncated generating-function polynomials of central binomial coefficients and Catalan numbers over finite ranges ($k < q = p^r$). Kummer's theorem characterizes the $p$-adic valuation of $\binom{n}{k}$ via base-$p$ carries, and Fine's theorem generalizes to prime powers $p^\alpha$ via integer partitions.
* **What is not known:** How to systematically lift prime-characteristic closed-form generating functions for truncated binomial partial sums to prime-power moduli $p^\alpha$—a key tool for evaluating the iterated prefix-sum kernels $Y^j$ (weighted by $\binom{y-x-1}{j-1}$) modulo $p^k$ in the $(b, m) = (p, p^k)$ gasket.
* **Promising Research Direction 1 (Lifting truncated generating functions via $p$-adic Cartier/Mahler operators):** Replace the Frobenius endomorphism over $\mathbb{F}_p$ with the Cartier operator $U_p$ on $\mathbb{Z}_p[[x]]$ and Denef–Lipshitz rational-diagonal representations to compute truncated partial-sum polynomials modulo $p^\alpha$.
  * *Supporting claims:* The Cartier operator $U_p$ on $\mathbb{Z}_p[[x]]$ underpins both Dwork theory and Christol's theory; reductions modulo $p^\alpha$ of algebraic generating functions over $\mathbb{Z}_p$ are $p$-automatic and computable via Denef–Lipshitz rational diagonals and Rowland–Yassawi automata.
* **Promising Research Direction 2 (Carry-partition decomposition of binomial kernels modulo $p^\alpha$):** Decompose truncated binomial sums modulo $p^\alpha$ by base-$p$ carry strata using Kummer's theorem and the prime-power generalization of Fine's theorem.
  * *Supporting claims:* Kummer's theorem equates $v_p(\binom{n}{k})$ to base-$p$ addition carries, and Fine's theorem generalizes to prime powers $p^\alpha$ by expressing nonzero binomial counts as sums over integer partitions.
* **Unexpected Research Direction (Prime-power stationary-phase reduction of exponential sums over binomial partial sums):** Represent truncated partial sums modulo $p^\alpha$ as complete exponential sums and apply the $p$-adic method of stationary phase to collapse the sum to a small $p^\kappa$-invariant congruence locus.
  * *Supporting claims:* Under the prime-power method of stationary phase for functions $f, f_1$ modulo $p^n$, the exponential sum restricts to $f_1(x) \equiv 0 \pmod{p^{n-\kappa}}$, which is invariant under $p^\kappa$-translations, reducing the sum by a factor of $p^{n-\kappa}$.

---

### 3. Patterns in the Research Directions

#### Clear Patterns
1. **Unifying role of base-$b$ / $p$-adic finite-state operators (Automata, Cartier, Mahler, van der Put):** Across almost every question (Q1, Q2, Q4, Q5, Q6, Q8, Q9, Q10), the subdivision rule $(p, q) \mapsto (bp+e, bq+f)$ maps cleanly onto a single family of formalisms: multidimensional $b$-automatic/$b$-regular sequences, Cartier decimation operators $U_b$ / Mahler operators $M_b$ on multivariate power series, and cylindrical van der Put expansions $\chi_n(x)$ on $\mathbb{Z}_p$.
2. **Sharp algebraic dichotomy between coprime ($L \nmid b$) and non-coprime prime-power ($b = p, m = p^k$) regimes:** In the coprime regime, $b^j$ is invertible mod $L$ (driving the no-bubble theorem and Cobham-type base mismatch), whereas in the non-coprime prime-power regime, $p^j$ is nilpotent modulo $p^k$, causing the infinite hierarchy of iterated prefix sums $X^a Y^c$ to **truncate at finite order** and collapse into a finite-state Markov chain / congruence automaton whose absorption probabilities are rational (explaining $17/40$ for $(2, 8)$).
3. **Transfer matrices and linear representations as the computational engine for exact rational invariants:** Whether proving the rational generating function of OEIS A328078 (Q7), deriving $17/40$ and higher $m = 2^k$ bubble shares (Q1), or mitigating exponential state blowup in prime-power automata via Congruence Linear Schemes and $k$-regular matrix morphisms $(u, \mu, v)$ (Q6), finite-dimensional linear operators / transfer matrices repeatedly convert geometric subdivision into computable rational spectra and densities.
4. **Spacetime zero-configurations as a bridge between cellular automata and bubbles:** A "bubble" (a cell whose descendants remain identically $0$ at all subsequent levels) is structurally identical to a persistent all-zero block / constant zero configuration in the spacetime shift space of a linear cellular automaton over $\mathbb{F}_p$ (Q2, Q4).

#### Unexpected Patterns
1. **Discrete cochain / Forman subdivision geometry underlying a purely arithmetic recurrence:** Viewing $(h, v)$ as a discrete 1-cochain on the $b^n \times b^n$ cubical mesh and the $(b, m)$ ray-crossing rule as a cochain subdivision operator (Q3, Q8) unexpectedly unifies verifying the boundary/order-of-operations recurrence, generalizing the gasket to $d \ge 3$ cubical complexes, and equipping the gasket with a discrete Laplacian / harmonic metric (Kigami's harmonic gasket).
2. **Binomial carry geometry (Kummer/Fine) and $p$-adic stationary phase governing nonlocal prefix sums:** Because iterated prefix sums $X^a Y^c$ have binomial kernels $\binom{y-x-1}{j-1}$, the prime-power vanishing structure of $(P, R)$ unexpectedly connects to Kummer carry partitions, prime-power generalizations of Fine's theorem, and $p$-adic stationary-phase localization (Q1, Q10).
3. **Time-reversible $p$-adic isometries in the $L \mid b-1$ boundary regime:** The special case $L \mid b - 1$ in `co-scientist-brief.md` collapses the nonlocal prefix sums $XP, Y(T_e)$ entirely, leaving an invertible local affine map $R' = R + eP, P' = P + fR'$—which unexpectedly aligns with bijective/measure-preserving 1-Lipschitz maps and time-reversible automata on $\mathbb{Z}_p^2$ (Q3, Q9).

---

### 4. Reasoning About the Most Promising Directions

The strongest direct evidence in `co-scientist-brief.md` and the provided claims converges on a single structural breakthrough: **why the $(b, m)$ operator splits into two fundamentally different mathematical worlds depending on $\gcd(b, m)$, and how the finite-order truncation of iterated prefix sums in the prime-power case $(p, p^k)$ makes the system completely analyzable via finite-state transfer matrices and $p$-adic / automatic-sequence theory.**

Look closely at the two concrete anomalies in `co-scientist-brief.md`:
1. For $(b, m) = (2, 8)$, bubbles cover **exactly $17/40$** of the page, and "cell fates are decided by the parity of $X^2 Y^2 P$ once all other prefix sums of order at most $2$ are even."
2. For $(b, m) = (2, 16)$, the share is $\approx 0.2138787$.

Why does the state space close at prefix-sum order $\le 2$ for $m = 8 = 2^3$? The Lemma in `co-scientist-brief.md` already gives the algebraic mechanism: applying $Y^j$ to a level-$(n+1)$ child function produces $\sum_{i=0}^j c_i (Y^i F)(q)$ with leading coefficient $c_j = b^j$. When $b = p$ and $m = p^k$, we have $c_j = p^j \equiv 0 \pmod{p^k}$ for all $j \ge k$. Consequently, when tracking $(X^a Y^c P, X^a Y^c R)$ scaled by appropriate $p$-adic valuations (or reduced modulo $p^{k - \max(a,c)}$), the operators $X^a Y^c$ **decouple from all higher orders** once $a$ or $c$ reaches $k$. Thus, the entire $(p, p^k)$ subdivision operator factors through a **finite-state $p$-automaton** (and a compact **Congruence Linear Scheme** / $p$-regular matrix representation $(u, \mu, v)$ over $\mathbb{Z}/p^k\mathbb{Z}$) acting on the finite tuple of truncated iterated prefix sums!

Once this finite-state automaton is written explicitly:
* Every cell at level $n$ has a state $s$ in a finite set $S_k$, and subdividing $(p, q) \mapsto (bp+e, bq+f)$ sends $s$ to four child states $T_{e,f}(s)$ ($0 \le e, f < b$).
* The bubble coverage share is literally the **absorption probability** into the all-zero absorbing state (where $P \equiv 0$ and $T_e \equiv 0$ for all descendants) of the finite Markov chain with transition matrix $M_k = \frac{1}{b^2}\sum_{e,f} A_{e,f}$!
* Solving the linear system $(I - Q_k) x = r_k$ over $\mathbb{Q}$ immediately proves that the bubble share is an **exact rational number** for every $(p, p^k)$—directly explaining $17/40$ for $(2, 8)$ and providing an exact algorithmic path to compute the exact rational fraction behind $0.2138787$ for $(2, 16)$ and beyond!

Complementing this prime-power breakthrough are four other high-evidence structural pillars:
* **Multivariate Cartier/Mahler & Christol theory** for the bivariate generating series $\sum P(p,q) x^p y^q$, which directly explains the coprime ($L \nmid b$) vs. non-coprime dichotomy and links to LCA zero-configuration theorems.
* **Discrete cubical 1-cochain / Forman subdivision formalism**, which rigorously audits the recurrence, boundary conditions ($p=0, q=0$), and immediately generalizes the $(b, m)$ operator to $d \ge 3$ dimensions and arbitrary rings $R$.
* **$p$-adic 1-Lipschitz / van der Put cylinder dynamics** on $\mathbb{Z}_p^2$, which interprets the infinite-level limit of $(p, p^k)$ as a $p$-adic dynamical system whose Haar measure of the zero locus equals $\lim_{k\to\infty} \text{bubble\_share}(p, p^k)$, directly paralleling Rowland–Yassawi's $p$-adic limiting density framework.
* **Slabwise-periodicity transfer matrices for OEIS A328078**, which offer the most direct path to proving the conjectured order-12 linear recurrence and rational generating function of the baseline Conant gasket.

---

### 5. Summary of promising directions:

1. **Finite-Order Truncation of Iterated Prefix Sums and Markov Transfer Matrices for $(b, m) = (p, p^k)$ Bubble Shares:**
   The most immediately productive and directly evidenced direction is to formalize the finite-order closure of the iterated prefix-sum hierarchy $\{X^a Y^c P, X^a Y^c R\}$ modulo $p^k$ when $b = p$ (or more generally when every prime dividing $m$ divides $b$). Because the subdivision Lemma in `co-scientist-brief.md` multiplies $Y^j$ by $c_j = b^j$, setting $b = p$ makes $b^j = p^j$ nilpotent modulo $p^k$, truncating the state dependence at order $< k$—which directly explains the empirical observation that for $(2, 8)$ cell fates are decided by the parity of $X^2 Y^2 P$ once lower-order sums are even. Encoding the child transitions $(e, f) \in \{0, \dots, p-1\}^2$ on this finite truncated state space yields a finite $p$-automaton and a Markov transition matrix $M_k$ whose absorbing-state probability gives the exact bubble share as a rational number (explaining $17/40$ for $m = 8$ and yielding an exact rational candidate for $m = 16$, where the numerical share is $\approx 0.2138787$). This aligns directly with the provided claims on finite-automaton transition-matrix eigenvectors yielding rational densities (Adamczewski–Drmota–Müllner) and transfer operators acting on probability distributions.

2. **Congruence Linear Schemes and $b$-Regular Matrix Representations to Scale Beyond $m = 8, 16$:**
   While an explicit finite-state Markov chain explains $m = 8$, the number of states modulo $p^k$ grows rapidly with $k$ (already challenging for $m = 16$ and $m = 32$). Replacing explicit state enumeration with $b$-regular linear representations $(u, \mu, v)$ over the Noetherian ring $\mathbb{Z}/p^k\mathbb{Z}$ and Rowland–Yassawi Congruence Linear Schemes (CLS) allows the nonlocal prefix-sum updates to be represented by compact matrix morphisms whose dimension scales polynomially in $k$ rather than exponentially. Combined with lazy $p$-adic lifting modulo successive powers of $p$ (solving homogeneous parts incrementally), this framework can determine both the exact rational bubble shares for $(2, 16), (2, 32)$ and the prime-power scaling law of the minimal state complexity as $k \to \infty$.

3. **Bivariate Mahler/Cartier Operator Formulation and Multivariate Christol Theory over $\mathbb{F}_L$ and $\mathbb{Z}_p$:**
   Translating the $(b, m)$ recurrence into a bivariate formal power series $F(x, y) = \sum_{p,q} (P(p,q), R(p,q)) x^p y^q$ turns the strict prefix sums $X$ and $Y$ into rational multipliers $x(1-x)^{-1}$ and $y(1-y)^{-1}$, and turns the subdivision $(p, q) \mapsto (bp+e, bq+f)$ into the inverse of bivariate Cartier decimation operators $U_b$ (i.e., a bivariate Mahler functional equation). Over $\mathbb{F}_L$ when $L \mid b$, the Frobenius endomorphism makes Mahler equations equivalent to algebraic equations, so multivariate Christol's theorem guarantees $b$-automaticity of the cell states; conversely, when $L \nmid b$, the mismatch between the Mahler base $b$ and the Frobenius characteristic $L$ structurally explains why non-trivial bubbles are obstructed. This directly bridges the $(b, m)$ gasket to Christol's theorem, Denef–Lipshitz rational diagonals, and Cartier-module dimension bounds.

4. **Linear Cellular Automata (LCA) Spacetime Zero-Configurations as a Rigorous Counterpart to Bubbles:**
   A bubble in the $(b, m)$ gasket is a cell whose entire subtree of descendants has vanishing edge colours—an exact geometric analogue of arbitrarily large all-zero blocks (or the constant zero configuration) in the spacetime shift space of a linear cellular automaton over $\mathbb{F}_L$. Provided claims establish that $p$-automatic sequences over $\mathbb{F}_q$ coincide with columns of spacetime diagrams of LCAs with memory, that length-$p$ substitution subshifts are topological factors of LCAs, and that specific polynomial conditions (such as $\phi(1) = 0$) govern whether arbitrarily large zero words appear. Reformulating the $(b, L)$ level evolution as an LCA / substitution factor directly addresses whether a known LCA theorem implies the no-bubble result and clarifies which boundary relaxations or non-coprime parameters admit persistent zero configurations.

5. **Discrete Cubical Cochain Complexes and Forman Subdivision for Auditing the Recurrence and Generalizing to $d \ge 3$:**
   Interpreting the edge colourings $(h, v)$ as a discrete 1-cochain on the $b^n \times b^n$ cubical mesh—where prefix sums $P, R$ are discrete line integrals (duality pairings $\langle \phi^1, c_1 \rangle$ over chains of edges) and ray-crossing is a non-local subdivision cochain operator—provides a rigorous, coordinate-free audit of the recurrence $P' = P + (b-1)Y(T_e) + f T_e$, the order of vertical-then-horizontal insertion, and boundary edge cases ($p = 0, q = 0$). Furthermore, because Forman subdivision, discrete exterior derivatives ($D^2 = 0$), and quasi-cubical cup products are defined in arbitrary dimension $d$ and on cubical complexes (as in FIT/FDTD staggered lattices), this framework yields a canonical $d$-dimensional generalization of the Conant gasket where $(d-1)$-dimensional hyperplanes cross lower-dimensional cochains.

6. **$p$-Adic 1-Lipschitz Dynamics, van der Put Expansions, and Limiting Haar Measure in $\mathbb{Z}_p^2$:**
   Because the van der Put basis functions $\chi_n(x)$ are characteristic functions of $p$-adic balls (cylinders), the $b^n \times b^n$ grid cells at level $n$ for $b = p$ are literally the $p$-adic cylinders of $\mathbb{Z}_p^2$, and the subdivision operator lifts to a 1-Lipschitz / automaton map on $\mathbb{Z}_p^2$. This enables applying Anashin–Khrennikov–Yurova van der Put criteria for measure-preservation and ergodicity (bijectivity and transitivity mod $p^k$ for all $k$) to the $(p, p^k)$ evolution, particularly in the local reversible regime $L \mid b - 1$ where the map is an invertible isometry. Moreover, the limit of the bubble share as $k \to \infty$ (from $17/40 = 0.425$ at $m=8$ to $\approx 0.2138787$ at $m=16$) can be studied as a $p$-adic limiting density on $\mathbb{Z}_p^2$, directly analogous to Rowland and Yassawi's piecewise $p$-adic interpolation of Fibonacci residues modulo $p^\lambda$.

7. **Transfer-Matrix Proof of the Conjectured Rational Generating Function and Order-12 Recurrence for OEIS A328078:**
   For the baseline Conant gasket ($b = 2, m = 2$), slabwise periodicity and the Boolean XOR fixed-point structure of the construction operator $C$ are already proved, while the region-count sequence OEIS A328078 empirically matches an explicit rational generating function and order-12 linear recurrence through $40$ terms. Converting the proved slabwise periodicity into a finite-dimensional transfer operator (or tridiagonal/block-Jacobi operator across dyadic slabs) is a high-evidence, concrete path to rigorously proving the rational generating function and extending exact facet/region enumeration (A328080, A328081) to general $(b, m)$.

8. **Kummer Carry Partitions, Prime-Power Fine's Theorem, and $p$-Adic Stationary Phase for Iterated Prefix-Sum Kernels:**
   The iterated prefix-sum operator $Y^j$ acts via convolution with the binomial kernel $\binom{y-x-1}{j-1}$, and the subdivision Lemma relies entirely on expanding shifted binomial sums $\sum_{f<b} \binom{f}{s}\binom{bd+f_0-f-1}{j-1}$. Applying Kummer's carry theorem and the prime-power generalization of Fine's theorem (which expresses nonzero binomial counts modulo $p^\alpha$ as sums over integer partitions) directly characterizes the $p$-adic valuation strata of $X^a Y^c P$ and $X^a Y^c R$. Pairing this with prime-power extensions of Mattarei's truncated generating-function identities and the $p$-adic method of stationary phase offers an analytic, closed-form alternative to pure automaton enumeration for bounding and evaluating prime-power bubble densities.

9. **Generalized Sierpinski Carpet (GSC) Geometry, Multidimensional Automaticity of Facets, and Discrete Harmonic Metrics:**
   Describing the surviving (non-bubble) cells and rectangular facets of the Conant gasket and its $(b, m)$ generalizations through the lens of generalized Sierpinski carpets and multidimensional $b$-automatic subsets of $\mathbb{Z}^2$ provides a rigorous framework for proving the conjectured facet taxonomy, symmetry-patch laws, and exact fractal dimensions (analogous to the $\log(p(p+1)/2)/\log p$ dimension of Pascal's triangle mod $p$). Equipping the resulting cubical mesh and its Forman subdivision with a discrete Laplacian and Hodge star (inspired by Kigami's harmonic gasket) further creates computable spectral invariants that distinguish geometric phases across $(b, m)$ regimes.

10. **Non-Abelian and Nonlinear Generalizations via Soliton Cellular Automata and Crystal Operators:**
    In the baseline $(b, m)$ construction, rays accumulate edge colours additively in the abelian ring $\mathbb{Z}/m\mathbb{Z}$, making the evolution linear and amenable to prefix-sum operators $X, Y$. Replacing $\mathbb{Z}/m\mathbb{Z}$ with a non-abelian finite group or an integrable box-ball / soliton cellular automaton (SCA) rule—which the provided claims link to perfect crystals for quantum affine algebras $U_q'(A_n^{(1)})$—preserves the ray-crossing geometry while breaking prefix-sum commutativity, creating a natural testbed for whether no-bubble theorems survive non-abelianity or whether persistent soliton-like bubbles emerge even in coprime parameter regimes.

---

## Unexpected Connections

Unexpected connection 1:
* Claims:
  - The Cartier operator on the formal power series ring $\mathbb{Z}_p[[x]]$ is defined as the map $U_p$ that sends $\sum_{n=0}^\infty a_n x^n$ to $\sum_{n=0}^\infty a_{pn} x^n$.
  - Applying $m+1$ arbitrary Cartier operators $\Lambda_{r_0}, \dots, \Lambda_{r_m}$ to a Mahler operator equation $\Gamma_m f = 0$ yields $\Lambda_{r_m}(\dots(\Lambda_{r_0}(f(z)))) = \sum_{i=1}^n \Lambda_{r_m}(\dots(\Lambda_{r_0}(d_{m+i,m}(z)))) f(z^{k^{i-1}})$.
  - The Cartier operator $C$ on rational differential forms satisfies additivity, $p$-th power contraction $C(f^p \omega) = f C(\omega)$, and annihilation of exact differentials $C(df) = 0$.
  - Over $\mathbb{F}_p$, a Mahler equation is equivalent to an algebraic equation via Frobenius ($g(x^p) = g(x)^p$); and if a $k$-dimensional sequence of $p$-adic integers has a generating function algebraic over $\mathbb{Z}_p(x_1, \dots, x_k)$, its reduction modulo $p^\alpha$ is $p$-automatic.
* Reasoning: In `co-scientist-brief.md`, the combinatorial Lemma expanding $(Y^j G)(bq+f_0)$ for $G(bk+f) = \binom{f}{s}F(k)$ is an instance of a Mahler–Cartier contraction identity. In formal power series $F(y) = \sum_{k \ge 0} F(k) y^k$, the subdivision step is the Mahler substitution $G(y) = P_s(y) F(y^b)$ with $P_s(y) = \sum_{f=0}^{b-1} \binom{f}{s} y^f$, the iterated strict prefix sum $Y^j$ is multiplication by $\left(\frac{y}{1-y}\right)^j$, and sampling at $bq+f_0$ is the Cartier section operator $\Lambda_{f_0}\!\left(\sum a_n y^n\right) = \sum a_{bn+f_0} y^n$. By Cartier contraction,
  $$\Lambda_{f_0}\!\left(\frac{y^j P_s(y)}{(1-y)^j} F(y^b)\right) = \Lambda_{f_0}\!\left(\frac{y^j P_s(y)}{(1-y)^j}\right) F(y).$$
  For $s = 0$, writing $\frac{P_0(y)}{(1-y)^j} = \frac{(1+y+\dots+y^{b-1})^{j+1}}{(1-y^b)^j}$ pulls $(1-y)^{-j}$ out of $\Lambda_{f_0}$, leaving a numerator $Q(y) = y^j(1+\dots+y^{b-1})^{j+1}$ that vanishes at all nontrivial $b$-th roots of unity. Discrete Fourier inversion gives $(\Lambda_{f_0} Q)(1) = \frac{1}{b} Q(1) = b^j$, recovering the Lemma's leading coefficient $c_j = b^j$ directly from the pole at $y=1$. This algebraically explains the $(b, m)$ regime split:
  - When $L \nmid b$, $b^j$ is a unit mod $L$, so $\Lambda_{f_0}$ preserves the leading pole order at $y=1$ (driving the no-bubble induction), while $F(y^b) \neq F(y)^L$ over $\mathbb{F}_L$ prevents Frobenius collapse into an algebraic equation.
  - When $L \mid b$ (in particular $b = p$, $m = p^\alpha$), $b^j = p^j$ vanishes mod $p^\alpha$ for $j \ge \alpha$, killing high-order poles at $y=1$ in a manner analogous to the nontrivial characteristic-$p$ Cartier kernel and enabling finite-state $p$-automaticity modulo $p^\alpha$. (Note that the Conant gasket recurrence is a level-to-level evolution operator mapping $(P_n, R_n) \mapsto (P_{n+1}, R_{n+1})$ rather than a single-level fixed-point Mahler equation, so a full generating-function formulation either tracks the level-to-level Cartier action or adjoins a level variable $t^n$.)
* Novelty:
  - *Known:* The action of Cartier section operators $\Lambda_r$ on 1D Mahler equations, the equivalence of Mahler and algebraic series over $\mathbb{F}_p$, and the $p$-automaticity of algebraic $\mathbb{Z}_p$-series modulo $p^\alpha$ (Christol, Dumas, Denef–Lipshitz, Adamczewski–Bell, Rowland–Yassawi) are established.
  - *Not known:* Recasting the Conant gasket's prefix-sum Lemma as a Mahler–Cartier contraction identity on rational kernels with poles at $y = 1$, and tying the $L \nmid b$ no-bubble obstruction versus $L \mid b$ bubble formation to the invertibility versus nilpotence of the Cartier leading pole factor $b^j$. Strictly judged, this is a genuinely novel and exact algebraic bridge for the Conant gasket.
* Relevance: Reformulating the 2D recurrence $(R', P')$ via joint bivariate Cartier operators $\Lambda_{e,f}$ on $(\mathbb{Z}/m\mathbb{Z})[[x,y]]$ provides a unified algebraic framework for both regimes. In the prime-power case $b = p, m = p^\alpha$, computing the finite Cartier-closed orbit (following Rowland–Yassawi) of the pole parts at $(x,y)=(1,1)$ directly yields the finite automaton governing bubble states for $m = 8, 16, 2^k$. In the coprime case $L \nmid b$, analyzing the joint Cartier action on rational kernels with poles at $x_i = 1$ tests whether higher-dimensional ($d \ge 3$) or finite-ring generalizations obey the same $b^j$-invertibility obstruction and identifies boundary or ring-theoretic regimes where the leading pole factor degenerates.

Unexpected connection 2:
* Claims:
  - Given a linear cellular automaton $\Phi$ with $\phi(1) = 0$ (or any $p$-automatic initial condition $u$ with a suitable LCA), $ST_\Phi(u)$ contains arbitrarily large identically-zero words; and substitutions without coincidences can still generate shift spaces containing the constant-zero configuration.
  - The limiting density of residues attained modulo $p^\lambda$ exists because the density modulo $p^\lambda$ is bounded above by the density modulo $p^{\lambda-1}$; Rowland and Yassawi compute such limiting densities (e.g., $\operatorname{dens}(11) = 145/264$) via piecewise interpolation to $\mathbb{Z}_p$ and finite automata mod $p^\alpha$.
  - For an automatic sequence, the normalized eigenvector of its finite transition matrix yields exact rational symbol densities.
* Reasoning: In symbolic-dynamical terms, a bubble is an arbitrarily large identically-zero patch under subdivision, meaning the constant-zero configuration $0^{\mathbb{Z}^2}$ lies in the 2D refinement subshift; the No-Bubble Theorem ($L \nmid b$) excludes $0^{\mathbb{Z}^2}$, whereas the $b = p, m = p^\lambda$ regime admits it with positive measure. Combining this with the second and third claims yields two rigorous structural consequences for the prime-power bubble shares $\mu(p, p^\lambda)$:
  1. *Projective-limit monotonicity:* Because the $(R', P')$ recurrence is $\mathbb{Z}$-linear, reduction $\mathbb{Z}/p^\lambda\mathbb{Z} \to \mathbb{Z}/p^{\lambda-1}\mathbb{Z}$ commutes with the subdivision operator. Hence every mod-$p^\lambda$ bubble is a mod-$p^{\lambda-1}$ bubble, giving $\operatorname{Bubble}(b, p^\lambda) \subseteq \operatorname{Bubble}(b, p^{\lambda-1})$ and $\mu(b, p^\lambda) \le \mu(b, p^{\lambda-1})$ (consistent with $\mu(2, 8) = 17/40 = 0.425 > \mu(2, 16) \approx 0.2138787$). Therefore the $\mathbb{Z}_p$-limiting bubble measure $\mu_\infty(b, p) := \lim_{\lambda \to \infty} \mu(b, p^\lambda)$ is guaranteed to exist.
  2. *Rationality via finite absorbing transition matrices:* For $b = p, m = p^\lambda$, the Lemma's leading factor $p^j \equiv 0 \pmod{p^\lambda}$ for $j \ge \lambda$ truncates the dependence on higher-order iterated prefix sums in each coordinate separately (for instance, at $b = 2, m = 8$, cell fates are decided by prefix sums of order at most $2$ in each coordinate, culminating in the parity of $X^2 Y^2 P$). Consequently, the relevant finite-order prefix sums modulo $p^\lambda$ form a finite state space closed under the $p^2$ child maps $(e, f) \in \{0,\dots,p-1\}^2$. Weighting each child equally by $1/p^2$ produces a finite-state Markov chain whose absorbing set is the bubble locus. Just as transition-matrix eigenvectors yield rational densities for automatic sequences, the bubble share $\mu(p, p^\lambda)$ is an absorption probability of a finite rational transition matrix—hence necessarily rational for every $\lambda$.
* Novelty:
  - *Known:* Zero-word criteria for LCAs and constant-zero configurations in substitution subshifts, rational symbol densities from transition matrices of automatic sequences, and projective-limit monotonicity / $\mathbb{Z}_p$-interpolation for residue densities mod $p^\lambda$ (Rowland–Yassawi) are individually established.
  - *Not known:* Combining projective-limit monotonicity with the finite-order prefix-sum absorbing Markov chain to prove existence of $\mu_\infty(p, p)$, explain the exact rationality of $17/40$ for $(2, 8)$, and predict exact rationality for $(2, 16)$ ($\approx 0.2138787$) and all $(p, p^\lambda)$. Strictly judged, the individual ingredients are standard, but their synthesis onto the Conant gasket's prime-power bubble shares is novel and directly actionable.
* Relevance: This framework directly targets the second problem in `co-scientist-brief.md` and the prime-power scaling regime of the research goal. Explicitly constructing the finite transition matrix $M_\lambda$ on the truncated prefix-sum state space (with $p$-adic valuation cutoffs determined by the Lemma for $a, c < \lambda$, accounting for the cross-coupling between $X$ and $Y$) allows exact algebraic computation of the absorption probability into the bubble locus—deriving $17/40$ analytically for $(2, 8)$ and testing whether $0.2138787$ for $(2, 16)$ is an exact rational number. Analyzing the spectral gap, transient-component structure, and piecewise $\mathbb{Z}_p$-interpolation of $M_\lambda$ as $\lambda \to \infty$ provides a concrete route to determining the asymptotic scaling of $\mu(p, p^\lambda)$ and whether the limiting $\mathbb{Z}_p$ bubble measure $\mu_\infty(p, p)$ is zero or strictly positive.

---

## References
<!-- citation_style: ieee -->

[3] J. Gütschow, V. Nesme, and R. F. Werner, [**The fractal structure of cellular automata on Abelian groups**](https://arxiv.org/abs/1011.0313), *arxiv.org*, 2010.

[7] E. Rowland and R. Yassawi, [**Automaticity and invariant measures of linear cellular automata**](https://arxiv.org/abs/1811.01256), *arxiv.org*, 2018. 10.4153/S0008414X19000488

[140] W. Abram and J. C. Lagarias, [**p-adic path set fractals and arithmetic**](https://arxiv.org/abs/1210.2478), *arxiv.org*, 2012. 10.4171/JFG/2

[144] E. Rowland and R. Yassawi, [**A characterization of $p$-automatic sequences as columns of linear   cellular automata**](https://arxiv.org/abs/1209.6008), *arxiv.org*, 2012. 10.1016/j.aam.2014.10.002

[151] [**A328078 - OEIS**](https://oeis.org/A328078), *oeis.org*.

[152] [**N. J. A. Sloane - Publications**](http://neilsloane.com/doc/pub.html), *neilsloane.com*.

[153] [**CiteM - OeisWiki**](https://oeis.org/wiki/CiteM), *oeis.org*.

[154] [**Reasoning about the Conant Gasket - Dartmouth Digital Commons**](https://digitalcommons.dartmouth.edu/cgi/viewcontent.cgi?article=1392&context=cs_tr), *dartmouth.edu*.

[155] [**The Conant Gasket**](https://conant-gasket.think.somethingorotherwhatever.com/), *somethingorotherwhatever.com*.

[156] [**A328080 - OEIS**](https://oeis.org/A328080), *oeis.org*.

[157] B. Adamczewski and J. P. Bell, [**On vanishing coefficients of algebraic power series over fields of   positive characteristic**](https://arxiv.org/abs/1205.4091), *arxiv.org*, 2012. 10.1007/s00222-011-0337-4

[158] W. Wu, [**Stieltjes continued fractions related to the Paperfolding sequence and   Rudin-Shapiro sequence**](https://arxiv.org/abs/2001.07468), *arxiv.org*, 2020.

[159] E. Rowland and R. Yassawi, [**Algebraic power series and their automatic complexity II: modulo prime powers**](https://arxiv.org/abs/2408.00750), *arxiv.org*, 2024.

[160] J.-P. Allouche, J. M. Campbell, S. Li, J. Shallit, and M. Stipulanti, [**The reflection complexity of sequences over finite alphabets**](https://arxiv.org/abs/2406.09302), *arxiv.org*, 2024.

[161] A. Bridy, [**The Artin-Mazur Zeta Function of a Dynamically Affine Rational Map in   Positive Characteristic**](https://arxiv.org/abs/1306.5267), *arxiv.org*, 2013.

[162] B. Sobolewski, [**On the last nonzero digits of $n!$ in a given base**](https://arxiv.org/abs/1809.06947), *arxiv.org*, 2018.

[164] E. Charlier, T. Karki, and M. Rigo, [**Multidimensional Generalized Automatic Sequences and Shape-symmetric   Morphic Words**](https://arxiv.org/abs/0907.0615), *arxiv.org*, 2009.

[165] S. Li, [**Generalized Dirichlet series of n variables associated with automatic   sequences**](https://arxiv.org/abs/1701.08603), *arxiv.org*, 2017.

[167] S. Kiefer and C. Tasson, [**On the Expressiveness of Büchi Arithmetic**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7984115/), *Foundations of Software Science and Computation Structures*, 2021. 10.1007/978-3-030-71995-1_16

[168] V. Marsault and J. Sakarovitch, [**Ultimate periodicity of b-recognisable sets : a quasilinear procedure**](https://arxiv.org/abs/1301.2691), *arxiv.org*, 2013.

[169] O. Carton and R. Yassawi, [**Mahler equations for Zeckendorf numeration**](https://arxiv.org/abs/2405.01953), *arxiv.org*, 2024.

[170] B. Adamczewski, A. Bostan, and X. Caruso, [**A sharper multivariate Christol's theorem with applications to diagonals and Hadamard products**](https://arxiv.org/abs/2306.02640), *arxiv.org*, 2023.

[171] Y. Hu, [**Coefficient Extraction Formula and Furstenberg's Theorems**](https://arxiv.org/abs/1505.01379), *arxiv.org*, 2015.

[172] [**Automatic sequences and transcendence, Lecture 4**](http://www-igm.univ-mlv.fr/~perrin/Enseignement/Master2014-15/Lecture4/lecture4.pdf), *univ-mlv.fr*.

[173] C. Wang, [**Expansions in completions of global function fields**](https://arxiv.org/abs/2404.09175), *arxiv.org*, 2024.

[174] C. Cobeli, M. Prunescu, and A. Zaharescu, [**On non-holonomicity, transcendence and $p$-adic valuations**](https://arxiv.org/abs/2412.16517), *arxiv.org*, 2024.

[175] E. Rowland and R. Yassawi, [**Automatic congruences for diagonals of rational functions**](https://arxiv.org/abs/1310.8635), *arxiv.org*, 2013. 10.5802/jtnb.901

[176] T. Uramoto, [**Semi-galois Categories II: An arithmetic analogue of Christol's theorem**](https://arxiv.org/abs/1710.01021), *arxiv.org*, 2017.

[177] J. Roques, [**Frobenius method for Mahler equations**](https://arxiv.org/abs/2503.12995), *arxiv.org*, 2025. 10.2969/jmsj/89258925

[178] T. Kisielewski, [**Criteria for regularity of Mahler power series and Becker's conjecture**](https://arxiv.org/abs/1512.04326), *arxiv.org*, 2015.

[179] A. Bostan, G. Christol, and P. Dumas, [**Fast Computation of the Nth Term of an Algebraic Series over a Finite   Prime Field**](https://arxiv.org/abs/1602.00545), *arxiv.org*, 2016. 10.1145/2930889.2930904

[180] Y.-J. Guo, [**On the regularity of the Hankel determinant sequence of the   characteristic sequence of powers**](https://arxiv.org/abs/1806.08729), *arxiv.org*, 2018.

[181] C. Heuberger, D. Krenn, and G. F. Lipnik, [**Asymptotic Analysis of q -Recursive Sequences**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9374655/), *Algorithmica*, 2021. 10.1007/s00453-022-00950-y

[183] J. P. Bell and J. Shallit, [**Counterexamples to a Conjecture of Dombi in Additive Number Theory**](https://arxiv.org/abs/2212.12473), *arxiv.org*, 2022.

[184] É. Charlier, C. Cisternino, and M. Stipulanti, [**Robustness of Pisot-regular sequences**](https://arxiv.org/abs/2006.11126), *arxiv.org*, 2020.

[185] H. Zenil and A. Adams, [**Algorithmic Information Dynamics of Cellular Automata**](https://arxiv.org/abs/2112.13177), *arxiv.org*, 2021.

[186] A. Dennunzio, E. Formenti, L. Manzoni, L. Margara, and A. E. Porreca, [**On the dynamical behaviour of linear higher-order cellular automata and   its decidability**](https://arxiv.org/abs/1902.06775), *arxiv.org*, 2019. 10.1016/j.ins.2019.02.023

[187] H. Akın, D. Dikranjan, A. G. Bruno, and D. Toller, [**The algebraic entropy of one-dimensional finitary linear cellular automata**](https://arxiv.org/abs/2306.10838), *arxiv.org*, 2023.

[188] C.-H. Chang, [**k-Mixing Properties of Multidimensional Cellular Automata**](https://arxiv.org/abs/1410.2144), *arxiv.org*, 2014.

[189] A. Gajardo, V. Nesme, and G. Theyssier, [**Pre-Expansivity in Cellular Automata**](https://arxiv.org/abs/1603.07215), *arxiv.org*, 2016. 10.1016/j.tcs.2019.10.034

[190] C.-H. Chang and H. Akın, [**Reversibility Problem of Multidimensional Finite Cellular Automata**](https://arxiv.org/abs/1609.09572), *arxiv.org*, 2016. 10.1007/s10955-017-1799-6

[191] B. A. Omirov, S. B. Redjepov, and J. B. Usmonov, [**2D Moore CA with new boundary conditions and its reversibility**](https://arxiv.org/abs/2406.06195), *arxiv.org*, 2024.

[193] H. T. Kamche and H. T. Kalachi, [**Solving Systems of Algebraic Equations Over Finite Commutative Rings and Applications**](https://arxiv.org/abs/2304.08473), *arxiv.org*, 2023.

[194] A. Dennunzio, P. Di Lena, and L. Margara, [**Strictly Temporally Periodic Points in Cellular Automata**](https://arxiv.org/abs/1208.2770), *arxiv.org*, 2012. 10.4204/EPTCS.90.18

[195] W. Dicks and C. Martínez-Pérez, [**Isomorphisms of Brin-Higman-Thompson groups**](https://arxiv.org/abs/1112.1606), *arxiv.org*, 2011. 10.1007/s11856-013-0042-7

[196] A. Dennunzio, E. Formenti, D. Grinberg, and L. Margara, [**Integrality of matrices, finiteness of matrix semigroups, and dynamics of linear and additive cellular automata**](https://arxiv.org/abs/1907.08565), *arxiv.org*, 2019.

[197] A. Dennunzio, E. Formenti, and L. Margara, [**An Easily Checkable Algebraic Characterization of Positive Expansivity for Additive Cellular Automata over a Finite Abelian Group**](https://arxiv.org/abs/2308.03064), *arxiv.org*, 2023.

[198] [**Chaos and ergodicity are decidable for linear cellular automata over (Z/mZ)n - IRIS**](https://cris.unibo.it/bitstream/11585/763039/3/decapp.pdf), *unibo.it*.

[199] H. Akin, [**Some Ergodic Properties of Invertible Cellular Automata**](https://arxiv.org/abs/0902.3762), *arxiv.org*, 2009.

[200] [**Notes on cellular automata 1 Introduction 2 The game of Life**](https://webusers.imj-prg.fr/~jean-paul.allouche/acs2001.pdf), *imj-prg.fr*.

[201] T. Ceccherini-Silberstein, M. Coornaert, and X. K. Phung, [**On linear shifts of finite type and their endomorphisms**](https://arxiv.org/abs/2011.14191), *arxiv.org*, 2020. 10.1016/j.jpaa.2021.106962

[203] P. Béaur and J. Kari, [**Effective Projections on Group Shifts to Decide Properties of Group Cellular Automata**](https://arxiv.org/abs/2301.11133), *arxiv.org*, 2023.

[204] J. Yang, X. Wang, and P. Bauer, [**Line and V-Shape Formation Based Distributed Processing for Robotic Swarms**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6111279/), *Sensors (Basel, Switzerland)*, 2018. 10.3390/s18082543

[206] [**New Results in 2-D Systems Theory, Part II: 2-D State-Space Models-Realization and the Notions of Controllability, Observability, and Minimality - Princeton University**](http://www.princeton.edu/~kung/papers_pdf/New%20Folder/New%20Results%20in%202D%20Systems%20Part%20II.pdf), *princeton.edu*.

[207] D. Chen, T. Lu, and G. Li, [**A survey of methods for handling initial state shifts in iterative learning control**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10686873/), *Heliyon*, 2022. 10.1016/j.heliyon.2023.e22492

[208] [**General Response Formula for CFD Pseudo-Fractional 2D Continuous Linear Systems Described by the Roesser Model - MDPI**](https://www.mdpi.com/2073-8994/12/12/1934), *mdpi.com*.

[209] J. Lieb, R. Pinto, and J. Rosenthal, [**Convolutional Codes**](https://arxiv.org/abs/2001.08281), *arxiv.org*, 2020.

[210] D. Alpay, D. Levanony, and A. Pinhas, [**Linear State space theory in the white noise space setting**](https://arxiv.org/abs/0911.2574), *arxiv.org*, 2009.

[211] [**Realization and stabilization of 2-D systems - SciSpace**](https://scispace.com/pdf/realization-and-stabilization-of-2-d-systems-1nbgic4gsa.pdf), *scispace.com*.

[212] [**Realization and stabilization of 2-D systems - Pure**](https://pure.tue.nl/ws/files/2004514/339314.pdf), *tue.nl*.

[213] J. Berthomieu and J.-C. Faugère, [**Polynomial-Division-Based Algorithms for Computing Linear Recurrence Relations**](https://arxiv.org/abs/2107.02582), *arxiv.org*, 2021.

[214] V. Salo, [**Avoshifts**](https://arxiv.org/abs/2408.09711), *arxiv.org*, 2024.

[216] F. Fiorenzi, [**Periodic configurations of subshifts on groups**](https://arxiv.org/abs/1402.3448), *arxiv.org*, 2014. 10.1142/S0218196709005123

[218] R. Miles, M. Staines, and T. Ward, [**Dynamical invariants for group automorphisms**](https://arxiv.org/abs/1306.6030), *arxiv.org*, 2013. 10.1090/conm/631

[219] R. Fokkink and R. Yassawi, [**Topological rigidity of linear cellular automaton shifts**](https://arxiv.org/abs/1801.02835), *arxiv.org*, 2018.

[220] J. Lin and J. Wethington, [**On the Thom-Boardman Symbols for Polynomial Multiplication Maps**](https://arxiv.org/abs/0902.1518), *arxiv.org*, 2009.

[221] C. Di Fiore, F. Tudisco, and P. Zellini, [**Bernoulli, Ramanujan, Toeplitz and the triangular matrices**](https://arxiv.org/abs/1307.3108), *arxiv.org*, 2013.

[223] C. H. Lee, [**Generalized Exact Holographic Mapping with Wavelets**](https://arxiv.org/abs/1609.06241), *arxiv.org*, 2016. 10.1103/PhysRevB.96.245103

[224] X. Yu, C. Li, J. Zhang, M. Haenggi, and K. B. Letaief, [**A Unified Framework for the Tractable Analysis of Multi-Antenna Wireless   Networks**](https://arxiv.org/abs/1809.08365), *arxiv.org*, 2018.

[225] W. Wang, [**On Nilpotence of a Kind of Circulant Matrices over Zp**](https://arxiv.org/abs/1106.2195), *arxiv.org*, 2011.

[226] Y. Yang, [**Reduced Power Graphs of $\mathrm{PGL}_n(\mathbb{F}_q)$**](https://arxiv.org/abs/2207.04404), *arxiv.org*, 2022.

[227] S. P. Glasby, C. E. Praeger, and B. Xia, [**Decomposing modular tensor products, and periodicity of `Jordan   partitions'**](https://arxiv.org/abs/1401.2748), *arxiv.org*, 2014.

[229] J. Renner, A. Neri, and S. Puchinger, [**Low-rank parity-check codes over Galois rings**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7870781/), *Designs, Codes, and Cryptography*, 2020. 10.1007/s10623-020-00825-9

[231] J.-G. Dumas, C. Pernet, and Z. Sultan, [**Fast Computation of the Rank Profile Matrix and the Generalized Bruhat   Decomposition**](https://arxiv.org/abs/1601.01798), *arxiv.org*, 2016. 10.1016/j.jsc.2016.11.011

[232] L. H. Bezerra and L. K. Sacht, [**On computing B\'ezier curves by Pascal matrix methods**](https://arxiv.org/abs/1006.4327), *arxiv.org*, 2010.

[233] D. Appel, [**Regular Circulant Matrices**](https://arxiv.org/abs/0909.3507), *arxiv.org*, 2009.

[234] [**Lucas's theorem - Wikipedia**](https://en.wikipedia.org/wiki/Lucas%27s_theorem), *wikipedia.org*.

[235] E. Rowland, [**Two binomial coefficient conjectures**](https://arxiv.org/abs/1102.1464), *arxiv.org*, 2011.

[237] E. Rowland, [**The number of nonzero binomial coefficients modulo p^alpha**](https://arxiv.org/abs/1001.1783), *arxiv.org*, 2010.

[238] R. Meštrović, [**Lucas' theorem: its generalizations, extensions and applications   (1878--2014)**](https://arxiv.org/abs/1409.3820), *arxiv.org*, 2014.

[239] T. Bannink and H. Buhrman, [**Quantum Pascal's Triangle and Sierpinski's carpet**](https://arxiv.org/abs/1708.07429), *arxiv.org*, 2017.

[240] R. Mestrovic, [**Variations of Lucas' Theorem Modulo Prime Powers**](https://arxiv.org/abs/1301.0252), *arxiv.org*, 2012.

[242] M. Drmota, M. Kauers, and L. Spiegelhofer, [**On a Conjecture of Cusick Concerning the Sum of Digits of n and n + t**](https://arxiv.org/abs/1509.08623), *arxiv.org*, 2015.

[243] D. Kalinov and A. Mandelshtam, [**Sums of binomial coefficients evaluated at $\alpha \in \overline{\mathbb Q},$ and applications**](https://arxiv.org/abs/2010.14494), *arxiv.org*, 2020.

[244] P. Multarzyński, [**Polynomials in algebraic analysis**](https://arxiv.org/abs/1201.1026), *arxiv.org*, 2012.

[245] D. F. Kuznetsov, [**Strong Approximation of Iterated Ito and Stratonovich Stochastic Integrals Based on Generalized Multiple Fourier Series. Application to Numerical Solution of Ito SDEs and Semilinear SPDEs**](https://arxiv.org/abs/2003.14184), *arxiv.org*, 2020.

[246] L. Fiorot, R. Gilblas, and A. Tonolo, [**Modular binomials with an application to periodic sequences**](https://arxiv.org/abs/2307.02366), *arxiv.org*, 2023.

[247] R. J. Mathar, [**On an Alternating Double Sum of a Triple Product of Aerated Binomial Coefficients**](https://arxiv.org/abs/2306.08022), *arxiv.org*, 2023.

[248] I. Ben-Ari, A. Roitershtein, and R. B. Schinazi, [**A random walk with catastrophes**](https://arxiv.org/abs/1709.04780), *arxiv.org*, 2017.

[249] J. Bell, F. Chyzak, M. Coons, and P. Dumas, [**Becker's conjecture on Mahler functions**](https://arxiv.org/abs/1802.08653), *arxiv.org*, 2018.

[250] F. Beukers and M. Vlasenko, [**Dwork crystals I**](https://arxiv.org/abs/1903.11155), *arxiv.org*, 2019. 10.1093/imrn/rnaa119

[251] F. Beukers and M. Vlasenko, [**Dwork crystals II**](https://arxiv.org/abs/1907.10390), *arxiv.org*, 2019. 10.1093/imrn/rnaa120

[252] F. Beukers, [**$p$-Linear schemes for sequences modulo $p^r$**](https://arxiv.org/abs/2211.15240), *arxiv.org*, 2022.

[254] P. E. Bradley, [**A dyadic solution of relative pose problems**](https://arxiv.org/abs/0908.1919), *arxiv.org*, 2009.

[255] F. Bolivar-Barbosa, E. León-Cardenal, and J. J. Rodríguez-Vega, [**A new class of $p$-adic Lipschitz functions and multidimensional Hensel's Lemma**](https://arxiv.org/abs/2001.06455), *arxiv.org*, 2020. 10.1134/S2070046622010010

[256] B. Bories, [**Igusa's p-adic local zeta function associated to a polynomial mapping   and a polynomial integration measure**](https://arxiv.org/abs/1012.5087), *arxiv.org*, 2010. 10.1007/s00229-011-0497-y

[257] F. Eisele, [**On the geometry of lattices and finiteness of Picard groups**](https://arxiv.org/abs/1908.00129), *arxiv.org*, 2019.

[258] C. Liedtke, [**Lectures on Supersingular K3 Surfaces and the Crystalline Torelli Theorem**](https://arxiv.org/abs/1403.2538), *arxiv.org*, 2014.

[260] J. A. Campbell, [**Facets of the Witt Vectors**](https://arxiv.org/abs/1910.10206), *arxiv.org*, 2019.

[261] R. Van Peski, [**Local limits in $p$-adic random matrix theory**](https://arxiv.org/abs/2310.12275), *arxiv.org*, 2023.

[262] [**measurable dynamics of maps on profinite groups - Anatoly Preygel**](https://www.tolypreygel.com/papers/profinite.pdf), *tolypreygel.com*.

[263] V. Anashin, [**Free Choice in Quantum Theory: A p -adic View**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10217028/), *Entropy*, 2023. 10.3390/e25050830

[264] A. Khrennikov and E. Yurova, [**Secure cloud computations: Description of (fully)homomorphic ciphers   within the P-adic model of encryption**](https://arxiv.org/abs/1603.07699), *arxiv.org*, 2016.

[266] V. Anashin, [**The Non-Archimedean Theory of Discrete Systems**](https://arxiv.org/abs/1112.5096), *arxiv.org*, 2011. 10.1007/s11786-012-0132-7

[267] F. Ai-Hua and L. Liao, [**On minimal decomposition of $p$-adic polynomial dynamical systems**](https://arxiv.org/abs/1010.5583), *arxiv.org*, 2010.

[269] J. Kingsbery, A. Levin, A. Preygel, and C. E. Silva, [**Dynamics of the $p$-adic Shift and Applications**](https://arxiv.org/abs/0903.4226), *arxiv.org*, 2009.

[270] J. R. Jacinto and C. Williams, [**An introduction to $p$-adic $L$-functions**](https://arxiv.org/abs/2309.15692), *arxiv.org*, 2023. 10.2140/ent.2025.4.101

[271] B. C. Kellner, [**Classification of p-adic functions satisfying Kummer type congruences**](https://arxiv.org/abs/0909.0743), *arxiv.org*, 2009.

[273] F. Bambozzi and T. Mihara, [**Derived Analytic Geometry for Z-Valued Functions. Part I -- Topological Properties**](https://arxiv.org/abs/2107.09004), *arxiv.org*, 2021.

[274] S. Jeong, [**Ergodicity for uniformly differentiable modulo $p$ functions on ${\mathbb Z}_p$**](https://arxiv.org/abs/2112.11012), *arxiv.org*, 2021.

[275] V. Anashin, A. Khrennikov, and E. Yurova, [**T-functions revisited: New criteria for bijectivity/transitivity**](https://arxiv.org/abs/1111.3093), *arxiv.org*, 2011. 10.1007/s10623-012-9741-z

[276] W. C. Abram, A. Bolshakov, and J. C. Lagarias, [**Intersections of multiplicative translates of $3$-adic Cantor sets II:   two infinite families**](https://arxiv.org/abs/1508.05967), *arxiv.org*, 2015. 10.1080/10586458.2016.1205532

[277] E. Rowland and R. Yassawi, [**Profinite automata**](https://arxiv.org/abs/1403.7659), *arxiv.org*, 2014. 10.1016/j.aam.2016.11.005

[279] A. Dymek, S. Kasjan, and J. Kułaga-Przymus, [**A note on $\mathscr{B}$-free sets and the existence of natural density**](https://arxiv.org/abs/2506.10218), *arxiv.org*, 2025.

[280] B. Adamczewski, M. Drmota, and C. Müllner, [**(Logarithmic) densities for automatic sequences along primes and squares**](https://arxiv.org/abs/2009.14773), *arxiv.org*, 2020.

[281] J. Konieczny, [**On asymptotically automatic sequences**](https://arxiv.org/abs/2305.09885), *arxiv.org*, 2023.

[282] J. P. Bell, [**The upper density of an automatic set is rational**](https://arxiv.org/abs/2002.07256), *arxiv.org*, 2020.

[283] N. P. Frank, [**Introduction to hierarchical tiling dynamical systems**](https://arxiv.org/abs/1802.09956), *arxiv.org*, 2018.

[284] Y. Nagai, S. Akiyama, and J.-Y. Lee, [**On arithmetic progressions in non-periodic self-affine tilings**](https://arxiv.org/abs/2007.06005), *arxiv.org*, 2020. 10.1017/etds.2021.59

[285] M. Dekking, [**Diagonals in 2D-tilings and coincidence densities of substitutions**](https://arxiv.org/abs/1302.3759), *arxiv.org*, 2013.

[286] S. Albayrak and J. Bell, [**Quantitative estimates for the size of an intersection of sparse automatic sets**](https://arxiv.org/abs/2304.09223), *arxiv.org*, 2023.

[288] J. Byszewski and J. Konieczny, [**A density version of Cobham's theorem**](https://arxiv.org/abs/1710.07261), *arxiv.org*, 2017.

[289] N. Álvarez, V. Becher, and O. Carton, [**Finite-state Independence and Normal Sequences**](https://arxiv.org/abs/1702.00320), *arxiv.org*, 2017.

[290] M. Hajihashemi and S. K. Aghababaei, [**Multi-strategy evolutionary games: A Markov chain approach**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8853582/), *PLoS ONE*, 2021. 10.1371/journal.pone.0263979

[293] M. Dutreix and S. Coogan, [**Satisfiability Bounds for {\omega}-regular Properties in Interval-valued   Markov Chains**](https://arxiv.org/abs/1809.06352), *arxiv.org*, 2018.

[294] R. Cofré and C. Maldonado, [**Information Entropy Production of Maximum Entropy Markov Chains from Spike Trains**](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7512206/), *Entropy*, 2017. 10.3390/e20010034

[297] D. Ingebretson, [**Scaling functions for graph directed Markov systems**](https://arxiv.org/abs/1901.04067), *arxiv.org*, 2019.

[298] H. Qiu and Q. Wang, [**The Hausdorff measure and uniform fibre conditions for Bara\'nski carpet**](https://arxiv.org/abs/2411.17018), *arxiv.org*, 2024.

[299] J. M. Mackay, [**Assouad dimension of self-affine carpets**](https://arxiv.org/abs/1003.0930), *arxiv.org*, 2010. 10.1090/S1088-4173-2011-00232-3

[300] I. Bondarenko and R. Kravchenko, [**On Lebesgue measure of integral self-affine sets**](https://arxiv.org/abs/1003.6046), *arxiv.org*, 2010. 10.1007/s00454-010-9306-8

[301] A. B. Gorman and C. Schulz, [**Fractal dimensions of $k$-automatic sets**](https://arxiv.org/abs/2205.02915), *arxiv.org*, 2022.

[302] A. Kawaharada, [**Singular function emerging from one-dimensional elementary cellular automaton Rule 150**](https://arxiv.org/abs/2008.13217), *arxiv.org*, 2020.

[303] T. Devakul, Y. You, F. J. Burnell, and S. L. Sondhi, [**Fractal Symmetric Phases of Matter**](https://arxiv.org/abs/1805.04097), *arxiv.org*, 2018. 10.21468/SciPostPhys.6.1.007

[304] B. Yoshida, [**Information storage capacity of discrete spin systems**](https://arxiv.org/abs/1111.3275), *arxiv.org*, 2011. 10.1016/j.aop.2013.07.009

[305] K. Garbe, [**Patterns In The Coefficients Of Powers Of Polynomials Over A Finite   Field**](https://arxiv.org/abs/1304.4635), *arxiv.org*, 2013.

[306] V. Lebed and L. Vendramin, [**On structure groups of set-theoretic solutions to the Yang-Baxter   equation**](https://arxiv.org/abs/1707.00633), *arxiv.org*, 2017. 10.1017/S0013091518000548

[307] F. Catino, I. Colazzo, and P. Stefanelli, [**The matched product of set-theoretical solutions associated with shelves**](https://arxiv.org/abs/1907.11890), *arxiv.org*, 2019.

[310] S. Mukherjee and J. H. Przytycki, [**On the rack homology of graphic quandles**](https://arxiv.org/abs/1712.01901), *arxiv.org*, 2017.

[311] I. Colazzo, E. Jespers, Ł. Kubat, and A. Van Antwerpen, [**Simple solutions of the Yang-Baxter equation**](https://arxiv.org/abs/2312.09687), *arxiv.org*, 2023.

[312] W. E. Clark, M. Saito, and L. Vendramin, [**Quandle coloring and cocycle invariants of composite knots and abelian   extensions**](https://arxiv.org/abs/1407.5803), *arxiv.org*, 2014. 10.1142/S0218216516500243

[314] M. A. Farinati and J. G. Galofre, [**A differential bialgebra associated to a set theoretical solution of the   Yang-Baxter equation**](https://arxiv.org/abs/1508.07970), *arxiv.org*, 2015.

[315] V. Bardakov, B. Chuzinov, I. Emel'yanenkov, M. Ivanov, T. Kozlovskaya, and V. Leshkov, [**Set-theoretical solutions of simplex equations**](https://arxiv.org/abs/2206.08906), *arxiv.org*, 2022.

[316] I. Colazzo, E. Jespers, Ł. Kubat, and A. Van Antwerpen, [**Structure algebras of finite set-theoretic solutions of the Yang--Baxter equation**](https://arxiv.org/abs/2305.06023), *arxiv.org*, 2023.

[317] S. Y. Yang, [**Extended quandle spaces and shadow homotopy invariants of classical   links**](https://arxiv.org/abs/1608.04725), *arxiv.org*, 2016.

[318] K. Ishikawa and K. Tanaka, [**Quandle colorings vs. biquandle colorings**](https://arxiv.org/abs/1912.12917), *arxiv.org*, 2019.

[319] M. A. Farinati and J. G. Galofre, [**Link and knot invariants from non-abelian Yang-Baxter 2-cocycles**](https://arxiv.org/abs/1507.02232), *arxiv.org*, 2015.

[321] D. Bachiller, F. Cedó, and L. Vendramin, [**A characterization of finite multipermutation solutions of the   Yang-Baxter equation**](https://arxiv.org/abs/1701.09109), *arxiv.org*, 2017. 10.5565/PUBLMAT6221809

[322] T. Nasybullov and I. Novikov, [**Classification of $\lambda$-homomorphic braces on $\mathbb{Z}^2$**](https://arxiv.org/abs/2408.06589), *arxiv.org*, 2024.

[323] L. Guarnieri and L. Vendramin, [**Skew braces and the Yang-Baxter equation**](https://arxiv.org/abs/1511.03171), *arxiv.org*, 2015. 10.1090/mcom/3161

[324] S. Igonin and S. Konstantinou-Rizos, [**Algebraic and differential-geometric constructions of set-theoretical solutions to the Zamolodchikov tetrahedron equation**](https://arxiv.org/abs/2110.05998), *arxiv.org*, 2021. 10.1088/1751-8121/ac90ff

[325] T. Imamura, M. Mucciconi, and T. Sasamoto, [**Skew RSK dynamics: Greene invariants, affine crystals and applications to $q$-Whittaker polynomials**](https://arxiv.org/abs/2106.11922), *arxiv.org*, 2021.

[326] [**From Yang-Baxter maps to integrable quad maps and recurrences - arXiv**](https://arxiv.org/html/1206.1217v1), *arxiv.org*.

[327] V. Bonzom and M. Smerlak, [**Bubble divergences: sorting out topology from cell structure**](https://arxiv.org/abs/1103.3961), *arxiv.org*, 2011. 10.1007/s00023-011-0127-y

[329] W. Wang, [**On $3$-gauge transformations, $3$-curvature and   $\mathbf{Gray}$-categories**](https://arxiv.org/abs/1311.3796), *arxiv.org*, 2013. 10.1063/1.4870640

[331] L. S. Cirio and J. F. Martins, [**Categorifying the $sl(2,C)$ Knizhnik-Zamolodchikov Connection via an   Infinitesimal 2-Yang-Baxter Operator in the String Lie-2-Algebra**](https://arxiv.org/abs/1207.1132), *arxiv.org*, 2012.

[333] J. F. Martins and R. Picken, [**A Cubical Set Approach to 2-Bundles with Connection and Wilson Surfaces**](https://arxiv.org/abs/0808.3964), *arxiv.org*, 2008.

[334] S. Igonin, [**Set-theoretical solutions to the Zamolodchikov tetrahedron equation on associative rings and Liouville integrability**](https://arxiv.org/abs/2203.05552), *arxiv.org*, 2022. 10.1134/S0040577922080074

[336] M. Elhamdadi, M. Saito, and E. Zappala, [**Higher Arity Self-Distributive Operations in Cascades and their Cohomology**](https://arxiv.org/abs/1905.00440), *arxiv.org*, 2019. 10.1142/S0219498821501164

[337] A. Doliwa and R. M. Kashaev, [**Non-commutative bi-rational maps satisfying Zamolodchikov equation, and Desargues lattices**](https://arxiv.org/abs/2005.11840), *arxiv.org*, 2020. 10.1063/5.0016474

[338] S. Igonin and S. Konstantinou-Rizos, [**Local Yang--Baxter correspondences and set-theoretical solutions to the Zamolodchikov tetrahedron equation**](https://arxiv.org/abs/2302.03059), *arxiv.org*, 2023. 10.1088/1751-8121/acdb14

[339] A. Kuniba and V. Pasquier, [**Matrix product solutions to the reflection equation from three   dimensional integrability**](https://arxiv.org/abs/1802.09164), *arxiv.org*, 2018. 10.1088/1751-8121/aac3b4

