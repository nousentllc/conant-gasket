# Sharp ordinary pair ambiguity and its dimension

For every D ≥ 4 the kernel on signed populations of unordered types observed by two independent fair paths has dimension

    2^(D−3) − 1.

The largest difference in permanent silence between populations with identical pair laws is **3/16**. Both statements hold for the reachable forward graph and for the entire register square. They concern an unknown starting type shared by the two paths. The law includes the parent bit and all finite path prefixes. This proof uses [local independence and overlap counts](Rank.md). It does not use finite-dimensional extrapolation or the labeled-design theorem.

## 1. What a pair relation implies

Write L_s for a type's single-path probability law. An invisible signed population w satisfies Σ_s w_s L_s ⊗ L_s = 0. Testing one slot against any linear observation f gives

    Σ_s w_s f(L_s) L_s = 0.                                      (1)

In particular the signed mass and single marginal vanish. If, among remaining types, the ones where f is nonzero have independent laws, all their coefficients vanish. We will repeatedly use this deletion principle. All observations here can be obtained by finite linear combinations of cylinder tests.

For an emitting-one parent the children have first register X ending in one. The nonzero-suffix assertion for V₁ in Rank.md supplies arbitrary independent local values there. The star incidences are independent, and no emitting-one edge is shared across different X by the overlap list. Thus the emitting-one laws are independent. In particular first hitting one at time t **in a specified unordered type** is a linear observation. Apply a separating continuation to the cylinder of t initial zeros followed by one, including that one in the continuation. Time starts at zero. Conversely, the entire collection of these first-hit probabilities determines L_s, since subsequent laws are fixed and the remaining event is an infinite string of zeros. The all-zero type S is unique by local independence and the overlap list.

Delete emitting-one parents by marginalization. For zero-emitting parents the next bit is the same at both daughters. Delete the next-one part using the pair law. The stripped rows there are averages of two independent basis members (the emitting-one laws). Their squares are independent for distinct unordered edges, first reading off mixed terms and then loops.

Henceforth both initial bits are zero. Use e=1 and m=2^(D−1). Denote a local type by [x,y]. For i=floor(x/2) the edge of a remaining parent has the form

    {a_i,v},   a_i=[i,(i mod 2)e],   v in B_i,

where B_i is the set of zero-emitting rows at i. Indeed the reset word is forced by the next zero. Each fixed group has independent parent laws by local independence of B_i and the star incidence argument. Call U=[0,e]=[1,0] the basic hit. An integer in a register is read from the low bit first.

## 2. Deleting large registers

**Time two.** Fix j=floor(x/4)≥2. No hit at register j can be confused with another register, since the only cross-register emitting-one coincidences are between 0 and 1. There are two groups i=2j,2j+1, and exactly one of their centers has next bit one. Among the v in both groups that hit on their next bit, the stripped laws are averages of a common hitting center at j and a hitting row at j. Indeed the hit forces the reset bit, and the other endpoint is the turn. These are independent for distinct v. No v is shared across the two groups by the head-only overlap test. Therefore a hitting v other than the active center occurs in just one parent edge and its coefficient vanishes by the marginal at time two. All remaining time-two hits in this register come from the active group, whose rows are independent. Apply (1). The survivors with x≥8 have no hit through time two. In bits this requires

    x₁=x₂=y₀=y₁.

The condition follows by taking first a reset and then, separately, a turn as the first choice.

**Time three.** With b=floor(x/8)≥1, the two possible groups now have i=4b or 4b+3. From a_(4b+3) the four second-generation words at b are e,m,0,m+m/2. For b even the hit with m and for b odd the hit with m+m/2 separates this whole group. Neither is available from the 4b group. The last bit there must be zero because the bit consumed on the transition into b was zero, and no local move changes that final bit at b>0 here. For b=1 the chosen hit ending in one cannot be represented at 0 by the head-only overlap test. Thus (1) deletes the 4b+3 group. For b≥2 any remaining time-three hit lies in the one group 4b, so (1) removes all rows with such hits.

**Later times.** Induct on t≥4 for registers b=floor(x/2^t)≥2. Survival of the previous tests means the first t bits are identically zero. In particular x₁=x₂=0 by the time-three group deletion. Repeated resets force x₁ through x_(t−1) zero and turns force y₀ through y_(t−2) zero. Hence there is only the one group i=2^(t−1)b. Again (1) removes the rows having a hit at t. The argument stops once the indicated register range is empty.

Except for i=3 (x=6,7), remaining representatives therefore have one of the following forms.

* x=0 or 1, with y₀=0.
* x=2^k+δ, 1≤k≤D−1, δ=0 or 1, and the first k−1 bits of y zero. At k=1 the initial next zero also forces y₀=1.

For k≥3 this follows by taking the tests through k−1 and using the time-three group deletion even at b=1. At k=2 the initial next zero suffices. In every case parity(y)=x₀.

## 3. Terminal hits

For these two families follow the all-turn path to its first hit h. Up to index D, the next bit after a zero at time s is x_(s+1) XOR y_s on this path, with x_D=0. If the first D+1 emissions are zero, the second word after D turns equals x, of even weight. Either the row is S, or x=2^k+1 and there is a hit U at D+1. Indeed y then has its only one at k−1. A reset before the terminal hit leads to an anchor on a zero or a single-pulse first word, or immediately to the basic hit. More explicitly, a first reset at step s (counting from 1) before h gives a hit U at k for s<k, at k+1 for s=k<h, and silence for k<s<h. For x=0,1 the earlier resets all give silence. At s=h≤D the reset gives U. These assertions follow by shifting x and retaining only y_(s−1), forced by the zero prefix. For h=D+1 the two choices into the hit give U. Thus no such row hits later than D+1.

The omitted group i=3 has a positive hit probability at D+2 through a₃. After two transitions from a₃ the word m+m/2 at register zero can delay a basic hit by D−1 further steps. Consequently the D+2 test in (1) deletes this entire group.

Write E_t for unit probability of a basic hit at t. Use only the finite hit coordinates and, when taking linear combinations, retain a separate constant coordinate one. Put

    p_t=2^(1−t),  C_k=(1−p_k)E_k + p_(k+1) E_(k+1).

For the second family a terminal time h satisfies h≥k. For h>k the earlier reset contributions above sum to C_k. For h=k they sum to (1−p_h)E_h. For the first family the contribution is zero. The common terminal term at h≤D is 2^(−h)(E_h+Z), where Z denotes unit mass on the specific all-turn hit at h, possibly E_h. For h=D+1 it is p_h E_h. This parametrization includes the probability of never hitting by subtraction from one.

**Remove the extra low bit δ=1.** For h=D+1 only these rows occur. Their earlier vectors C_k are linearly independent by their last nonzero positions. They remain affinely independent on adding a common terminal term, so (1) removes them. For h≤D we give the endpoint details since an unobserved register cannot just be conditioned upon.

At register zero an odd word with more than one pulse is described up to equivalence by all pulses except the last. In particular its penultimate position is invariant. For a hit with register 1 at h=k, the second word z has even weight, ends in zero and consists of the old suffix followed by δ and k−1 zeros. It has a representative at register zero obtained by setting the last bit of z to one. To check this, the two turns now differ by moving a last pulse between the last two positions at register m, and the resets agree. This also handles z=0. If h>k the endpoint already has first register zero, with the low h bits of x appended to the unconsumed suffix.

Thus for δ=1 with h≤D the terminal hit has at least three pulses at register zero and its penultimate pulse is exactly at D−h. For δ=0, or x=0,1, every nonbasic terminal has penultimate position strictly smaller than D−h. Different times are separately observable. For each fixed extra-bit terminal and h, there is at most one row per k=1,…,h. The prefix of y up to h−1 is forced by the first-hit rule. The suffix is read before position D−h in the terminal, unchanged by last-pulse moves. The earlier vectors are

    C₁,…,C_(h−1), (1−p_h)E_h.

For h=2 the two entries coincide and describe the same tree. Both have the center T=[1,e]=[2,0] and a second daughter with the common child edge {U,Z} (here Z denotes the actual hit type). For h≥3 the listed vectors are affinely independent. The C terms are linearly independent. The functional taking value 1 on each C has coefficients b₂=2 and b_(j+1)=[1−(1−p_j)b_j]/p_(j+1). Thus b₃=0, b₄=8, and thereafter the signs alternate with absolute value at least 8. In particular (1−p_h)b_h≠1. A common terminal translation preserves affine independence. Apply (1) with this nonbasic hit to remove the extra-bit rows. A hit in this type can occur only at the all-turn terminal, as all reset hits in these families are basic.

## 4. A universal quadratic score

Let u_t be the probability of any first hit at t. After the deletions, the possibilities on the support of w are zero (S) and

    P_t=p_t E_t,     E_t,     C_k + P_t   (1≤k<t≤D),

where we now ignore the hitting type and E_t is simply a timing coordinate. The E_D row need not occur. This description is a consequence of equality of the full pair laws. Equality of timing laws alone does not justify the deletions.

For t≥2 set f_t(z)=13(1−z)(1−z/p_t), except f₃(z)=13−64z+48z². Set m₂=m₃=20 and m_i=39/2 for i≥4. Define

    F(u) = 13 + Σ_(t=2)^D [f_t(u_t)−13]
              + Σ_(2≤i<j≤D) m_i u_i u_j / p_j.

This is a pair test by independence. All square terms include two separate samples. It takes value 13 at S. On P_t it is zero, and on E_t it is −3 for t=3 and zero otherwise. For the remaining rows the values by direct substitution are

| k | t=k+1 | t>k+1 |
|---|---:|---:|
| 1 | 0 | −3 |
| 2 | 0 | −1 |
| 3 | −3/4 | −25/16 |
| ≥4 | 0 | −13 p_k / 4 |

For example at k≥4, put p=p_k. The adjacent case sums −13(1−2p), −13(1−p), −13, and 39(1−p). In the nonadjacent case subtract (26−39/2)p/2 from the adjacent value. This gives the stated interval [−3,0] for every surviving nonsilent row.

On this support put g=16·1_S−F and extend by zero elsewhere. Then 0≤g≤3 and

    16 w_S = Σ_s g_s w_s.

The difference of two probability means of g has magnitude at most 3. This proves the upper bound. The [reachable six-type identity](../18-observation/Routing.md) gives equality with populations (A+3S+12C)/16 and (4B+6D′+6E)/16. For a direct check in the timing coordinates these six types have only basic hits. Their vectors in order A,S,B,C,D′,E are E₃, 0, P₃, C₁+P₃, P₂, C₂+P₃. Substitution gives the same first and second moments. Only S is permanently silent.

## 5. Counting the residual kernel

Here the type of a hit matters again. With terminal time t≤D the allowed nonbasic hits Z at register zero are indexed by a nonempty even subset of the first D−t positions, followed by the movable last pulse. This gives 2^(D−t−1)−1 choices at t≤D−1, and none at D. The empty subset gives the basic hit. For each fixed t,Z write R=2^(−t)(E_t+Z). The row list, with total mass one understood, is

    R,   R+C₁,…,R+C_(t−1),   R+(1−p_t)E_t  if t<D.

Only the last entry is omitted at t=D. For t=2 the last two entries coincide and represent the same tree, with children T and the common edge type {U,Z}. For the first entry the x=0 and x=1 versions give one tree for a fixed terminal. Their earlier resets give S, and the final hit edge is {U,Z}. For all other entries the first word and the forced prefix are fixed and the terminal fixes the remaining suffix, except for shifts of the last pulse already identified. The same reasoning works in the basic case. Specifically when x=0,1 and the terminal is basic, the suffix has a single movable pulse or is empty with a pulse appended from x. For x=2^k with k<t, a pulse is already appended, so the entire earlier suffix is fixed. With k=t the register-one representation is fixed.

All entries exist on the reachable graph. For R use x=1 and a y word with one at t−1 and the specified even subset in the remaining suffix. For R+C_k use x=2^k with ones at k−1 and t−1 in the prefix of y, and the specified even suffix. For the last entry take x=2^t and just the even suffix. These turns terminate in reachable register-zero types, or the equivalent register-one representatives. For the latter we need reachability of the representative itself. Every (m,z) is reachable by D−1 turns forward to an anchor, since its low D−1 bits are zero and z is arbitrary. Thus any (1,y) emitting one is reachable by inverse closure. This gives all required endpoints. Pull back the specified t turns. Distinct entries can also be read from their first-hit laws. In the basic list t is the largest finite hit time, and for a fixed t the displayed earlier vectors distinguish the entries after the t=2 duplicate is removed.

For only basic hits, including S, the quadratic test rank is the count of all monomials up to degree two on D−1 timing coordinates. To see this, t=2 gives the three distinct values 0,1/2,1. At each t≥3 there are t new monomials containing coordinate t. A combination of them vanishing on the new rows may be divided by their positive t coordinates. The resulting affine form vanishes at P_t and at P_t+C_k for k≤t−2. The C_k span the earlier coordinates by their last positions, so only an affine function of coordinate t remains. The additional row P_t+C_(t−1) doubles that coordinate, forcing this function to vanish. This proves rank growth t. There are t+1 rows for 3≤t<D and t at D, giving basic nullity D−3.

For each nonbasic terminal the new coordinate (probability of that hit at that time) is constant and positive on just its own rows. The extra test rank is exactly their affine dimension plus one. Indeed tests using the new coordinate give precisely constants and linear functions there. For the upper bound on the increment, project every nonbasic hit at that time to the basic hit, retaining the original nonbasic coordinate separately. All tests using only the projected coordinates are pulled back from the basic list, and terms using two different nonbasic coordinates vanish. At t=2 there is no new nullity. At t≥3 the earlier vectors including zero span the t−1 coordinates 2,…,t by the triangular C_k. There are t+1 rows, adding one null direction. Therefore

    nullity = D−3 + Σ_(t=3)^(D−1) [2^(D−t−1)−1] = 2^(D−3)−1.

This calculation uses real linear algebra. [check.js](check.js) independently eliminates primitive integer columns on the graph, and [sharp.js](sharp.js) checks the restricted score identity on a full basis of the computed kernel.
