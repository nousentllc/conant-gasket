# A direct bound for the series in Theorem 8.23

The divisibility estimate (T) holds with the stronger exponent
\[
v_2(\widehat\tau_{ij})\ge (i-3)_++(j-3)_+.
\]
Here the hat means multiplication by \(2^{w(i)+w(j)}\), with \(w(i)=\binom i2\). This proof uses no table of low coefficients. It applies to every \(b=4q+2\), including 2. The separate corner check in Step 6 still needs its own justification.

## The inverse series

Write \(H(Z)=((1+Z)^b-1)/Z=b+L(Z)\), where \(L\) has zero constant term and integral coefficients. Determine \(z\) and \(a\) by
\[
 z(b+L(z))=\lambda,\qquad a(b-1+L(z))=\lambda.
\]
Both have zero constant term. Thus \((1+z)^b=1+\lambda\) and \((\lambda-z)a=\lambda z\), giving the required root increment and ε. The linear coefficients are \(1/b\) and \(1/(b-1)\).

Measure a denominator by the number of twos it costs, allowing zero for integral coefficients. For \(n\ge1\) the cost of \(z_n\) is at most \(2n-1\). Indeed at degree \(n\ge2\), every term of \(zL(z)\) contains at least two positive-degree factors of lower degree. Their costs sum to at most \(2n-2\), and division by \(b\) costs one. Consequently the coefficient of degree \(k\) in \(z^i\) costs at most \(2k-i\) when nonzero. In the equation for \(a\), division by \(b-1\) costs nothing. Induction on \(n\), using \(a_1\) integral, gives cost at most \((2n-3)_+\).

## The gain in both variables

Set \(c(n)=w(n)-(n-3)_+\). Its successive differences are \(0,1,2,2,3,4,\ldots\), so it is superadditive and dominates \((2n-3)_+\). For \(p\ge2\), \(1\le i\le k\), one has
\[
 c(p+k)-c(p)\ge w(k)+k\ge c(i)+2k-i.
\]
The first inequality follows by summing the differences starting at 2. The second follows from \(w(k)-w(i)\ge k-i\). The same comparison works for \(i=k=0\). A zeroth power never contributes at positive degree.

Let \(R F(\lambda,\mu)=F(\mu,z(\lambda))\), \(a=a(\lambda)\), \(d=a(\mu)\). The defining equation \(T=a-aT R(T)\) has a unique solution by total degree. Applying \(R\) and eliminating \(R(T)\) gives
\[
 T=a-d\big(aT+(T-a)R^2(T)\big).
\]
This equation also has a unique solution by total degree. The first equation shows that \(T-a\) is supported on bidegrees \(p\ge2,s\ge1\).

We prove that the cost at \((i,j)\) is at most \(c(i)+c(j)\). The terms \(a\) and \(daT\) follow from the ε bound and superadditivity. In the last product choose degrees \((p,s)\) from the correction and \(l\ge1\) from \(d\). Before the substituted factor, the cost is at most \(c(p)+c(s+l)\). Both base indices are now at least 2. For the remaining degrees \((k,m)\), apply the displayed inequality in each variable to the two powers of the root increment. This bounds the total cost by \(c(p+k)+c(s+l+m)\). The substituted coefficient used here has strictly smaller total degree. The ultrametric inequality passes this bound to the sum. Subtracting the cost from the scaling weight gives the claim.

The formal proof uses the equivalent triangular iteration on the second index with the correction explicitly restricted to its support. The results are Cut.majorant, Cut.decays, Cut.boundT, CutEq.halfLaw and CutEq.uniqueHalf. The argument generalizes the cost estimate already used for halving in the project's Growth, Tau and Multiplier modules.
