# Addendum. The two-block profile down to \(p=103/98\)

**Unrefereed work in progress.** The strengthened matrix bound and the combined argument have passed independent written checks. This addendum has not been verified in Lean. Priority has not been assessed.

For the row budget \(h=(1,1,1/4)\), a top singular vector gives a uniform improvement of the total squared output bound. The improved bound works with a triangular test at \(u=50/77\). Using the right endpoint of the triangular family alone would miss the comparison.

## 1. Result and finite tests

Let \(\mathbb C^3\) act diagonally by \(\pi\) on \(H=\bigoplus_{i=1}^3 K_i\), with arbitrary nonzero complex Hilbert spaces \(K_i\). Put \(S=\mathcal B(H)\), \(R=\pi(\mathbb C^3)'\), and let \(\mathcal V\) consist of the bounded \(R\)-bimodule maps on \(S\) vanishing on \(R\), with the operator norm. Use the pairing \(\operatorname{Tr}(tT(x))\) and the right action
\[
 E=(S\widehat\otimes_{\rm proj}S_1(H))/\mathcal V_\perp,
 \qquad [x\otimes t]a=[x\otimes t\pi(a)].
\]
Write \(B(p,h)\) for the maximum over the three nontrivial partitions \(I\mid J\) of
\[
 \sup_{\|\xi\|\le1}
 \bigl(\|\xi h e_I\|^p+\|\xi h e_J\|^p\bigr)^{1/p},
\]
where \(e_I\) is the indicator of \(I\).

**Theorem.** For \(103/98\le p<2\), set \(s=p/(2-p)\), \(r=100/153\), \(x(u)=4u(1-u)\), \(y(u)=u^2\). Then
\[
 \boxed{B(p,h)^2=\max_{1/2\le u\le r}
       \bigl(x(u)^s+y(u)^s\bigr)^{1/s}.}
\]
Both partitions separating rows 1 and 2 attain the partition norm \(B(p,h)\). Separately, \(B(2,h)=1\).

Write \(\sigma(Z)=\max_{\|C\|\le1}\|Z\circ C\|\) for the Schur multiplier norm. Take a zero-diagonal complex \(3\times3\) symbol \(Z\) with \(\sigma(Z_I),\sigma(Z_J)\le1\), where \(Z_I\) keeps just the rows in \(I\). For a common contraction \(C\) and unit vector \(\eta\), put
\[
 m_I=\sum_{i\in I}h_i^2|((Z\circ C)\eta)_i|^2,
 \qquad (M,N)=(\max(m_I,m_J),\min(m_I,m_J)).
\]
Then \(B(p,h)^{2s}=\max(M^s+N^s)\) over these tests. The defining relations of \(\mathcal V\) are weak-star closed. Rank-one corner compressions identify \(\mathcal V=E^*\) with the zero-diagonal block Schur multipliers. Compressing between one input and one output direction per summand, and conversely embedding one direction per summand, gives exactly the scalar norm. The adjoint of the right action scales output rows. With \(q=p/(p-1)\), maximizing \(w_I^2m_I+w_J^2m_J\) for nonnegative weights of unit \(\ell^q\) norm gives the formula. The finite test sets are compact.

For an isometry \(V:\mathbb C^3\to H\) selecting one direction per summand and the unit direction \(\zeta\) of a nonzero weighted output, the single class \([VCV^*\otimes|V\eta\rangle\langle V\zeta|]\) has norm at most one and realizes that output norm by the weighted trace pairing.

## 2. The supporting lines

Put \(\delta=47/50\), \(L(v)=4/(4-v)\). We use
\[
 M+vN\le L(v)\quad(0\le v\le\delta),\tag{H1}
\]
\[
 M+N\le U:=\frac{18217}{13600}.\tag{H2+}
\]
If the two heavy rows are together, joint contractivity gives \(M\le1,\ N\le1/16\), proving both bounds.

Otherwise multiply the rows of \(\operatorname{diag}(h)Z\) in the block realizing \(M\) by \(1\) and the others by \(t=\sqrt v\), breaking ties arbitrarily. The squared output is \(M+vN\). Simultaneously permute the first two rows and columns and the input coordinates so row 1 has weight \(1\). According to whether row 3 joins row 1 or row 2, the weighted symbol is bounded entrywise in modulus by \(W_+(t)\) or \(W_-(t)\), respectively.
\[
 W_+(t)=\begin{pmatrix}0&b&c\\t&0&t\\c/4&f/4&0\end{pmatrix},
 \qquad
 W_-(t)=\begin{pmatrix}0&1&1\\tb&0&tc\\tf/4&tc/4&0\end{pmatrix}.
\]
Indeed the finite Schur factorization criterion [1] provides unit vectors for the paired rows with absolute correlation \(\rho\). Orthogonal projection gives \(c=\sqrt{1-\rho^2}\) as a bound in the two unshared columns. The shared column has moduli \(b,f\in[0,1]\) with \(|f-\rho b|\le c\sqrt{1-b^2}\).

Such majorization preserves upper bounds on \(\sigma\). By trace duality one maximizes \(\|D_\alpha ZD_\beta\|_1\) over nonnegative unit vectors \(\alpha,\beta\), with \(D_\alpha=\operatorname{diag}(\alpha)\). For each scaled zero-diagonal matrix every minor of order two has at most one nonzero monomial, and the determinant is the sum of two cycle products. Thus the sums \(b_1,b_2\) of squared moduli of entries and of minors of order two, and the absolute determinant \(d_0\), can only increase. By the singular-value identities and Cauchy–Binet the trace norm \(H\) satisfies \(H^2=F(H)\), where \(F(z)=b_1+2\sqrt{b_2+2d_0z}\). Since \(F(kz)\le kF(z)\) for \(k\ge1,\ z\ge0\), a larger positive norm for the dominated matrix is impossible. A zero majorant is immediate.

For clarity, here are the Gram data for (H1). To factor \(aW\), take unit rows \(r_1,r_2\) in the first two coordinates and third row \((P,\sqrt{15})/4\) with \(P\in\mathbb R^2\). For two-coordinate columns \(w_j\), put
\[
 D_j=1-\|w_j\|^2,\qquad E_j=4aW_{3j}-P\cdot w_j,
 \qquad \widehat w_j=(w_j,E_j/\sqrt{15}).
\]
Once the first two rows match by inner products, it suffices that \(\|P\|\le1\) and \(E_j^2\le15D_j\). Set \(d=t/2,\ a=\sqrt{1-v/4}\), \(r_1=(1,0),\ r_2=(d,a)\). Use
\[
\begin{array}{c|c|c|c|c}
 W&P&w_1&w_2&w_3\\ \hline
 W_+&(\rho,0)&(0,t)&(ab,-db)&(ac,t-dc)\\
 W_-&(d(c+\rho),a(\rho-c))&(0,tb)&(a,-d)&(a,tc-d)
\end{array}
\]
The first two rows follow by multiplication. In the second case \(\|P\|^2=1+2c\rho(d^2-a^2)\le1\). For \(W_+\),
\[
 D=(1-v,1-b^2,(1-c)(1+c-v)),\quad
 E=a(c,f-\rho b,-\rho c).
\]
Each positive-denominator ratio \(E_j^2/D_j\) is at most \(a^2/(1-v)\le51/4\). For \(W_-\),
\[
 D=(1-vb^2,0,vc(1-c)),\quad
 E=at(f+b(c-\rho),0,-c(1-c+\rho)).
\]
Using \(|f+b(c-\rho)|\le c(\sqrt{1-b^2}+b)\), Cauchy–Schwarz bounds the first ratio by \(a^2v(1+1/(1-v))\le51/4\). The third is \(a^2c(\sqrt{1-c}+\sqrt{1+c})^2\le4\) when defined. In both cases zero slack gives zero residual directly, including \(v=0\). Thus \(\sigma(W)^2\le a^{-2}=L(v)\).

## 3. The singular-vector improvement

At \(t=1\) the two placements agree after simultaneously exchanging the first two rows and columns. Put \(W=W_+(1)\) and now use
\[
 a=\sqrt{50/67},\quad b_0=33/67,\quad e=\sqrt{1-b_0^2},
 \quad r_1=(1,0),\quad r_2=(b_0,e).
\]
Take \(P=(\rho-c/2)r_1+(c/2)r_2\) and
\[
 w_1=(0,a/e),\qquad w_2=(ab,-abb_0/e),\qquad
 w_3=(ac,a(1-b_0c)/e).
\]
Here \(\|P\|^2=\rho^2-(1-b_0)\rho c+(1-b_0)c^2/2\le1\). Since \(a^2/e^2=67/68\), the same completion gives
\[
 D=\frac1{68}(1,68-67b^2,(1-c)(1+67c)),\qquad
 E=a(c/2,f-\rho b+cb/2,-c(\rho+(1-c)/2)).
\]
The first two ratios are at most \(17a^2,18a^2\), respectively. For the second use \(D_2=1-b^2+b^2/68\) and Cauchy–Schwarz. For \(c<1\) the third ratio is bounded by \(e^2c(\sqrt{1+c}+\sqrt{1-c}/2)^2<4\), and at \(c=1\) the residual vanishes. In particular
\[
 1-\|\widehat w_j\|^2=D_j-E_j^2/15
 \ge\varepsilon:=\frac{1-18a^2/15}{68}=\frac7{4556}
 \quad(j=1,2).
\]

For any contraction \(C\), put \(T=W\circ C\), \(\lambda=\|T\|^2\). If \(\lambda<4/3\) the desired bound already holds. Otherwise take top unit singular vectors with \(T\eta=\sqrt\lambda\,\zeta\) and \(T^*\zeta=\sqrt\lambda\,\eta\). The third column gives
\[
 \sqrt\lambda\,|\eta_3|=|\langle Te_3,\zeta\rangle|
 \le\|Te_3\|\le1,
 \qquad |\eta_1|^2+|\eta_2|^2\ge1/4.
\]
The Gram compression of \(C\otimes I\) therefore yields
\[
 a^2\lambda\le\sum_j|\eta_j|^2\|\widehat w_j\|^2
 \le1-\varepsilon/4.
\]
Taking the supremum and using majorization proves
\[
 M+N\le\sigma(W)^2\le\frac{67}{50}(1-\varepsilon/4)
 =\frac{18217}{13600}.
\]
The singular vectors are chosen for the majorant alone.

## 4. The new corner and an integer certificate

The lines \(M+\delta N=L(\delta)\) and \(M+N=U\) meet at
\[
 (A,B_0)=\left(\frac{294209}{367200},\frac{3953}{7344}\right).
\]
Write \((X,Y)=(x(r),y(r))=(21200,10000)/23409\). Choose
\[
 u_0=50/77,\qquad (x_0,y_0)=(x(u_0),y(u_0))=(5400,2500)/5929.
\]
Then \(1/2<u_0<r\) and \(0<y_0<Y<B_0<U/2<A<X<x_0\).

At \(s_0=103/93\) each entry \(z=m/n\) in the table satisfies the exact integer inequalities
\[
 k^{93}n^{103}<m^{103}10^{651}<(k+1)^{93}n^{103}.
\]

| \(z\) | \(k\) |
|---|---:|
| \(x_0\) | 9016708 |
| \(y_0\) | 3842656 |
| \(A\) | 7823555 |
| \(B_0\) | 5035803 |
| \(X\) | 8960335 |
| \(Y\) | 3898509 |

Thus \(10^7(x_0^{s_0}+y_0^{s_0})>12859364\), whereas \(10^7(A^{s_0}+B_0^{s_0})<12859360\). The last two rows also show \(X^{s_0}+Y^{s_0}<A^{s_0}+B_0^{s_0}\).

For \(s\ge s_0\), integrating \(t^{s-1}\) over the two disjoint intervals gives
\[
 \frac{x_0^s-A^s}{B_0^s-y_0^s}
 \ge (A/B_0)^{s-s_0}
 \frac{x_0^{s_0}-A^{s_0}}{B_0^{s_0}-y_0^{s_0}}>1.
\]
Hence the new corner is strictly dominated throughout the stated range.

## 5. Closing the envelope

Put \(F_s(u)=x(u)^s+y(u)^s\). Since \(s\ge s_0\) is equivalent to \(p\ge103/98\) for \(1<p<2\), the following four bounds suffice.

1. For \(N\le1/4\), (H1) at zero gives \(M\le1\), so \(M^s+N^s\le F_s(1/2)\).
2. For \(1/4\le N\le Y\), take \(u=\sqrt N\) and \(v=4-2/u\in[0,\delta]\). Then \(L(v)=2u\), so (H1) gives \(M\le x(u)\).
3. For \(Y\le N\le B_0\), convexity of \((L(\delta)-\delta N)^s+N^s\) bounds the sum by \(\max\{F_s(r),A^s+B_0^s\}\).
4. For \(B_0\le N\), ordering and (H2+) give \(N\le U/2\). The function \((U-N)^s+N^s\) decreases up to \(U/2\), giving the bound \(A^s+B_0^s\).

Section 4 bounds the corner by \(F_s(u_0)\). For the reverse inequality take \(\gamma=\sqrt u,\ \tau=\sqrt{1-u}\) and
\[
 Z=\begin{pmatrix}0&1&1\\0&0&1\\0&0&0\end{pmatrix},\quad
 C=\begin{pmatrix}0&\gamma&\tau\\0&-\tau&\gamma\\1&0&0\end{pmatrix},\quad
 \eta=(0,\tau,\gamma)^t.
\]
The matrix \(C\) is unitary. The zero third row makes both separating partitions admissible, and the output is \((2\gamma\tau,\gamma^2,0)^t\). This attains every triangular pair. The remaining partition gives at most \(1+16^{-s}<F_s(1/2)\) in the power sum. At \(p=2\) the squared dual weights sum to one, and an off-diagonal matrix unit in a heavy row attains one.

For \(103/98\le p<2\) the dual formula follows as well. With \(v=4-2/u\), one has \(x+vy=L(v)\) and \(x/y=4-2v\). The signs of the derivatives of \(F_s(u)\) in \(u\) and of \(L(v)/(1+v^{q/2})^{2/q}\) in \(v\) both equal the sign of \(1-v^{(q-2)/2}(4-2v)\). For \(\mu=(q-2)/2\) the derivative of \(v^\mu(4-2v)\) has the sign of \(4\mu-2(\mu+1)v\) on \(v>0\). The product \(v^\mu(4-2v)\) starts at zero and is at least \(2\delta^{10}>1\) on \([\delta,1]\) since \(2<q\le103/5\). Hence the unique maximum occurs at a point with \(0<v<\delta\), where equality in the two-coordinate duality gives
\[
 B(p,h)^2=\max_{0\le v\le1}\frac{L(v)}{(1+v^{q/2})^{2/q}}.
\]

The argument supplies a sufficient lower endpoint for the two-block formula. Optimality of this endpoint and comparisons with three singleton blocks remain outside the claim.

## Reference

[1] K. R. Davidson and A. P. Donsig (2007). “Norms of Schur Multipliers.” *Illinois Journal of Mathematics* **51** (3), 743–766, Theorem 1.1.
