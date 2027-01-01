# Permanent bubbles in the quaternion and dihedral gaskets

For binary cuts with ordered right multiplication, the three L9 candidates in the synthesis are permanent. The quaternion and dihedral frames have the same limiting bubble area. It is strictly between zero and one, with the certified bounds
$$
 \frac{241}{2^{20}}\le \mu(Q_8)=\mu(D_4)\le \frac{255}{256}.
$$
The calculation uses finite linear algebra and direct grid checks. The [exact calculation](Exact-area.md) sharpens these bounds to a common fraction of approximately 0.07906863201975.

## Frame and rule

Let $h$ label the top edge and $v$ the left. The vertical ray sees the horizontal labels from top to bottom, including the frame. The horizontal ray sees the verticals from left to right, including the newly inserted ones. Each crossing multiplies the accumulated value **on the right**. The resulting ordered products are those in subsection 1.1 of Co-Scientist's archived Nielsen transvections and nilpotent cocycles proposal (identifier b387935a). Its subsection 1.3 proposes a finite central lift. Here the bilinear structure reduces it to two six-bit quotient tallies and a 150-bit linear system.

The reported dihedral counts in the synthesis match $v=r,\ h=s$, with $r$ of order four and $s$ a reflection. Assigning the labels in the other order changes the finite counts. The first coordinate below is the column counted from the left, the second is the row counted from the top, both from zero. L9 uses $256^2$ input cells. The finite test checks all new lines produced from the indicated depth through depth 11 inclusive, using grids through $2048^2$ input cells.

| Group and frame | L9 candidates, permanent | L10 candidates, permanent | L11 candidates, permanent | Permanent L9 coordinates |
|---|---:|---:|---:|---|
| $Q_8,\ h=i,\ v=j$ | 1, 1 | 10, 10 | 1,564, 89 | (211,143) |
| $D_4,\ h=s,\ v=r$ | 2, 2 | 18, 18 | 1,628, 157 | (211,143), (70,216) |
| $D_4,\ h=r,\ v=s$ | 3, 3 | 34, 34 | 1,583, 241 | (213,135), (216,140), (216,141) |

The early candidates persist. The L11 counts substantially overstate permanent blankness, so their ratio at a short horizon says little about the limiting areas.

## Derivation of the linear update

Write the labels in the form $h^a v^b z^u$, where $z$ is the central involution, $h^2=z^\alpha,\ v^2=z^\beta$, and $vh=hvz$. Products add the two quotient bits and add the central bits with the extra term
$$
 B((a,b),(c,d))=\alpha ac+bc+\beta bd\quad\text{in }\mathbb F_2.
$$
The three rows above use $(\alpha,\beta)=(1,1),(0,1),(1,0)$ respectively.

An x half-step chooses digit $e\in\{0,1\}$ and inserts the new vertical rays. Then transpose the grid before applying the same rule with the y digit. Write $P$ for the ordered vertical tally and $R$ for the ordered horizontal tally from the old edges. Use bars for quotient vectors and subscript 0 for the central bit. Let $X,Y$ be the strict prefix sums across columns and rows over $\mathbb F_2$.

The horizontal product after inserting the verticals is
$$
 T_e=\left(\prod_{\ell<p}v_\ell P_\ell\right)v_p P_p^e .
$$
In the quotient it is $\bar R+X\bar P+e\bar P$. Thus the six quotient entries
$(p,r,x,y,z',w)=(\bar P,\bar R,X\bar P,Y\bar P,Y\bar R,XY\bar P)$
update after transposition to
$$
 (r+x+ep,\ p,\ z'+w+ey,\ x+e(r+x),\ ep,\ w+e(z'+w)).
$$
Here and below $p$ in a tally denotes a vector or bit, distinct from a column index.

To compute the central correction, first move all earlier $P_\ell$ past the subsequent $v$'s. The charge for this reordering is
$\sum_{\ell<p}(B+B^\top)(\bar P_\ell,\bar R_\ell+\bar R_p)$.
The preceding $P$'s contribute $XB(X\bar P,\bar P)$ from multiplying them together. Combining with $B(\bar R,X\bar P)$ and the possible final $P_p$ yields
$$
 F=B(x,p)+B(p,r)+B(r,p),\quad L=B(x,r),\quad K=B(r+x,p),\qquad
 (T_e)_0=R_0+XP_0+XF+L+e(P_0+K).
$$
The arguments of $F,L,K$ here are quotient entries.

Now denote the six corresponding *central-bit entries* by $(p,r,x,y,z',w)$, keeping the preceding meanings of $F,L,K$. Put
$T=r+x+XF+L,\ U=z'+w+XYF+YL$.
The six central entries update to
$$
 (T+e(p+K),\ p,\ U+e(y+YK),\ x+XK+eT,\ ep,\ w+XYK+eU).
$$
Indeed the two children together cancel twice any common term in a complete old block. The partial block contributes only when $e=1$.

For each of the 36 ordered pairs of quotient entries $u_i,u_k$, record $B(u_i,u_k)$ and its three prefixes $X,Y,XY$. These 144 bits and the six central bits close linearly. If a child expression is $g_e$, a combination of the 36 local values by bilinearity, the four new entries after transposition are
$$
 g_e,\quad Yg_e,\quad X(g_0+g_1)+eg_0,\quad XY(g_0+g_1)+eYg_0.
$$
This supplies both half-step matrices $M_0,M_1$ without enumerating the full state space.

## Why the certificates decide the infinite question

Start with the row reading the current colour's central bit and close its span under right multiplication by the half-step matrices. It stabilizes at dimension 67. The corresponding quotient test has dimension six per bit. A cell is a permanent bubble precisely when all these rows vanish on its state, since successive half-step colours range over every future new interior segment. On each specified frame the reachable central linear span has dimension 107 and the restricted observable rank is 52. These are vector-space dimensions, not counts of reachable states.

For a non-bubble certificate it suffices to work with the 67 central observables. The checker verifies the compressed transition identities coefficient by coefficient. On each of the following prefixes the full forward orbit of the observable vector has 256 members and excludes zero. Hence every descendant fails the central test. Digits are interleaved x then y starting at the most significant bit.

| Frame | Prefix |
|---|---|
| Quaternion | `110000010010` |
| Dihedral, top reflection | `01111011` |
| Dihedral, top rotation | `11110110` |

The eight-bit dihedral prefixes each exclude a square of area $2^{-8}$. The permanent cells give a positive lower bound directly.

To compare the three frames, their quotient initial values and updates coincide. In the 150-bit state only the four initial entries $B(u_i,u_k)$ for $i,k\in\{1,2\}$ can be nonzero, and changing either parameter changes just one diagonal entry. The checker forms the invariant span of each diagonal difference separately, finding dimension 66 in both cases. It verifies that the half-step word
`00010011010111000000010011010111`
sends each basis vector to the kernel of all 67 observables. Thus upon the first occurrence of that word the entire future colour trees coincide in their respective coordinates. One extra digit can always complete the level. The word occurs at finite depth almost surely under independent fair bits. Eventual bubble membership therefore agrees almost everywhere across the frames, proving equality of the three areas. This allows the strongest lower count and shortest exclusion prefix to be used together.

## Replay

Run `python3 verify_groups.py` with Python 3.10 or newer. The direct grid check uses the group multiplication table and interleaves original and new edges without using the linear lift. It enumerates the finite candidates. The second test computes the observable rows and evaluates every candidate address. The same script checks the nonzero orbits and both diagonal reset identities. The captured run is in `group-results.txt`.

