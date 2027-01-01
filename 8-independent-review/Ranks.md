# The exceptional dimensions are exact

This addresses the empirical final paragraph of Section 10. Let $p$ be prime. For $p\mid b(b-1)$ the dimension of $U_0$ is two and that of $U_1$ is four. For **every** $k\ge2$ the dimension is as follows, both for formal sums and as functions on the blank quadrant.

| Condition | Dimension | Smallest side length of an origin square witnessing this final rank |
|---|---:|---:|
| $p\mid b-1$ | 4 | 2 |
| $p\mid b$ and $p$ odd or $4\mid b$ with $p=2$ | 6 | 3 |
| $p=2$ and $b=2$ | 8 | 4 |
| $p=2$ and $b\equiv2\pmod4$, $b\ge6$ | 8 | $b+1$ |

For $p\mid b-1$ the four symbols $v,h,P,R$ are available at depth one and close by the step lemma. For $p\mid b$, put $Q=R-XP$, $A=P-YQ$, $c=\binom b2$, $u=\binom e2$, $g=\binom f2$ in $\mathbb F_p$. Depth one gives $v,h,P,Q$. The transfer lemma gives
$$
\begin{aligned}
 P'&=A-eYP+f(Q+eP),\\
 (XP)'&=eA-uYP-cXYP+f(eQ+uP+cXP),\\
 Q'&=(1-ef)Q+eYQ+u(YP-fP)+c(XYP-fXP).
\end{aligned}
$$
The first line at $00,10$ recovers $YQ,YP$ at depth two. If $c=0$, these six symbols close. Indeed a child field of the form $D+fE$ has fine strict row sum $fD+gE+cYE$. If $c\ne0$ then $p=2$ and $c=1$. The last line at $00,01$ recovers $XYP,XP$. Hence also $R,YR$ are available. The six-entry tally of Section 2 with $v,h$ closes. These are formal independent lists.

For independence on the blank page it suffices to evaluate small minors. Inside the first $b$-square at $(i,j)$ we have
$$ v=1,\quad h=1+i\,\mathbf1_{j>0},\quad P=1+j(1+i),\quad R=1+i. $$
For the four-column case evaluate $v,h,P,R$ at $(0,0),(1,0),(0,1),(1,1)$. The determinant is $-1$. For six columns use $v,h,P,Q,YP,YQ$ on $(0,1),(0,2),(1,1),(1,2),(2,1),(2,2)$. Here $b\ge3$ and the determinant is $-1$. The side length is minimal in both cases by cell count.

For eight columns use $v,h,P,R,XP,YP,YR,XYP$ in this order. Take the four points of the first minor, then $(2,1),(0,2),(2,2)$ and finally $(3,2)$ for $b=2$ or $(2,b)$ for $b\ge6$. The determinants on binary representatives are $1,-1$ respectively. In the latter case the last point has digit pairs $(0,1),(2,0)$, and all other points lie in the first square. The formulas depend on the base here only through its parity and $c=1$. On the entire first square $P=v+YR$, so rank eight demands side at least $b+1$. When $b=2$ the first three-square still satisfies $v+h+XYP=0$, proving the remaining sharpness assertion. See [ranks.js](ranks.js) for the integer minors and the nine binary evaluations.

The ranks concern linear spans. They do not count the states of a minimal deterministic automaton.
