# Sharp constants for ordered trimming with a finite budget of labelled atoms

**English research draft, 24 December 2026. Work in progress.**

**Independent written mathematical audit of the full English text (24 December 2026) — PASS.** The audit covered all 17 sections and 59 numbered equations, including the odd-chain construction in Section 16.4. This version incorporates the audit clarifications. This draft has not been peer reviewed or verified in Lean. External sources and priority have not been checked.

## Abstract

Consider $n\ge5$ independent real random variables in a prescribed order. We compare the square of the mass that must be deleted to put their laws in order with the sum of the strict inversion probabilities of consecutive pairs. We count each positive atom separately for each label and use closed intervals at the cuts. For a budget of $N$ atoms we give an exact formula when $N\ge10^{24}n^6$. The formula uses an integer allocation over $n-1$ contacts and a correction at the middle contact for even $n$. The deficit from the unrestricted constant is asymptotic to $(n-1)^2/N$ for fixed $n$. For every finite budget a rational maximizer exists, and the unrestricted constant is strictly larger than its ratio. Purely atomic laws with countably many atoms have the unrestricted supremum but cannot attain it at positive energy.

At the other end of the range we compute the constants for $N=n,n+1,n+2$. The last two equal $n^2/4$. The same upper bound holds for arbitrary Borel laws when no two consecutive laws are both non-Dirac. For every $n\ge5$, the first budget at which the constant exceeds $n^2/4$ is $n+3$. We also give a rational finite procedure for the intervening budgets.

## 1. Model and results

### 1.1. Cuts, strict inversions and the budget

Fix an integer $n\ge5$. Let $P_1,\ldots,P_n$ be Borel probability measures on the real line, with independent samples $X_i\sim P_i$. A cut is a list
$-\infty=c_0\le c_1\le\cdots\le c_n=+\infty$.
We intersect every interval with the real line. Define

$$
\begin{aligned}
 E&=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1}),\\
 T&=\sup_c\sum_{i=1}^n P_i([c_{i-1},c_i]),\qquad R=n-T,\\
 C_{n,N}&=\sup\left\{\frac{R^2}{E}:
 E>0,\ P_i\text{ purely finitely atomic},\
 \sum_i\#\operatorname{supp}P_i\le N\right\}.
\end{aligned}
\tag{F1}
$$

Here $N\ge n$ is an integer. A point common to two labels costs two atoms. At a finite repeated cut a label may retain its singleton. A repeated infinite cut retains nothing. Empty retained blocks still impose the order between all earlier and later blocks. Ties contribute zero to $E$, and there is no comparison between labels $n$ and $1$. Equal unnormalized masses give the same ratio after dividing the deleted mass by the common mass and the inversion mass by its square.

We also write $T_{\rm ho}$ for the supremum with $[c_{i-1},c_i)$ and $T_{\rm cl}=T$. All the finite lower bounds below have witnesses with distinct physical positions, where both conventions agree. The upper bounds for general shared atoms use closed cuts. For instance, put the first $n-1$ laws at zero and put the last law at zero and $-1$ with masses $1-\delta,\delta$, where $0<\delta<1$. Then $E=\delta$ and $T_{\rm ho}=1$. The uncorrected half-open ratio is unbounded as $\delta$ decreases to zero.

### 1.2. The formula

Throughout the paper put

$$
 B=\frac{n^2+2n-2}{4},\qquad \alpha=\frac2n,\qquad m_0=n-1,\qquad
 N_0=n+\mathbf1_{\{n\ {\rm odd}\}},\qquad
 \phi(k)=\frac{k}{k+1}\quad(k\in\mathbb Z_{\ge0}).
$$

For $N\ge N_0$ define

$$
 K=\left\lfloor\frac{N-N_0}{2}\right\rfloor
      =m_0q+h,\qquad 0\le h<m_0,\qquad
 A=(m_0-h)\phi(q)+h\phi(q+1),\qquad g=(q+1)(q+2).
\tag{F2}
$$

The letters $q,h$ always denote the quotient and remainder in this allocation when used together. Define the correction $\mathcal P$ as follows.

* For odd $n$, or for even $K$, put $\mathcal P=0$.
* For even $n$, odd $K$ and $h=0$, the integer $q$ is odd. Put
  $$
  \mathcal P=\frac{1}{(q+1)^2(A+q-1)}.
  $$
* For even $n$, odd $K$ and $h>0$, let $e$ be the even member of $\{q,q+1\}$. Put
  $$
  \mathcal P=\frac{1}{g^2\bigl(A+e^2/(1+e)\bigr)}.
  $$

Set $A_*=A-\mathcal P$ and $\mathcal C(n,N)=n^2/4+A_*/2$. In the first case $K=0$ is allowed, with $A=A_*=0$. The construction below also treats $q=0,h=1$ when $n$ is even, for which $A=\mathcal P=1/2$.

**Theorem 1 (large budgets and a general lower bound).** For every integer $n\ge5$,

$$
 \boxed{ C_{n,N}=\frac{n^2}{4}+\frac{A-\mathcal P}{2}
              \qquad(N\ge10^{24}n^6). }
\tag{F3}
$$

For every $N\ge N_0$ the right side is a lower bound. It can be strict for small budgets. The stated threshold is a sufficient quantitative range.

For fixed $n$, as $N$ tends to infinity,

$$
 \boxed{\displaystyle
 B-C_{n,N}=\frac{(n-1)^2}{N}+O_n(N^{-2}),\qquad
 \lim_{N\to\infty} N(B-C_{n,N})=(n-1)^2.}
\tag{F4}
$$

**Theorem 2 (finite and countable attainment).** For every finite $N\ge n$ the maximum in (F1) is attained with rational weights at distinct integer positions. It is strictly below $B$. A finite computation using rational linear systems and face enumeration determines it. Among purely atomic laws with at most countably many atoms the supremum is $B$, with no positive-energy equality. The same nonattainment holds if even one law is purely atomic. We give sharp restrictions on the atomic parts of arbitrary positive-energy equality cases in Section 11.

**Theorem 3 (small budgets).** For $n\ge5$,

$$
 \boxed{\displaystyle C_{n,n}=
 \begin{cases}
 9/2& n=5,\\
 18& n=9,\\
 50& n=15,\\
 \lfloor n/2\rfloor^2&\text{otherwise},
 \end{cases}
 \qquad C_{n,n+1}=C_{n,n+2}=\frac{n^2}{4}.}
$$

If no two consecutive labels both have non-Dirac laws, $R^2\le n^2E/4$ for arbitrary Borel probabilities. For every $n\ge5$ we have $C_{n,n+3}\ge n^2/4+1/4$ and the minimum budget giving strict excess over $n^2/4$ is exactly $n+3$. The exact value at that budget remains open here.

### 1.3. Plan of the proof

Expanding the jumps in label order preserves the original adjacent inversion events. The subsequent passage map puts each law on $[0,T]$ with density at most one and sends each labelled atom to an interval of the same length as its mass. In the expanded order the entire atom lies on one side of almost every expanded point of another label. Passage may remove inversions, and (F5) records the resulting loss. Near equality forces the new densities close to a chain of projected unit intervals. Each consecutive pair then has a short region of overlap, called a contact. We measure the cost of retaining whole atoms there. An atom extending far into the exclusive part of a label pays an extra cost, which allows us to reserve one atom for that exclusive part. The two sides of the fold give a further balance condition for even $n$. The discrete optimization and the construction use the same quadratic form.

Sections 2–4 include the background arguments needed for the unrestricted bound. Sections 5–9 prove Theorem 1. Sections 10–11 concern finite optimization and equality. Sections 12–16 prove Theorem 3 independently of the large-budget analysis.

## 2. Ordered words and passage coordinates

### 2.1. The exact finite word

For a finite family sort the labelled atoms by physical position, breaking ties by increasing label. Give the letters their atom masses. Then $T$ is the maximum weight of a weakly increasing subsequence of labels. Indeed, all atoms retained by a cut occur in such a subsequence. Conversely, for each $i<n$ use the largest position among chosen letters of labels at most $i$ as $c_i$, using $-\infty$ for an empty set. These closed cuts retain the whole chosen subsequence. This argument allows gaps in the list of surviving labels and any number of coincident endpoints.

Replacing the sorted positions by consecutive integers preserves this maximum and every strict adjacent inversion probability. In particular, two different labels at a tie introduce no inversion after separation. With distinct positions a cut between consecutive retained groups can be placed in an open gap, and several cuts can use the same gap. This gives the half-open assertion for the finite witnesses. Splitting one letter into consecutive copies of its own label with positive masses of the same total preserves both quantities. Hence one may require exactly $N$ letters for attainment if desired.

For an arbitrary ordered collection of retained portions of measures the same construction uses suprema of retained positions in place of maxima. It works on the extended line even if some suprema are infinite. In particular, the retention bounds for different runs of a sequence may be witnessed by different cuts.

### 2.2. Separating jumps for general laws

Write $p_i(x)=P_i(\{x\})$, $w(x)=\sum_i p_i(x)$ and $s_i(x)=\sum_{j\le i}p_j(x)$, with $s_0=0$. The union of the sets of atoms is countable and $\sum_x w(x)\le n$. Define

$$
 a(x)=x+\sum_{y<x}w(y),\qquad b(x)=a(x)+w(x).
$$

For $x<y$ we have $b(x)<a(y)$. At a sample $X_i=x$ put
$Z_i=a(x)+s_{i-1}(x)+U_i p_i(x)$ with independent uniform $U_i$ on $[0,1)$, independent of the samples. Write $Q_i$ for the new law. Each atom becomes Lebesgue measure on its own interval of the same length. The rest is carried by an injective map and has no atoms. Label order at a tie gives exact preservation of every adjacent inversion event.

The map $\pi(t)=\inf\{x:b(x)\ge t\}$ fixes both infinities by extension. For finite $t$ the limits of $b$ at the two ends, right continuity and the left limit $a(x)$ give a unique $x=\pi(t)$ with $a(x)\le t\le b(x)$. Thus $\pi(Z_i)=X_i$. Collapsing any ordered cuts for the $Q_i$ by $\pi$ sends each retained half-open piece into the corresponding closed piece. Conversely, for any original cuts use $a(c_i)+s_i(c_i)$ at a finite internal cut, and keep infinite cuts fixed. On a run of equal finite cuts this gives the successive intervals of the appropriate labels. At an upper endpoint of zero mass the exceptional event has probability zero for those fixed cuts. The half-open score of these lifted cuts equals the closed score of the original cuts. Both suprema are therefore equal. The maximum for the $Q_i$ exists by the recursion below, so a closed maximum exists for the $P_i$.

### 2.3. Densities bounded by one and the comparison loss

Put $F_i(t)=Q_i((-\infty,t))$ on the compact extended line. Define

$$
 G_1=F_1,\qquad
 G_i(t)=F_i(t)+\max_{s\le t}\{G_{i-1}(s)-F_i(s)\}
 \quad(2\le i\le n).
$$

Conditioning on the previous cut proves the recursion for the maximum score of the first $i$ labels ending at $t$. Continuity of each $F_i$ and uniform continuity on a compact interval after a monotone compactification give continuity of the running maxima. The maxima exist, including $s=t$, and $G_n(+\infty)=T$. We have $1\le T\le n$. Each $G_i-F_i$ is nondecreasing, and $G_i\ge G_{i-1}$.

Let $Y_i=G_i(Z_i)$. The preimage of a closed interval under $G_i$ is empty or a closed interval $[l,r]$. Its $Q_i$-mass is at most $G_i(r)-G_i(l)$ because $Q_i$ has no atoms. Interval covers therefore give a density $0\le f_i\le1$ on $[0,T)$ of total mass one. For any list of such densities let $\mathcal E(f)$ denote the sum of their adjacent inversion probabilities. Monotonicity and the inequalities between successive $G_i$ imply

$$
 Z_i\le Z_{i+1}\ \Longrightarrow\ Y_i\le Y_{i+1},
 \qquad E=\mathcal E(f)+\mathcal L,\qquad
 \mathcal L=\sum_{i<n}\Pr(Z_i>Z_{i+1},\ Y_i\le Y_{i+1})\ge0.
\tag{F5}
$$

On the open interval assigned to one atom of label $i$, only $F_i$ increases, with slope one. The functions $G_l$ for $l<i$ are constant there, by induction in the recursion. The running maximum in $G_i-F_i$ is constant there too. Thus that entire atom has an image interval of the same length under $G_i$, occupied at density one. Distinct atoms of one label have disjoint image interiors. In the purely finite case these intervals account for all the mass.

For two atoms of adjacent labels their comparison in the expanded order is constant almost surely on the product of their two intervals. In particular, if a positive-area portion of that product is inverted in the passage coordinates, the entire product was inverted before passage. The part of the product that is ordered after passage is then included in $\mathcal L$. The same statement holds with a fixed expanded point of the other label outside the first atom's interval, using a one-dimensional slice. This last observation will matter for equality with a nonatomic component.

## 3. Packing and separation of the scalar branches

### 3.1. Packing in either direction

Work on $[0,T)$ and use periodic arcs when describing the densities. All comparisons are still comparisons on the line. Replace label 1 by the uniform density on $[0,1)$ and label $n$ by the uniform density on $[T-1,T)$. These moves improve or preserve all initial-segment masses for the first label and final-segment masses for the last. Each move can only decrease the energy.

For an interior label $i$ write $H_j(x)=\int_0^x f_j$ for the current distribution functions. The two incident comparisons have cost $\int w_i f_i$, where
$w_i=1-H_{i-1}+H_{i+1}$. Its endpoint values are both one, so we may extend it periodically. If the preceding label occupies the unit arc $I=[a,a+1)\pmod T$, then $w_i'=f_{i+1}-\mathbf1_I$ almost everywhere. It decreases weakly on $I$ and increases weakly on the complementary arc. Let $r$ be the current mass of label $i$ in $I$ and put $h_T=(2-T)_+$. The complement has length $T-1$, so $h_T\le r\le1$. Fill the last $r$ units of $I$ and the first $1-r$ units of the complement. On each arc, subtract the value of $w_i$ at the dividing point from the integrand. The old density minus the new one has the sign of the resulting cost difference. Integration gives a nonnegative saving. Empty and full pieces need no dividing point. The new unit arc starts at $a+1-r$.

If instead the following label occupies $I$, the derivative is $\mathbf1_I-f_{i-1}$, and the same argument fills the first $r$ units of $I$ and the last $1-r$ units of the preceding complement. The new start is $a-1+r$.

Choose a free edge $k$, $1\le k<n$. Update labels $2,\ldots,k$ from the left, then $n-1,\ldots,k+1$ from the right. There may be no updates on one side. Record real starts $a_1=0$, $a_n=T-1$ before reducing modulo $T$, following the two rules above. For every edge put $r_i=a_i+1-a_{i+1}$. With $M=n-2$ and $S=\sum_{i\ne k}r_i$ we have

$$
 h_T\le r_i\le1\quad(i\ne k),\qquad
 Mh_T\le S\le M,\qquad r_k=n-T-S.
\tag{F6}
$$

Only $r_k$ is free to lie outside the indicated range. The same relations apply if we leave label 1 until last, pack from the right all the way down to label 2, and then replace label 1. Here $k=1$. The reversed procedure leaves label $n$ until last with $k=n-1$.

### 3.2. The free displacement

With independent uniform $U_i$ on $[0,1)$ write $Z_i'=a_i+U_i$, $N_i=\lfloor Z_i'/T\rfloor$ and $Y_i'=Z_i'-TN_i$. For all such pairs,

$$
 \mathbf1_{\{Y_i'>Y_{i+1}'\}}
 =\left\lceil\frac{Z_i'-Z_{i+1}'}{T}\right\rceil-N_i+N_{i+1}.
$$

The integer corrections telescope to zero because $N_1=N_n=0$ almost surely. Write
$\Phi_T(r)=\mathbb E\lceil(r-U-V)/T\rceil$ and $\Psi(z)=\Pr(U+V<z)$ for independent uniform $U,V$ on $[0,1)$. The function $\Psi$ equals $0,z^2/2,1-(2-z)^2/2,1$ on the successive ranges cut out by $0,1,2$. For $h_T\le r\le1$ the ceiling is the indicator of $U+V<r$ almost surely, hence $\Phi_T(r)=r^2/2$.

Write $n-S=jT+d$ with $j=\lfloor(n-S)/T\rfloor$ and $0\le d<T$. We have $\Phi_T(r+T)=\Phi_T(r)+1$. At $0\le d\le T$ the positive and negative contributions to $\Phi_T(d)$ have probabilities $\Psi(d)$ and $\Psi(2-T-d)$, by reflection in the unit square. If $E_{\rm pack}$ is the final energy, then

$$
\begin{aligned}
 E_{\rm pack}
 &=\frac12\sum_{i\ne k}r_i^2+j-1+\Psi(d)-\Psi(2-T-d)\\
 &\ge F_j(d):=\frac{S^2}{2M}+j-1+\Psi(d)-\Psi(2-T-d),
 \qquad S=n-jT-d .
\end{aligned}
\tag{F7}
$$

The lower estimate uses Cauchy–Schwarz. For any feasible $S$ equality in the estimate can be realized by taking all the ordinary displacements equal to $S/M$ and constructing the starts from the two ends. We need the estimate for each actual packing.

### 3.3. A uniform separation estimate

Put $R=n-T$ and $\kappa=10^{-4}$. We show that $R^2\le B E_{\rm pack}$ and that outside
$j=2,\ h_T\le d\le1$ we have the stronger bound $R^2\le(B-\kappa)E_{\rm pack}$. We also bound the boundary cases needed when a branch is extended to its endpoints. If $j=0$ then $d=n-S\ge2$, so only the flat case below is needed for that index.

**The quadratic range.** If $j\ge1$ and $h_T\le d\le1$, then
$F_j=S^2/(2M)+j-1+d^2/2$ and $jR=n(j-1)+S+d$. Cauchy–Schwarz gives

$$
 R^2\le K_jF_j,\qquad
 K_j=\frac{n^2(j-1)+2(n-1)}{j^2},\qquad
 Bj^2-n^2(j-1)-2(n-1)=(j-2)\bigl(B(j+2)-n^2\bigr).
\tag{F8}
$$

For $j=1$ the gap $B-K_1$ is $(n^2-6n+6)/4\ge1/4$. For $j\ge3$, $K_j$ decreases and $B-K_3=(n^2+10(n-1))/36>1/4$. At $j=2$ recall $\alpha=2/n$ and let $\mathbf r$ consist of the ordinary displacements together with $d$ at the free position. Now $2R=n+\sum_i\mathbf r_i$ and $E_{\rm pack}=1+\sum_i\mathbf r_i^2/2$. Expanding around $\alpha$ yields

$$
 \begin{aligned}
 4(B E_{\rm pack}-R^2)
 &=2B\sum_i(\mathbf r_i-\alpha)^2-
       \left(\sum_i(\mathbf r_i-\alpha)\right)^2\\
 &\ge\frac{n^2}{2}\sum_i(\mathbf r_i-\alpha)^2 .
 \end{aligned}
\tag{F9}
$$

This holds for $F_2$ as well upon replacing the ordinary entries by $S/M$. In particular $d=1$ gives $BF_2-R^2\ge n^2(1-\alpha)^2/8>1/40$. At $T\le2$, $d=h_T$ and $j=2$ we have $S=n-4+h_T$ and
$|S-M\alpha|+|d-\alpha|\ge n-6+6/n\ge1/5$.
Consequently $BF_2-R^2\ge n^2/(200(n-1))>1/40$. Whenever $BF-R^2\ge1/40$, the bound $R\le n$ implies
$B-R^2/F\ge B/(40n^2+1)>\kappa$.
These endpoint estimates also hold for the algebraic expressions when the ordinary displacements would be infeasible.

**The flat range.** For $2\le d\le T$ and $j\ge0$ we have
$F_j=S^2/(2M)+j$ and $0\le(j+1)R=nj+S+d-T\le nj+S$.
The coefficient from Cauchy–Schwarz is $(n^2j+2M)/(j+1)^2=K_{j+1}-2/(j+1)^2$. It is at most $B-\kappa$, including $j+1=2$.

**The negative correction.** Suppose $1\le T\le2$, $0\le d\le h_T$ and $j\ge1$. In this paragraph use $h'=2-T$ and $\lambda=n-2j$. Then $R=M+h'$, $S=\lambda+jh'-d$ and

$$
 F_j=\frac{S^2}{2M}+j-1+h'd-\frac{(h')^2}{2}
    =\frac{(S-Mh')^2}{2M}
       +\frac{M+(h')^2-\lambda(1-h')^2}{2}.
$$

If $\lambda\le0$, use $(M+h')^2\le(M+1)(M+(h')^2)$ and $2(M+1)\le B-\kappa$. Otherwise $\lambda\ge1$. Put $h_0=\lambda/(n-j-1)$, so $0<h_0\le1$. For $h'\le h_0$ the identity
$S-Mh'=\lambda-(n-j-1)h'+h'-d$ shows that the smallest square occurs at $d=h'$. The quadratic endpoint estimate applies there. For $h'\ge h_0$ discard the square and subtract $(M+h')^2/(B-\kappa)$ from the remaining term. This difference is concave in $h'$, as its quadratic coefficient is $(1-\lambda)/2-1/(B-\kappa)$. At $h'=h_0$ the discarded square vanishes for $d=h_0$, and at $h'=1$ use $2(M+1)\le B-\kappa$. Both endpoints are nonnegative, including when they coincide.

**The other range.** For $j\ge1$ and $1\le d\le\min(2,T)$,
$F_j=(n-jT-d)^2/(2M)+j-(2-d)^2/2$ is concave in $d$. At $d=1$ use the quadratic endpoint estimate. At $d=2$ use the flat estimate. When $T<2$, the right endpoint satisfies $F_j(T)=F_{j+1}(0)$, as follows by using $\Psi(T)=1-h_T^2/2$. The negative-correction argument includes this formal index. These checks work on the full interval even if feasibility restricts its interior. They include $T=1$ and $T=2$. At $T=n$ the inequality is immediate.

Combining the cases with (F5) and the replacements proves $R^2\le BE$ for all the laws in Section 1. At $E>0$, equality forces every packing to have

$$
 j=2,\quad \mathbf r_i=\alpha\ \ (1\le i<n),\quad
 T=T_*:=\frac n2-1+\frac1n,\qquad
 E=E_*:=1+\frac{(n-1)\alpha^2}{2}=\frac{4B}{n^2}.
\tag{F10}
$$

Indeed a packing of zero energy would force $R=0$, which cannot give positive-energy equality. The index and the ordinary and reduced free displacements are unique by separation and (F9). The next section recovers the original passage densities as well. This uniqueness concerns passage coordinates. Physical maximizers need not be unique.

## 4. From a near maximum to short lifted intervals

### 4.1. The relative error and uniformity of packing

For the rest of the upper-bound argument take $E>0$ and write

$$
 C=\frac{R^2}{E},\quad
 \epsilon=\sqrt{B-C},\quad
 \rho=10^3\epsilon,\quad
 \mathcal D=E-\frac{R^2}{B}=\frac{\epsilon^2}{B}E .
$$

We work in the range $\epsilon\le4\cdot10^{-12}/n^2$. It includes exact equality. Section 8 verifies this hypothesis for any possible competitor at the threshold in (F3). Since $C\ge n^2/4$, $R\le n$ gives

$$
 E\le4,\qquad
 0\le\mathcal L\le\mathcal D\le16\epsilon^2/n^2,\qquad
 0\le E-E_{\rm pack}\le\mathcal D,\qquad
 \frac{R^2}{E_{\rm pack}}\ge C>B-\kappa .
\tag{F11}
$$

The ratio comparison uses $E_{\rm pack}\ge R^2/B>0$. Every intermediate saving is at most $\mathcal D$. By Section 3 all such packings are in the quadratic range with $j=2$. Formula (F9) gives

$$
 \|\mathbf r-\alpha\mathbf1\|_2\le \sqrt{32}\,\epsilon/n,\qquad
 \sum_i|\mathbf r_i-\alpha|\le6\epsilon/\sqrt n,\qquad
 |T-T_*|\le3\epsilon/\sqrt n .
\tag{F12}
$$

In particular the relative error of each displacement is at most $3\epsilon$, and the absolute error in $T$ divided by $\alpha$ is at most $3\sqrt n\,\epsilon/2$. These are estimates at the scale of a contact. A bound on the absolute error alone with no comparison to $1/n$ would not suffice for the counting argument.

Let $b=1-\alpha$ and $a_i^*=(i-1)b$. Add $T$ to all starts on the right of the free edge. Since the old free displacement was $T+d$, the resulting starts $a_i'$ satisfy

$$
 a_i'=\sum_{l<i}(1-\mathbf r_l),\qquad
 a_n'=2T-1,\qquad |a_i'-a_i^*|\le 6\epsilon/\sqrt n .
\tag{F13}
$$

In the next estimates we project onto the circle of circumference $T$. We use as reference starts $a_i=a_i^*$ for $i<n$ and $a_n=2T-1$. Put $J_i=[a_i,a_i+1)$ in lifted coordinates and use the same notation for its projection when integrating on the circle. The reference intervals lie in $[0,2T]$ and have injective projections up to endpoints. We will repeatedly use

$$
 T_*-(2-\alpha)=\frac{n^2-6n+6}{2n}\ge1/10,\qquad
 1/2-\alpha\ge1/10,\qquad
 \rho\le4\cdot10^{-9}/n^2.
$$

### 4.2. Leaving each particular label to the last step

For each interior $i$, first pack both sides towards $i$ without touching it. Pack $i$ last using its left neighbor, with free edge $i$. For $i=1,n$ use the corresponding last endpoint replacement in Section 3.1. These are separate comparison procedures for each $i$. In each procedure the density just before the last update of $i$ is its original density $f_i$.

Let $J'$ be that last packed interval and $w$ the one-label cost at the last step. Write $\sigma=\int_{(J')^c} f_i$. For interior $i$ take the start of $J'$ as local origin. In these coordinates the neighbors start at $-1+r_L$ and $1-r_R$, where $r_L=\mathbf r_{i-1}$ and $r_R=\mathbf r_i$. On $[0,1]$ the cost decreases, is constant, then increases, with its extreme endpoint values differing by $|r_L-r_R|$. More explicitly, the derivative is $-1$ on $(0,r_L)$, zero to $1-r_R$, and $1$ from there to $1$. The other parts of the neighboring arcs stay outside $(0,1)$ by (F12) and the margin $T_*-(2-\alpha)$. On the complement, parametrized by $1<x<T$, the positive derivative comes from $x<2-r_R$ and the negative one from $x>T-1+r_L$. If these portions overlap the derivatives cancel there. Thus the cost rises with slope one for at least $1/25$ from the left endpoint of this complement and falls with slope minus one for at least $1/25$ up to the right endpoint. Between the two ramps it is constant. Indeed the available initial and terminal lengths are bounded below by the minimum of $1-r_L,1-r_R,T-2+r_L,T-2+r_R$, which exceeds $1/25$.

Take the larger of the two endpoint costs as a level. The cost inside is at most that level, and outside it exceeds the level by at least the circular distance to $J'$ truncated at $1/25$, minus $|r_L-r_R|$. For an endpoint replacement use $H_2$ at label 1 and $1-H_{n-1}$ at label $n$. The packed neighbor at label 1 starts at $1-\mathbf r_1$ and ends at $2-\mathbf r_1<T$. The cost rises for at least $1/25$ after 1. Reflection gives the other endpoint. In these cases one may use the cost at the interior dividing point with no endpoint error.

At most $2s$ mass outside $J'$ lies within circular distance $s$ of it, since $f_i\le1$. Subtract the level in the last replacement and set $s=\min(\sigma/4,1/25)$. The saving satisfies

$$
 \mathcal D\ \ge\ \int w(f_i-\mathbf1_{J'})
 \ \ge\ \sigma\left(\frac{s}{2}-12\epsilon/n\right).
\tag{F14}
$$

If $\sigma>200\epsilon/n$ and $s=\sigma/4$ the right side exceeds $16\epsilon^2/n^2$. The alternative $s=1/25$ would imply $\sigma\ge4/25$ and gives the same contradiction. Thus $\sigma\le200\epsilon/n$, also when $\epsilon=0$.

The symmetric difference of two projected unit intervals has length at most twice the difference of their real starts. By (F13),

$$
 \|f_i-\mathbf1_{J_i}\|_1\le 400\epsilon/n+12\epsilon/\sqrt n
       \le \rho/2\qquad(1\le i\le n).
\tag{F15}
$$

In particular at positive-energy equality the original passage densities agree almost everywhere with the reference arcs. For later comparisons we may translate a reference neighbor so its start differs from the current reference start by exactly $b$ in the appropriate direction. This costs at most $12\epsilon/\sqrt n$ more in $L^1$, still leaving the bound $\rho$.

### 4.3. Removing the part outside the short intervals

Let $\eta=1/100$. Define the good window $J_i^+$ to be
$[a_i-\eta,a_i+1+\eta]\cap[0,2T]$, and identify its projection with it whenever lifting a point. Each window has length less than $T$. At the first and last labels the clipping at the ends is essential. Put

$$
 B_i=\int_{[0,T)\setminus \operatorname{proj}J_i^+} f_i,\qquad
 \mathcal B=\sum_i B_i,\qquad
 \bar f_i=f_i\mathbf1_{\operatorname{proj}J_i^+}.
\tag{F16}
$$

Make a probability density $g_i$ by putting the missing mass $B_i$ into the holes of the reference arc $J_i$, keeping the density at most one. This is possible since $J_i$ has length one and $\bar f_i$ has total mass $1-B_i$. One can take a constant fraction of the available density $1-\bar f_i$ there, with zero addition when $B_i=0$. This operation reduces the $L^1$ distance from the original density $f_i$ to $\mathbf1_{J_i}$ by exactly $2B_i$, with equality of the old and new distances when $B_i=0$. In the finite case it leaves each original good interval filled exactly as before, up to null sets.

Perform the changes successively. For a reference arc the ideal neighbors translated to steps $\pm b$ give the cost profile in Section 4.2 with equal endpoint values. The difference between any cost outside $J_i^+$ and any cost in $J_i$ is at least $\eta$ for this profile. At the two ends this follows from the one-sided dividing point estimate. Every neighbor, already changed or still original, is within $\rho$ in $L^1$ of the corresponding ideal neighbor by (F15) and the translation estimate. Hence the actual cost changes by at most $2\rho$ at each of the two locations. Moving the missing mass saves at least $(\eta-4\rho)B_i$. In particular,

$$
 \boxed{\displaystyle
 E\ \ge\ \mathcal E(g)+\mathcal L+(\eta-4\rho)\mathcal B,\qquad
 \eta-4\rho>0 .}
\tag{F17}
$$

The modified densities are a device for the lower bound on energy. We count atoms only in the original good intervals. We will use the term in $\mathcal B$ to pay for the missing portions in that count.

## 5. Localizing the comparisons

### 5.1. Lifting and the strips between consecutive labels

Lift $g_i$ and its original subdensity $\bar f_i$ into $J_i^+$, keeping the same notation for the lifted densities. Projection is injective on this window, so the $L^1$ estimate against the reference interval is unchanged by the lift. Write $Z_i''$ for independent samples from the lifted $g_i$, and $N_i=\mathbf1_{\{Z_i''\ge T\}}$ for their pass numbers. Every pair of adjacent windows spans at most $2-\alpha+2\eta+2|T-T_*|<T$. The first label is wholly in the first pass and the last wholly in the second. For each pair the inversion after projection is the inversion before projection plus $N_{i+1}-N_i$, by comparing the cases of equal and different passes. Consequently

$$
 \mathcal E(g)=1+\sum_{i<n}\Pr(Z_i''>Z_{i+1}'').
\tag{F18}
$$

Choose separating points $w_1=0,\ w_n=2T$ and $w_i=a_i+1/2$ for $1<i<n$, except that for odd $n=2m+1$ put $w_{m+1}=T$. At the reference length $T_*$ the latter is the midpoint of the middle interval. For even $n=2m$, $T_*$ is the midpoint of the overlap between labels $m$ and $m+1$.

Label $i$ lies between the neighboring separating points where they exist. In particular the support of $g_{i+1}$ begins after $w_i$, and that of $g_i$ ends before $w_{i+1}$. For interior points this follows from the gap $b-1/2\ge1/10$, decreased by at most $\eta+4|T-T_*|$. At the two outside endpoints only weak inequalities are needed. Thus an inversion on edge $i$ before projection uses two points of $[w_i,w_{i+1}]$. We call this interval the strip of edge $i$. All strips lie in one pass each, except the middle strip when $n$ is even. In that case divide it at $T$ into two strips of a single pass. Intervals used for integration can be made half-open throughout.

For any single-pass strip of length $\ell$ let $x$ and $y$ be the masses of its earlier and later label there, in label order, and put
$s=x+y-\ell$. The letter $s$ here denotes the width of the contact measured by the excess of mass over length. For an undivided edge write $d_i=s$. For the divided edge put $u=s$ on its first pass, $v=s$ on its second pass and $d_m=u+v$. All the mass of each lifted label occurs in its incident strips, with the endpoint labels in just one strip. It follows that

$$
 \sum_{i<n}d_i=n-2T,\qquad
 |d_i-\alpha|\le 20\rho,\qquad
 |u-\alpha/2|,\ |v-\alpha/2|\le 10\rho
 \quad\text{when the split occurs}.
\tag{F19}
$$

Here are explicit checks on these error allowances. At $T_*$ with the reference indicators the excess on an ordinary strip is the length $\alpha$ of the overlap. The two middle excesses for even $n$ are $\alpha/2$. Moving from $T_*$ to $T$ moves either strip endpoint by at most $2|T-T_*|$. Of the lifted reference intervals only the last is translated, by $2(T-T_*)$. The mass of either label in any strip therefore changes by at most $8|T-T_*|+\rho/2$, by (F15), and its length by at most $4|T-T_*|$. The resulting change in the excess is at most $20|T-T_*|+\rho\le10\rho$, including when $\rho=0$. In particular every single-pass width $s$ is positive and at least $0.9/n$.

### 5.2. The two passes of the middle strip

For even $n$ let $x_1,y_1$ be the earlier and later masses on the first part of the middle strip, of length $\ell_1=T-w_m$. Use $x_2,y_2$ and $\ell_2=w_{m+1}-T$ on the second. Define

$$
 r_0=\ell_1-x_1,\qquad s_0=\ell_2-y_2,\qquad
 y_1=u+r_0,\qquad x_2=v+s_0.
$$

Both $r_0$ and $s_0$ are nonnegative by the density cap. For the reference indicator densities at $T=T_*$, the earlier label fills the first part of the middle strip and the later label fills the second, so both defects vanish. For the actual densities the estimates in Section 5.1 give $0\le r_0,s_0\le10\rho$. An inverted pair using different parts of the middle strip must use the earlier label on the second pass and the later label on the first. Its entire contribution is
$x_2y_1=uv+v r_0+u s_0+r_0s_0$.
There is no other cross-pass inversion in the lifted coordinates.

### 5.3. The mandatory triangle

On a single-pass strip use the earlier mass measured from the right, denoted by $\xi\in[0,x]$, and the later mass measured from the left, denoted by $\upsilon\in[0,y]$. These coordinates have ordinary Lebesgue measure. For example, use generalized inverses of the integrated densities in the indicated directions. Endpoints of flat portions can be fixed arbitrarily on a null set. If the corresponding real positions satisfy $z\le z'$, then
$x-\xi\le z-\inf I$ and $y-\upsilon\le\sup I-z'$ for the strip $I$, by the density cap. Hence $\xi+\upsilon\ge s$. In particular $\xi+\upsilon<s$ forces an inversion. Since $s\le\min(x,y)$, this triangle has area $s^2/2$.

Let $W_I$ be the inversion mass within this strip in the lifted $g$ variables. Let $\mathcal L_I$ be the part of (F5)'s loss for the corresponding edge in which both original good points lift into this strip. These events are disjoint for the two parts of the same edge. They use only original mass. Put
$X_I=W_I+\mathcal L_I-s^2/2\ge0$.
Define $\Gamma=v r_0+u s_0+r_0s_0$ when $n$ is even, and $\Gamma=0$ otherwise. The triangle terms on the two middle strips and the product $uv$ combine to $d_m^2/2$. Therefore

$$
 \begin{aligned}
 E&\ge 1+\frac12\sum_{i<n}d_i^2+\Gamma+
                  \sum_I X_I+(\eta-4\rho)\mathcal B,\\
 \sum_I X_I+(\eta-4\rho)\mathcal B&\le\mathcal D .
 \end{aligned}
\tag{F20}
$$

For the second line use $2R=n+\sum d_i$ and Cauchy–Schwarz, which give $R^2\le B(1+\sum d_i^2/2)$ without any sign requirement on the $d_i$. In particular $X_I\le\mathcal D$ and $\mathcal B\le 200\mathcal D$. The weaker local estimate that the added mass of either label in any strip is at most $\rho$ also follows from (F15).

## 6. Counting whole atoms at a contact

We now assume a purely finite family. The point of this step is to count intervals contributed by the physical atoms, allowing some of an atom to lie outside its good window. No part supplied in (F16) can be charged as a new atom.

### 6.1. Single-pass lists

In each label and each pass, list the positive-length intersections of its original image intervals with the good window in that pass, in increasing lifted order. Each is an interval, since the intersection in a fixed pass is the intersection of two intervals on the physical passage line $[0,T)$. Different entries have disjoint interiors. If a single original interval met both pass portions in positive length, it would cover the gap between their projections. The length of that gap is at least $T-1-2\eta>1/2$, all outside the good window. This contradicts $B_i\le\rho$. Thus one original atom contributes to at most one list, though its entry in that list may meet two incident strips. Endpoints of measure zero never create entries.

On a strip, the mass coordinates of the original good pieces are intervals even after the holes are filled. On each such interval the density is already one. Call the complements in the respective mass axes the added parts, of lengths $\delta_x,\delta_y$. We have $\delta_x,\delta_y\le\rho$, and
$\sum_I(\delta_x+\delta_y)=\mathcal B$.
If $x'=x-\delta_x,\ y'=y-\delta_y$, then $x',y'\ge s-\rho$. In particular the valid comparison with a product is one-sided,

$$
 (s^2-x'y')_+\le 2s\rho .
\tag{F21}
$$

For $\rho\le s$ use $(s-\rho)^2$ as lower bound for the product. If $\rho>s$ the estimate follows from nonnegativity. There is no corresponding need for an absolute difference estimate. In the sharper argument below the two added lengths are kept separate.

### 6.2. A rectangle estimate with the missing mass retained

Consider the earlier label first. Intersect its original good mass intervals with $[0,s]$ on the $\xi$-axis. Write $[a_l,a_l+t_l]$ for the positive-length intersections in increasing order, $1\le l\le p$. Thus $\sum_l t_l\ge s-\delta_x>0$. Let $t_{\max}=\max_l t_l$. For the last interval let $L$ be the length of its continuation in the original good interval beyond $s$ in this strip, setting $L=0$ if it stops at or before $s$.

For any later original good mass coordinate $\upsilon<s-a_l$, a positive part of the earlier interval is forced to invert against it, since $\xi+\upsilon<s$ near $a_l$. The order is constant on the entire physical atom pair. Both good pieces under discussion are in the same pass, so comparison of passage coordinates there is comparison of lifted positions. The rectangle on the earlier interval and these later original coordinates is therefore all counted by $W_I+\mathcal L_I$. The part already counted in the mandatory triangle is counted only once.

Above the diagonal $\xi+\upsilon=s$ the portion for the $l$-th interval has area at least $t_l^2/2$ minus $t_l$ times the added later mass in $[s-a_l-t_l,s-a_l]$. Those reflected intervals have disjoint interiors. If $L>0$ then $a_p+t_p=s$, and the continuation contributes at least $L(t_p-\delta_y)_+$ outside the triangle. All these contributions use disjoint earlier coordinates. Consequently

$$
 X_I\ \ge\ \frac12\sum_{l=1}^p t_l^2-
                  t_{\max}\delta_y+L(t_p-\delta_y)_+ .
\tag{S1}
$$

The last term is used only when the final active interval really continues in this strip. The analogous estimate on interchanging the labels and reflecting the mass coordinates uses the same $X_I$. We take the stronger of the two bounds and never sum them for one strip.

By (F20) and (S1),
$t_{\max}^2/2-t_{\max}\delta_y\le\mathcal D$, so
$t_{\max}\le2\delta_y+\sqrt{2\mathcal D}\le3\rho$.
Equality $\rho=0$ is impossible for a finite list because $s>0$. For $\rho>0$, $s\ge0.9/n$ and $\rho\le4\cdot10^{-9}/n^2$ imply
$p\ge(s-\rho)/(3\rho)>10$ and $s/(p-1)\le8\rho$. Indeed $(p-1)3\rho\ge s-4\rho\ge s/2$.

We may use $p'=p$ without restriction. We may instead use $p'=p-1$ if $L\ge1/25$. In both cases,

$$
 X_I\ge \frac{s^2}{2p'}-12\rho(\delta_x+\delta_y).
\tag{S2}
$$

For $p'=p$ use Cauchy–Schwarz on all the $t_l$. For $p'=p-1$ the sum of the first $p-1$ lengths is at least $s-\delta_x-t_p$. The inequality $(s-z)_+^2\ge s^2-2sz$ gives a loss at most $(s/p')(\delta_x+t_p)$. Since $L\ge1/25>8\rho\ge s/p'$, the continuation term pays for $(s/p')(t_p-\delta_y)_+$. The remaining losses are at most $8\rho(\delta_x+\delta_y)+3\rho\delta_y$. This proves (S2), including $t_p\le\delta_y$. Exactly the same deduction works from the other mass axis.

### 6.3. Reserving one atom in each exclusive portion

For each label in each pass with a positive reference portion, consider its full list from Section 6.1. An incidence with a contact uses an initial or a terminal segment of this list, according to whether the active mass of length $s$ is measured from the left or the right. An additional portion at the fold for even $n$ may have just one incident contact and no exclusive mass.

We give the details justifying the count. Within an incident strip, the active part is the outermost mass of length $s$ on that side of the label. If the label has two incidences in that pass, they are on opposite sides of $w_i$. In the ideal geometry there is mass $1/2-\alpha$ between each active part and $w_i$ for an interior unsplit side. At the even middle label $m$ on the first pass, the right strip mass is $1/2-\alpha/2$ and its active length is $\alpha/2$, giving the same difference. Label $m+1$ on the second pass is its reflection. At the odd middle label the separating point is the fold, giving the same difference on each of its two passes. For the first and last labels the one-sided difference is $1-\alpha$. These are all sides on which an exclusive portion is required. In the actual geometry the strip masses differ from those at the reference length by at most $8|T-T_*|+\rho/2$, and the active lengths by at most $10\rho$. Even after deleting at most $\rho$ of added mass, each indicated intervening part has original good mass greater than $1/25$. This also proves that each required list is nonempty.

Let $s_{\rm list}$ be its number of entries and $p,q'$ the numbers used at the two outer ends, putting a missing count equal to zero. The two active parts are separated in the mass coordinate. The original intervals in the list are ordered and disjoint. At most one interval can meet both active parts, so

$$
 p+q'\le s_{\rm list}+1.
\tag{S3}
$$

This statement is applied separately on each pass. It allows an interval to run through a separating point and to participate on both sides.

* If $p+q'\le s_{\rm list}-1$, reserve one unused entry with no change of the counts.
* If $p+q'=s_{\rm list}$, no interval meets both parts, and every entry meets one. Indeed, a shared interval would make the initial and terminal segments cover the list with an overlap and give sum $s_{\rm list}+1$. An active entry from either end could extend across $w_i$. To account for this possibility, consider the entire interval between the two active parts, or the entire remainder on a one-sided list. Only the two innermost active entries can extend into it. If both are present, the entry from the left fills the intervening original mass on the left up to their division, and the entry from the right fills it on the right after that division. If the division is to the right of $w_i$, the left entry covers all intervening original mass up to $w_i$. If it is to the left, the right entry does so from the other end. A gap between the entries consists only of added mass in mass coordinates, and one may put the division anywhere in that gap. Thus on at least one side the continuation in its own strip is greater than $1/25$. On a one-sided list the last active entry alone has this continuation. Apply (S2) with a decrease of one on the side so obtained.
* If $p+q'=s_{\rm list}+1$, one entry runs through both active parts. It covers the intervening original mass on both sides of $w_i$. Each of its two continuations within its own strip is greater than $1/25$. Apply the decrease on both sides. These two estimates use disjoint strips.

In the middle case, the assertion about covering an entire side is conditional on the location of the division. We use only the guaranteed side. No decrease is applied merely because an atom touches an endpoint.

In the reference geometry, for odd $n$ the fold lies in the exclusive interval of the middle label, whose two pass lists each need one reserved entry. Every other label needs one. For even $n$ the fold lies in the contact of labels $m,m+1$. Label $m$ needs a reservation on its first pass and label $m+1$ on its second. Their other portions are used without any reservation or decrease. Every remaining label needs one. To check that these cases exhaust the windows, at $T_*$ the odd central start is $T_*-1/2$, with the preceding end and following start at distances $1/2-\alpha$ from the fold. In the even case the two central starts are $T_*-1+\alpha/2$ and $T_*-\alpha/2$. The remaining intervals stay farther than $\eta+4|T-T_*|$ from the fold. A window for a middle label can have a portion on the opposite pass even for very small $\alpha$ because it was enlarged by $\eta$. It still contributes only to its designated middle strip there. The estimates on masses ensure the positive active lengths used above.

After these conditional decreases, take $k_I$ to be the smaller of the two resulting counts for strip $I$. Each remaining count is at least two by the bound following (S1). The sum of the two counts over all strips is at most the total number of original entries minus $N_0$. By (S2),

$$
 \boxed{\displaystyle
 2\sum_I k_I\le N-N_0,\qquad
 X_I\ge \frac{s^2}{2k_I}-12\rho(\delta_x+\delta_y).}
\tag{F22}
$$

The accounting includes atoms shared by both contacts of a label, the extra exclusive portion at an odd fold, and the two end labels. It never treats two parts of the same atom as two independent budget units.

### 6.4. Summing the estimates

The sum of all errors in (F22) is at most $12\rho\mathcal B$. Since $\eta-16\rho>0$, (F20) gives

$$
 E\ge 1+\frac12\sum_{i<n}d_i^2+
       \frac12\sum_I\frac{s_I^2}{k_I}
       +\Gamma+(\eta-16\rho)\mathcal B,\qquad
 \sum_I k_I\le K .
\tag{F23}
$$

Here $s_I$ is the single-pass width of strip $I$. In particular the density inserted during the comparison has incurred no additional atom count. Keeping the loss in (S1) proportional to the actual added mass is what makes the final bound exact.

## 7. The balance at an even fold

For odd $n$ write $k_i=k_I$ for each edge. In this case (F23) gives directly
$E\ge1+\tfrac12\sum_i d_i^2/\phi(k_i)$.
For even $n=2m$ let $k_i=k_I$ for $i\ne m$, and let $a$ be the count on the second middle strip, of width $v$, and $b'$ the count on the first, of width $u$. Thus $k_m=a+b'$. These counts are attached to their indicated widths throughout the argument. Write

$$
 D_L=\sum_{i<m}d_i,\qquad D_R=\sum_{i>m}d_i .
$$

On the first pass, the sum of the excesses is $D_L+u$. Its total mass is $m-x_2+y_1$, since only labels $m,m+1$ are split. On the second pass the total mass is $m+x_2-y_1$. Subtracting the capacity $T$ of each pass and using $x_2=v+s_0$ and $y_1=u+r_0$ gives

$$
 \begin{aligned}
 D_L+u&=m-T-x_2+y_1,\qquad D_R+v=m-T+x_2-y_1,\\
 D_L+v&=m-T+r_0-s_0,\qquad D_R+u=m-T+s_0-r_0 .
 \end{aligned}
\tag{F24}
$$

These identities use the two capacities separately. There is no assumption that the original middle masses fill the neighboring portions completely.

Define $v'=v-r_0+s_0$ and $u'=u+r_0-s_0$. Both are positive by (F19) and $r_0,s_0\le10\rho$. Their sum is unchanged, and $D_L+v'=D_R+u'=m-T$. We claim

$$
 \frac{(v')^2}{2a}+\frac{(u')^2}{2b'}
 \le \frac{v^2}{2a}+\frac{u^2}{2b'}+v r_0+u s_0+r_0s_0 .
\tag{F25}
$$

If $r_0>s_0$, let $z=r_0-s_0$. The $v$ term decreases, and the increase in the $u$ term is at most $z(u+z/2)/b'$. We have $b'\ge2$ and
$(u+z/2)/2\le(1/n+15\rho)/2<1/n-10\rho\le v$.
Thus this increase is strictly less than $v r_0$. If $s_0>r_0$, interchange the roles and use $a\ge2$ to obtain a strict bound by $u s_0$. When the two defects coincide the left-hand change is zero. This proves the absorption, with strict slack whenever either defect is positive.

Drop the primes from the adjusted widths. For a vector of widths $x$ write $L(x)$ for their sum, counting $u$ and $v$ separately in the even case. Define

$$
 \begin{aligned}
 Q(x)&=\sum_{i<n}d_i^2/\phi(k_i)
                      &&(n\ {\rm odd}),\\
 Q(x)&=\sum_{i\ne m}d_i^2/\phi(k_i)
              +(u+v)^2+v^2/a+u^2/b'
                      &&(n=2m),\\
 B_0(x)&=D_L-D_R+v-u &&(n=2m).
 \end{aligned}
\tag{S4}
$$

We use $B_0(x)=0$ only in the even case. The letter $B_0$ denotes a linear functional. The unrestricted sharp constant remains $B$. We have proved

$$
 E\ge1+Q(x)/2,\qquad
 R=(n+L(x))/2,\qquad B_0(x)=0\ \text{if } n\text{ is even}.
\tag{F26}
$$

For later constructions, a coordinate with count zero is required to have width zero and its quotient in the quadratic form is omitted. All counts entering (F25) from the upper-bound argument are at least two. The lower-bound construction imposes its balance from the beginning and never needs (F25) for a zero count.

## 8. Integer allocation and the exact upper bound

### 8.1. The quadratic optimization

Let $A_k=\sum_{i<n}\phi(k_i)$. Without the balance constraint the squared dual norm of $L$ for $Q$ is $A_k$. For odd $n$ this follows by diagonal inversion. For even $n$, in the order $(v,u)$, the inverse of the central matrix is

$$
 W=\begin{pmatrix}a&0\\0&b'\end{pmatrix}
   -\frac1{1+s}\binom{a}{b'}(a,b'),\qquad s=a+b'.
$$

The formula follows by multiplication for positive counts and by restriction to the available coordinates for zero counts. In particular $(1,1)W(1,1)^\top=s/(1+s)$.

Let $L_k=\sum_{i<m}\phi(k_i)$, $R_k=\sum_{i>m}\phi(k_i)$, $\Delta=a-b'$. In the metric on linear functionals given by the inverse of $Q$, the mixed product of $L$ and $B_0$ and the squared norm of $B_0$ are, respectively,

$$
 H_k=L_k-R_k+\frac{\Delta}{1+s},\qquad
 J_k=L_k+R_k+s-\frac{\Delta^2}{1+s}
     =A_k+\frac{s^2-\Delta^2}{1+s}.
$$

If some count is positive then $A_k>0$ and $J_k\ge A_k$. For even $n$ take $\lambda=H_k/J_k$ when $J_k>0$. The squared dual norm of $L-\lambda B_0$ is $A_k-H_k^2/J_k$. For odd $n$ set $\lambda=0$ and use $L$ alone. Define

$$
 A_k^*=\begin{cases}
 A_k&n\ \text{odd},\\
 A_k-H_k^2/J_k&n\ \text{even},\ J_k>0,\\
 0&n\ \text{even},\ J_k=0 .
 \end{cases}
 \qquad
 L(x)^2\le A_k^* Q(x)\quad\text{on the allowed subspace}.
\tag{F27}
$$

For $J_k=0$ take $\lambda=0$ without forming a quotient. In that case all coordinates are absent. The estimate also covers $A_k^*=0$ with $J_k>0$. Cauchy–Schwarz applied to $(n,\sqrt{2A_k^*})$ and $(1,\sqrt{Q(x)/2})$ now gives

$$
 \frac{R^2}{E}\le\frac{n^2}{4}+\frac{A_k^*}{2}.
\tag{F28}
$$

This estimate does not require an optimizing vector to have nonnegative coordinates. For the specific allocations in Section 9 we will exhibit nonnegative optimizing vectors.

### 8.2. Allocation for large budgets

In this subsection $q\ge 10n$, which follows from $N\ge10^{24}n^6$. The increments
$\phi(t+1)-\phi(t)=1/((t+1)(t+2))$ are strictly decreasing. At fixed sum $K$ a transfer from a largest entry to a smallest one improves the sum when the two differ by at least two. Thus $A_k\le A$, with equality only when the entries are $q$ or $q+1$ and exactly $h$ entries are larger.

If the available sum is at most $K-1$, the maximum loses at least $1/((q+1)(q+2))$ relative to $A$, by comparing the balanced allocations at $K-1,K$. If the sum equals $K$ but is unbalanced, consider the last transfer before a balanced allocation. The two resulting entries are in $\{q,q+1\}$. For resulting entries $q,q$ the gain is $2/[q(q+1)(q+2)]$. For $q+1,q+1$ it is $2/[(q+1)(q+2)(q+3)]$. For $q,q+1$ the gain is $1/[q(q+1)]-1/[(q+2)(q+3)]$, at least as large as the latter bound. Hence in either nonoptimal case,

$$
 A-A_k\ge \frac{2}{(q+1)(q+2)(q+3)}
 >\frac1{q(q+1)^2}\ge\mathcal P .
\tag{F29}
$$

The strict inequality follows from $(q+2)(q+3)<2q(q+1)$. For the last inequality in the odd-$K$, $h=0$ case use $A\ge1$. When $h>0$ and the correction is present, $A+e^2/(1+e)\ge q$ since $e\ge q$ and $A\ge1$. Thus no gain in the balance correction can compensate for an unbalanced allocation.

For odd $n$ no correction is needed. For even $n$ and a balanced allocation let $z$ be the number of larger entries on the left minus their number on the right, omitting the central count. Then $L_k-R_k=z/g$. If the central count is $s$, we have

$$
 gH_k=z+\gamma_s\Delta,\qquad
 \gamma_q=q+2,\quad \gamma_{q+1}=q+1,\qquad |z|\le m-1 .
$$

If $K$ is even, zero is a lower bound on the correction, and Section 9 achieves it. If $K$ is odd and $h=0$, all entries are $q$ and $\Delta$ is odd. The numerator $H_k^2$ is smallest at $|\Delta|=1$, where $J_k$ is largest and equals $A+q-1$. This gives exactly $\mathcal P$.

If $K$ is odd and $h>0$, the choice $\Delta=0$ requires $s=e$. The other $2(m-1)$ counts then have odd sum, so $z$ is odd. Its smallest possible absolute value is one, giving $\mathcal P$. For $\Delta\ne0$, $|gH_k|\ge q+1-(m-1)>2$ and $J_k\le A+q+1\le2q$. Since $A+e^2/(1+e)\ge q$, the correction is strictly larger than $\mathcal P$. We conclude that $A_k^*\le A_*$ in every case in this range.

### 8.3. Checking the near-equality hypothesis

For $N\ge10^{24}n^6$ we have $q\ge N/(4n)$, as follows by dropping both floors with a loss of at most one each and using $N_0\le n+1$. In particular $q\ge10n$. By the explicit formula,

$$
 0\le B-\mathcal C(n,N)
 =\tfrac12\left(\frac{m_0-h}{q+1}+\frac h{q+2}+\mathcal P\right)
 \le\frac{n}{q}\le\frac{4n^2}{N}.
\tag{F30}
$$

Any finite family with ratio at least $\mathcal C(n,N)$ therefore satisfies $\epsilon\le 2n/\sqrt N\le 2\cdot10^{-12}/n^2$, well inside the range in Section 4. Applying (F28) and the allocation bound to such a family proves the upper bound in (F3). The same check covers a hypothetical ratio equal to $B$, which already contradicts the finite intervals in Section 6.1 and the estimate after (S1).

## 9. Attaining the lower bound, including small allocations

We now allow every $N\ge N_0$. The proof in this section is independent of near equality. It gives

$$
 \boxed{\displaystyle C_{n,N}\ge\mathcal C(n,N)
      =\frac{n^2}{4}+\frac{A_*}{2}.}
\tag{S5}
$$

### 9.1. The choice of integers and widths

For odd $n=2m+1$, distribute the $h$ larger counts as evenly as possible between the two sides of $m$ edges each. Put $d_i=\alpha\phi(k_i)$.

For even $n=2m$, when $h=0$ choose $s=q$ for the central count. When $h>0$ choose the even member $s=e$ of $\{q,q+1\}$. In the latter case both count values are available. Use $a=\lceil s/2\rceil$, $b'=\lfloor s/2\rfloor$. Among the $2(m-1)$ noncentral positions place the remaining larger counts as evenly as possible on the two sides, favoring the left in the event of an odd number. This is feasible because there are $m-1$ places on each side. If $K$ is even, $s$ and the remaining total are both even, and $H_k=0$. If $K$ is odd with $h=0$, we have $s=q$ odd, $\Delta=1$ and $H_k=1/(q+1)$. When $K$ is odd and $h>0$, we have $\Delta=0$ and $H_k=1/g$. In every case the correction in (F27) is the one in Section 1.

For even $n$, use $\lambda$ from Section 8.1 and take the widths

$$
\begin{aligned}
 d_i&=\alpha\phi(k_i)(1-\lambda) && (i<m),\\
 d_i&=\alpha\phi(k_i)(1+\lambda) && (i>m),\\
 v&=\alpha\,\frac{a}{1+s}\bigl(1-(1+2b')\lambda\bigr),\\
 u&=\alpha\,\frac{b'}{1+s}\bigl(1+(1+2a)\lambda\bigr),\qquad d_m=u+v .
\end{aligned}
\tag{S6}
$$

These formulas are the inverse matrix of $Q$ applied to $\alpha(L-\lambda B_0)$, with functionals represented by their coefficient columns. In particular $D_L-D_R=u-v$. On odd chains the diagonal inverse is applied to $\alpha L$. In either case,

$$
 L(x)=\alpha A_*,\qquad Q(x)=\alpha^2 A_*,\qquad
 T_0=\frac{n-L(x)}{2}=\frac n2-\frac{A_*}{n}.
\tag{S7}
$$

For clarity, when $J_k>0$ the mixed product of $B_0$ with $L-\lambda B_0$ is $H_k-\lambda J_k=0$, and the mixed product of $L$ with $L-\lambda B_0$ is $A_k-\lambda H_k=A_*$. The squared norm of $L-\lambda B_0$ is the same $A_*$. These identities prove (S7) without division by $A_*$. If $K=0$, set $\lambda=0$ and take every width to be zero. We never evaluate $H_k/J_k$ at $J_k=0$.

Here are the sign and size checks for (S6).

* With $\lambda=0$ every contact has width at most $\alpha$.
* For $h=0$ and odd $q$, $\lambda=1/((q+1)(A+q-1))$. We have $A\ge(n-1)/2\ge5/2$ for an even chain. In particular $0<\lambda<1/q$, and $1+2b'=q$. The two central widths are nonnegative. Their sum is $\alpha(s-\Delta\lambda)/(1+s)\le\alpha$. The noncentral widths are at most $\alpha$ since $\lambda\le1/q$. If $q=1$ and $h=0$, then $a=1,b'=0$ and $u=0$. No first-pass subdivision of positive length is called for there.
* For $h>0$, odd $K$ and $q\ge1$, $\lambda=1/(gJ_k)$ with $J_k\ge A\ge5/2$, so $\lambda<1/(q+2)\le1/(1+s)$. We have $a=b'$, and again $0\le d_i\le\alpha$, including $d_m$.
* For $q=0$ and $h>0$ on an even chain the central count is zero, $A=h/2$. When $h$ is odd, $\lambda=1/h$ and the positive-count noncentral widths are $\alpha(1\pm1/h)/2$. For $h=1$ the only positive count is on the left and its width is zero. In this case $A_*=0$, just as at $K=0$. Even $h$ uses $\lambda=0$.

Thus a positive width always has a positive designated count, but a count may go unused. A zero width contributes neither a subinterval nor an atom. The identities $T_*\le T_0\le n/2$ follow from $0\le A_*\le n-1$.

### 9.2. The source intervals and the fold

Put $a_1^0=0$, $a_{i+1}^0=a_i^0+1-d_i$ and $I_i=[a_i^0,a_i^0+1)$. The union is $[0,2T_0)$, and the only overlaps of positive length are between neighboring labels, with lengths $d_i$. Indeed $2\alpha<1$. The portion of $I_i$ belonging to no other label has length $1-d_{i-1}-d_i>0$, where $d_0=d_n=0$.

For odd $n=2m+1$, let $D_L=\sum_{i\le m}d_i$ and $D_R=\sum_{i>m}d_i$ for this paragraph. The distances of $T_0$ from the left and right ends of the exclusive part of $I_{m+1}$, measured inward, are
$1/2+(D_L-D_R)/2-d_m$ and $1/2-(D_L-D_R)/2-d_{m+1}$. Here $|D_L-D_R|\le\alpha/g$. If $q=0$, $d_i\le\alpha/2$ and both distances are positive. If $q\ge1$, $g\ge6$ and $1/2-\alpha-\alpha/12>0$. Thus the fold splits precisely the middle exclusive part.

For even $n=2m$ the middle contact starts at $m-D_L-d_m$ and ends at $m-D_L$. The balance in (S6) gives
$D_L+v=D_R+u=m-T_0$.
Consequently its first-pass part has length $u$ and its second-pass part length $v$. If either is zero the fold is an endpoint. If both vanish it is the common boundary of the two intervals. No exclusive part is split in the even case.

We will need the strict inequality
$2-d_i<T_0$ for every edge. For $n\ge6$ it follows from $T_*>2$. For $n=5$ use the odd construction. We have
$A-2\phi(k_i)\le4\phi(q+1)-2\phi(q)\le2$,
where the last inequality follows from $2/(q+1)\le4/(q+2)$. Thus $T_0-(2-d_i)\ge1/2-2/5=1/10$. This checks the mixed-pass comparison even when some contacts are empty.

### 9.3. Physical atoms, including their order inside each contact

Use uniform mass on each $I_i$ in the source coordinate. Cut at $T_0$ before moving any mass. Each positive-length exclusive piece in one pass is a single subinterval. Divide a positive ordinary contact into $k_i$ equal subintervals. In the even middle contact divide the positive first part into $b'$ equal subintervals and the positive second part into $a$ equal subintervals. Omit every zero-length part. Each contact subinterval carries one copy for each of its two labels. These subdivisions give a finite partition of the entire source interval into nonempty half-open subintervals, counting a common subinterval only once in the partition.

For a subinterval $[l,r)$ set $j=0$ for its sole label or for the larger label of a contact, and $j=1$ for the smaller label of a contact. Send the full mass $r-l$ of the copy to

$$
 \begin{cases}
 r+(1+j)\tau,& r\le T_0,\\
 l-T_0-(2-j)\tau,& l\ge T_0 .
 \end{cases}
\tag{F31}
$$

Here is a rational choice of the shift that also separates points from different passes. Form the finite set of base positions $r$ from the first pass and $l-T_0$ from the second, taking each distinct value only once. Let $\omega$ be the minimum of the positive subinterval lengths and all positive gaps between successive distinct base positions. If there is no such gap, use the lengths alone. Put $\tau=\omega/20$. Each point moves by at most $2\tau$, so different bases stay in strict order. Copies at the same base in different passes move in opposite directions. Within a pass, distinct subintervals have distinct bases in source order, and the two labels at a common subinterval occur in decreasing label order. This proves that all physical points are distinct. The physical images can lie slightly beyond the ends of $[0,T_0]$, which is allowed for real laws.

Every label has mass one. There are $N_0$ exclusive atoms and at most $2K$ contact atoms, by counting only the subdivisions actually made on positive-length pieces. Thus the budget is respected in all degenerate cases.

### 9.4. Exact retained mass for all cuts

For a fixed cut and $x\in[0,T_0)$, look at the copies above $x$ and $x+T_0$. In one pass at most one copy can be retained, by the strict reversal inside a contact. Every label above $x$ is smaller than every label above $x+T_0$, since the starts are increasing, all source intervals have length one and $T_0>1$. But the first physical image is strictly greater than $x$ and the second strictly less than $x$, by (F31). They cannot both be retained, even with repeated closed cuts. Integration in $x$ gives an upper bound $T_0$ for every cut.

Conversely, on the second pass choose the smaller available label on every subinterval. These labels occur in nondecreasing order, since the left and right endpoints of the $I_i$ increase with the label. Their physical positions increase between subintervals. The chosen letters have total mass $T_0$ and are retained by the word argument of Section 2.1. Hence $T_{\rm cl}=T_{\rm ho}=T_0$, with attainment.

### 9.5. Exact energy

First consider the order before projection, reading the first pass followed by the second, in subinterval order with the larger label first inside every contact cell. For adjacent labels in distinct passes, every first-pass physical point is larger than the second-pass point. In fact any two of their corresponding source positions $z_0,z_1$ have $z_1-z_0<T_0$, and their images satisfy $x_0>z_0>z_1-T_0>x_1$ up to irrelevant endpoints. Thus the physical inversion indicator is the indicator in the order just described plus the difference of pass numbers $N_{i+1}-N_i$. The same identity holds for equal passes. The corrections sum to one because $I_1$ lies in the first pass and $I_n$ in the second.

In the order before projection only the common contact contributes on each edge. For a positive contact of length $d$ divided into $k$ equal cells the inversion mass is

$$
 \sum_{l=1}^k l(d/k)^2=\frac{d^2+d^2/k}{2}.
\tag{S8}
$$

For the divided middle contact the two within-pass contributions have this form with $(u,b')$ and $(v,a)$, and the second part of the earlier label inverts against the first part of the later label, contributing $uv$. Empty parts contribute zero. We obtain

$$
 \begin{aligned}
 T&=T_0,\quad R=\frac n2+\frac{A_*}{n},\qquad
 E=1+\frac{Q(x)}2=1+\frac{2A_*}{n^2},\\
 \frac{R^2}{E}&=\frac{n^2}{4}+\frac{A_*}{2}.
 \end{aligned}
\tag{F32}
$$

This proves (S5) and, together with Section 8, (F3). It also verifies the ratio at $A_*=0$ directly, with $E=1$.

### 9.6. The asymptotic coefficient

For fixed $n$, $q=N/(2m_0)+O_n(1)$ and $\mathcal P=O_n(q^{-3})$ as $N$ increases. From (F3),

$$
 B-C_{n,N}=\frac12\left(
       \frac{m_0-h}{q+1}+\frac h{q+2}+\mathcal P\right)
 =\frac{m_0}{2q}+O_n(q^{-2})
 =\frac{m_0^2}{N}+O_n(N^{-2}).
\tag{F33}
$$

This proves (F4). No asymptotic assertion is used to infer equality at any fixed small budget.

## 10. Rational maximizers and a finite computation at every budget

This argument applies without any lower threshold on $N$ other than $N\ge n$. Fix a word $w=(i_1,\ldots,i_L)$ of length $L\le N$ containing every label. Give its letters nonnegative weights $x_j$ of common label sum $m$. Let $\mathscr S(w)$ be the finite set of weakly increasing subsequences, recorded as sets of positions, including the empty set. Define

$$
 D_w(x)=\min_{S\in\mathscr S(w)}\sum_{j\notin S}x_j,\qquad
 Q_w(x)=\sum_{\substack{j<k\\ i_j=i_k+1}}x_jx_k .
$$

For $m>0$ normalization to unit label mass divides these expressions by $m$ and $m^2$ respectively. Thus the ratio is $D_w(x)^2/Q_w(x)$. If $Q_w=0$, all positive positions of each label precede all positive positions of the next. With all labels present at positive mass this order propagates, giving $D_w=0$. Conversely a positive inversion prevents retention of all the positive letters, so $Q_w>0$ implies $D_w>0$. By scaling, maximizing the ratio over such vectors is equivalent to minimizing $Q_w$ under $D_w\ge1$ and equal label sums.

We can impose $m\le L$. To see this, first truncate each coordinate to $y_j=\min(x_j,1)$. For any $S$ either a coordinate outside $S$ was at least one, in which case the mass outside remains at least one, or all outside coordinates are unchanged. Thus $D_w(y)\ge1$, although label sums may have become unequal. Let $m'$ be their maximum after truncation. We have $m'\le L$ and $m'\le m$. For each label increase coordinates from $y_j$ towards $x_j$ until that label's sum is $m'$. There is enough capacity since its original sum was $m$. The resulting $z$ satisfies
$y\le z\le x$, $D_w(z)\ge1$ and $Q_w(z)\le Q_w(x)$ by coordinatewise monotonicity. Individual restored entries can exceed one. The correct final bound is $0\le z_j\le m'\le L$.

Let $\mathscr P_w$ be the polytope of nonnegative weights with equal label sums $m\le L$ and all the inequalities $\sum_{j\notin S}x_j\ge1$. If nonempty, it is compact and rational, $m>0$ there, and $Q_w$ has a strictly positive minimum. A minimizer has $D_w=1$, since otherwise uniform shrinking would lower the cost. There exist feasible words, for example the decreasing word on all labels with unit masses. We have

$$
 \boxed{\displaystyle
 C_{n,N}=
 \left(\min_{\substack{n\le L\le N,\ w\ {\rm containing\ all\ labels}\\
                  \mathscr P_w\ne\varnothing}}
       \ \min_{x\in\mathscr P_w} Q_w(x)\right)^{-1}.}
\tag{F34}
$$

For rational attainment take the minimal face $F$ containing a minimizer $x$. At $x$ all directional derivatives along the linear space parallel to $F$ vanish, since $x$ belongs to its relative interior. A rational basis of this space exists by Gaussian elimination. The resulting stationarity conditions on a point of $F$ are rational linear equations because $Q_w$ is quadratic. The intersection of the face with these equations is a nonempty rational polytope and contains a rational point, for example a vertex. For any two points $x,x'$ in this intersection the derivative of
$t\mapsto Q_w(x+t(x'-x))$ vanishes at zero and one. This derivative is affine, so the cost is constant along the segment. Thus the rational point has the same minimum value. A zero-dimensional face is included by the empty list of derivative conditions.

It suffices to enumerate words, faces and feasible rational solutions of these linear conditions, taking one point per nonempty stationary set. The global minimum occurs among them, and none can have smaller cost since all are feasible. No convexity of the quadratic form is required. Delete zero coordinates, normalize by the positive common sum and realize the remaining letters at successive integer positions. This proves rational attainment and supplies a finite procedure, without an efficiency claim.

## 11. The obstruction to purely atomic equality

### 11.1. Restrictions on individual atoms

Assume $E>0$ and $R^2=BE$ for arbitrary Borel laws. By (F10) and (F15) every passage density equals the indicator of the projection of $[a_i^*,a_i^*+1)$ on the circle of length $T_*$. Also $\mathcal L=0$ by (F11).

An atom image interval of label $i$ cannot have positive-length intersection with the projected unit interval of either **adjacent** label. Suppose, for example, that the following label has positive passage mass in the interior of this image interval. Its expanded point is almost surely outside the interval assigned to the atom before passage. Fix such a point with passage image in the interior. Its expanded order relative to the entire atom is fixed. A positive portion of the atom's passage image is to its right, forcing an original inversion by (F5). A positive portion is also to its left, giving strictly positive lost inversion mass on that slice. Integration contradicts $\mathcal L=0$. With the preceding label use the opposite inequality on each of the two portions. The argument concerns only neighboring labels, since (F5) compares only those pairs. No exclusion for nonadjacent projected intervals is used.

Adjacent lifted intervals span $2-\alpha<T_*$. Their projected overlap is precisely the projection of their lifted contact. Thus all atom images of a label together occupy at most its exclusive length
$d_i^{\rm ex}=1-\alpha\mathbf1_{\{i>1\}}-\alpha\mathbf1_{\{i<n\}}$.
In an odd chain the middle exclusive interval is split into two equal parts by the fold, separated on the passage line by a positive gap. One atom image is a connected interval and cannot cross that gap. Consequently, writing $P_i^{\rm at}$ for the sum of its point masses as a measure, we have

$$
 \begin{aligned}
 &P_i^{\rm at}(\mathbb R)\le d_i^{\rm ex},\qquad
   \sum_i P_i^{\rm at}(\mathbb R)\le n-2(n-1)\alpha,\\
 &P_i(\{x\})\le
 \begin{cases}
 (1-2\alpha)/2& n\ \text{odd},\ i=(n+1)/2,\\
 d_i^{\rm ex}&\text{otherwise},
 \end{cases}
 \qquad
 \sup_{i,x}P_i(\{x\})\le 1-2/n .
 \end{aligned}
\tag{F35}
$$

All bounds in (F35) concern positive-energy equality. At $E=0$ the homogeneous inequality can be an equality with deterministic labels of mass one.

### 11.2. Sharpness of the mass restrictions

Take the lifted intervals $[a_i^*,a_i^*+1)$ and independent uniform samples on them. Keep both copies of every contact continuous. On each positive-length exclusive part in each pass, move its entire mass to its right endpoint in the first pass and its left endpoint in the second, after projecting the second pass by $-T_*$. When the odd central exclusive interval is split at the fold, its two pieces give distinct atoms at $T_*$ and zero. Each of the exclusive pieces becomes one atom, giving exactly the masses in (F35).

Here are direct checks of the energy and retained mass. In lifted order an exclusive piece of the earlier label stays weakly to the left of the start of the next interval, and an exclusive piece of the later label stays weakly to the right of the preceding end. With both samples in the contact the order is unchanged. Thus the lifted inversion area is $\alpha^2/2$ on each edge, including the portions on different sides of the fold. For different passes the first projected point remains strictly larger than the second on any adjacent pair since the lifted span is $2-\alpha<T_*$ and the moves are outward in projected coordinates. The pass corrections telescope to one, giving $E=E_*$.

For each $x\in[0,T_*)$, a contact within a pass has two copies with identical physical image $x$. Retaining both requires a cut at $x$, possible only on a null set for a fixed cut list. The first-pass image is at least $x$ and the second-pass image at most $x$. Since labels in pass order are strictly increasing across the fiber, retention from both passes also requires equality and a cut at $x$. Hence the retained mass is at most $T_*$ by integration. The bound $R^2\le BE_*$ already gives $T\ge T_*$. This proves equality and all the sharpness assertions, without attributing any finite budget to the continuous contact portions.

### 11.3. Nonattainment of the unrestricted constant

For finite $N$ a maximizer exists by (F34). Every label has exclusive length strictly below one, so (F35) precludes $C_{n,N}=B$. The same argument excludes positive-energy equality whenever even one law is purely atomic, independently of its number of atoms. Conversely the finite constructions converge to $B$ by (F4). In symbols,

$$
 \boxed{\displaystyle
 C_{n,N}<B\quad(N<\infty),\qquad
 \sup_{\substack{P_i\ {\rm purely\ atomic}\\ E>0}}
       R^2/E=B,\qquad
 R^2/E<B\ \text{for every such family}.}
\tag{F36}
$$

If every label is required to have infinitely many atoms, replace each letter in a finite distinct-position witness by a countably infinite increasing sequence in a small interval disjoint from the others. Use positive masses summing to its old mass, for instance the geometric fractions $2^{-l}$ for $l\ge1$. All comparisons between different letters are unchanged. Any cut that retains a positive part of several letters uses letters in a weakly increasing subsequence, and its mass is bounded by their full weight. Conversely every finite chosen subsequence can retain all of its replacement intervals by cuts in the gaps. Thus even this stricter class has the same supremum.

## 12. Deterministic labels and one extra atom

### 12.1. The budget $N=n$

All labels are point masses, at positions $x_1,\ldots,x_n$ in label order. The energy equals the integer $j=\#\{i:x_i>x_{i+1}\}$. Breaking at each descent gives $j+1$ consecutive nondecreasing runs. The longest contains at least $\lceil n/(j+1)\rceil$ labels. It can be retained by closed cuts, even with ties. Conversely, prescribe run lengths as equal as possible, use strictly increasing positions in each run, and put every position of an earlier run above every position of a later one. No nondecreasing subsequence of positions can cross between runs. This proves

$$
 C_{n,n}=\max_{1\le j<n} f_n(j),\qquad
 f_n(j)=\frac{(n-\lceil n/(j+1)\rceil)^2}{j}.
$$

Since $f_n(j)\le n^2j/(j+1)^2$ and $j/(j+1)^2$ decreases for $j\ge1$, the even case is attained at $j=1$. For odd $n$ the first value is $(n-1)^2/4$. For $n\ge19$ it exceeds $2n^2/9$ by $(n^2-18n+9)/36>0$. For odd $9\le n\le17$ it exceeds $3n^2/16$ by $(n^2-8n+4)/16>0$, so only the first two values need to be compared. They are

| $n$ | $f_n(1)$ | $f_n(2)$ |
|---:|---:|---:|
| 9 | 16 | 18 |
| 11 | 25 | $49/2$ |
| 13 | 36 | 32 |
| 15 | 49 | 50 |
| 17 | 64 | $121/2$ |

For $n=5$ the entire list is $4,9/2,3,4$. For $n=7$ it is $9,8,25/3,25/4,5,6$. Therefore

$$
 \boxed{\displaystyle C_{n,n}=
 \begin{cases}
 9/2 & n=5,\\
 18 & n=9,\\
 50 & n=15,\\
 \lfloor n/2\rfloor^2 & \text{otherwise}.
 \end{cases}}
\tag{A6}
$$

In particular every odd $n$ gives a strict inequality $C_{n,n}<n^2/4$.

### 12.2. A direct check for one split label

For at most $n+1$ atoms the only remaining case has one label of masses $p,1-p$. Keep the sorted word fixed. Its energy is affine in $p$, since the two copies never compare with each other. Every subsequence weight has the form $k,k+p,k+1-p$ or $k+1$ with $k$ an integer. The maximum of these finitely many affine functions is affine on each of $[0,1/2]$ and $[1/2,1]$. Indeed the intersections with a constant have integer parameters and the intersections of lines of opposite nonzero slopes have half-integer parameters. The only possible interior breakpoint is $1/2$. Some words have no breakpoint.

On each closed half-interval
$(n-T(p))^2-(n^2/4)E(p)$ is convex, since its second derivative there in the interior is twice the square of the affine slope of $T$. Check the endpoints $0,1/2,1$. At zero and one delete the zero-weight letter and use (A6). In the zero-energy case all supports are in order and $T=n$, so the homogeneous inequality still holds.

At $p=1/2$ let $j_0=\min(E(0),E(1))$. The energy is at least $j_0$. The less expensive endpoint's deterministic word, keeping its chosen copy at half weight and omitting the other, has $j_0+1$ nondecreasing runs in label order with total weight $n-1/2$. Hence $T(1/2)\ge(n-1/2)/(j_0+1)$.

For $j_0=0$ we have $R\le1/2$. Positive energy at the midpoint is at least $1/2$, and zero energy again permits full retention. For $j_0=1$, $T\ge n/2-1/4$ rounds up to $T\ge n/2$ since every attainable weight is a half-integer. For $j_0\ge2$ we have $R\le(nj_0+1/2)/(j_0+1)$ and

$$
 (j_0+1)\sqrt{j_0}-2j_0
 =\sqrt{j_0}(\sqrt{j_0}-1)^2
 \ge3\sqrt2-4>1/5\ge1/n .
$$

Here $3\sqrt2-4>1/5$ follows from $\sqrt2>7/5$. Thus $R\le(n/2)\sqrt{j_0}\le(n/2)\sqrt E$. This checks every endpoint of the two convexity intervals and proves the desired bound. Section 15 gives a matching construction.

## 13. Nonconsecutive non-Dirac laws

We next give a bound that has no restriction on the number of atoms. Assume no two consecutive laws are both non-Dirac. Delete the non-Dirac labels temporarily and let $j$ count descents in the remaining sequence of physical point positions in label order. This sequence is nonempty and has $j+1$ maximal nondecreasing runs. Between consecutive point labels there is at most one other law. At either end there can also be at most one.

For a non-Dirac label with sample $X$ between point positions $a,b$, if $a\le b$ the two incident inversion probabilities add to $\Pr(X\notin[a,b])$. Assign the part inside $[a,b]$ to the run containing both points. For $a>b$ the sum is $1+\Pr(b<X<a)$. Assign the part $X\ge a$ to the end of the left run and the part $X\le b$ to the beginning of the right run. These parts are disjoint, including the two admissible ties. At an end use the missing neighbor $-\infty$ or $+\infty$, making its comparison cost zero. A direct point-to-point edge contributes exactly its descent indicator.

Write $p_{\rm out}$ for the total mass left unassigned by these rules. For each run separately the retained portions just specified are in nondecreasing order. Section 2.1 provides closed cuts retaining that run, with all labels outside it allowed to be empty. If $M_l$ are the run masses, this proves $M_l\le T$ for each $l$. The cuts may differ from run to run. Thus

$$
 E=j+p_{\rm out},\qquad (j+1)T\ge\sum_lM_l=n-p_{\rm out},
 \qquad R\le\frac{nj+p_{\rm out}}{j+1}.
$$

If $j\ge1$, the identity
$n^2j(j+p_{\rm out})-(nj+p_{\rm out})^2 =p_{\rm out}(n(n-2)j-p_{\rm out})\ge0$
uses $p_{\rm out}\le n$ and $n\ge5$. When $j=0$, use $R\le p_{\rm out}=E$ directly. Hence for $E>0$,

$$
 \boxed{\displaystyle
 \frac{R^2}{E}\le
 \begin{cases}
 p_{\rm out}& j=0,\\[2pt]
 \dfrac{n^2 j}{(j+1)^2}&j\ge1
 \end{cases}
 \ \le\ \frac{n^2}{4}.}
\tag{A7}
$$

For $E=0$ the first bound on $R$ gives $R=0$. The distinction at $j=0$ is necessary. For example take $n=5$, $P_1=(\delta_0+\delta_2)/2$ and the next four laws at $1,3,4,5$. The point sequence has no descent, but $E=R=1/2$ and $R^2/E=1/2$. The formula in the second line of (A7) cannot be extended to $j=0$.

## 14. Two neighboring split labels

With a budget of at most $n+2$, the case still to be treated has two consecutive non-Dirac labels, each with exactly two atoms. Call their samples $U,V$ in this order. All remaining labels are point masses. Once again let $j$ be the number of descents of the sequence of point positions alone. Let $a$ be the point immediately before the pair, using $-\infty$ if absent, and $b$ the point immediately after it, using $+\infty$ if absent. Write

$$
 e_{\rm loc}=\Pr(a>U)+\Pr(U>V)+\Pr(V>b)-\mathbf1_{\{a>b\}},
 \qquad E=j+e_{\rm loc},\qquad
 g_0(d)=\frac{d^2}{2}-(d-1)_+^2 .
$$

The subtracted descent is the direct comparison in the compressed sequence when both points exist. We construct a local unassigned mass $0\le d\le2$ with $e_{\rm loc}\ge g_0(d)$. The estimates up to (B4) do not need the two-atom restriction.

### 14.1. Ordered neighboring points

Suppose $a\le b$. With the neighboring points retained the optimal local deletion is

$$
 d=2-\max_{a\le c\le b}
       \{\Pr(a\le U\le c)+\Pr(c\le V\le b)\}.
$$

For $p_-=\Pr(U<a)$, $p_+=\Pr(V>b)$ put $A_0=1-p_-$, $B_1=1-p_+$. Removing the two mandatory parts leaves additional deletion

$$
 D_0=d-p_--p_+
     =\min_{a\le c\le b}\{\Pr(U>c)+\Pr(V<c)\}.
\tag{B1}
$$

The formula includes any $U>b$ and $V<a$ among these additional losses. Finite supports give finite possibilities for the scores, with the missing outer point interpreted as above. For general Borel laws the retained score is upper semicontinuous on the compact extended interval by continuity from above of measure, and likewise has a maximum.

Use mass coordinates from the right on $U\ge a$ and from the left on $V\le b$, with their original masses $A_0,B_1$. An atom occupies an interval of its own mass in that coordinate. This representation of integration does not split an atom in a physical cut. If physical values $u,v$ correspond to $\xi,\upsilon$, then $\Pr(U>u)\le\xi$ and $\Pr(V<v)\le\upsilon$ almost everywhere. If $u\le v$, then $a\le u\le v\le b$, and a cut between them gives $D_0\le\Pr(U>u)+\Pr(V<v)\le\xi+\upsilon$. In particular equality of the physical positions is excluded when $\xi+\upsilon<D_0$. Independence and the triangle in the mass rectangle give

$$
 \Pr(U>V)\ge
 \tfrac12\bigl[D_0^2-(D_0-A_0)_+^2-(D_0-B_1)_+^2\bigr].
\tag{B2}
$$

There is no upper-right correction since $D_0\le A_0+B_1$. The expression remains zero when either remaining mass is zero. Put $s=p_-+p_+$. Subtract $g_0(d)$ from $s$ plus the right side of (B2). Using $D_0=d-s$ gives the respective remainders

$$
 \begin{cases}
 s(1-d)+s^2/2,&0\le d\le1,\\
 p_-p_++\tfrac12(p_--d+1)_+^2+\tfrac12(p_+-d+1)_+^2,
        &1\le d\le2.
 \end{cases}
$$

Both are nonnegative. This proves $e_{\rm loc}\ge g_0(d)$, including $a=b$. The retained portions can be inserted in the corresponding run, also when the pair occurs at an end.

### 14.2. A descent across the pair

Suppose $a>b$. Both points are present. Partition the line into the high set $[a,\infty)$, the low set $(-\infty,b]$ and the middle set $(b,a)$. Write their respective masses as follows.

| Law | High | Low | Middle |
|---|---:|---:|---:|
| $U$ | $U_H$ | $U_L$ | $u$ |
| $V$ | $V_H$ | $V_L$ | $v$ |

In Sections 14–15 these letters are local masses. In particular $U_H+U_L+u=V_H+V_L+v=1$. Let $d_H,d_L$ be the two deletion costs within high and low, keeping the original masses without renormalization,

$$
 \begin{aligned}
 d_H&=\min_{c\ge a}\{\Pr(U>c)+\Pr(a\le V<c)\},\\
 d_L&=\min_{c\le b}\{\Pr(c<U\le b)+\Pr(V<c)\}.
 \end{aligned}
$$

Taking extreme cuts gives $d_H\le\min(U_H,V_H)$ and $d_L\le\min(U_L,V_L)$. Assign $U_H+V_H-d_H$ at the end of the left run and $U_L+V_L-d_L$ at the beginning of the right run. The mass unassigned is $d=u+v+d_H+d_L\in[0,2]$.

Let $C_H,C_L,C_M$ be the inversion probabilities restricted to both values in high, both in low and both in the middle, respectively. The disjoint cross terms in $\Pr(U>V)$ are $U_H(V_L+v)+u V_L$. Since the two outside comparisons are $U_L+u$ and $V_H+v$, expansion gives the exact identity

$$
 e_{\rm loc}=u+v-uv+U_L V_H+C_H+C_L+C_M .
\tag{B3}
$$

Within each of high and low the triangle argument gives $C_H\ge d_H^2/2$ and $C_L\ge d_L^2/2$. Indeed each additional deletion is at most both side masses, so there is no truncation in its mass rectangle. Also $U_L V_H\ge d_Hd_L$. For $s=u+v$ it follows that

$$
 e_{\rm loc}\ge s-s^2/4+(d-s)^2/2
              =d^2/2+(1-d)s+s^2/4 .
$$

For $d\le1$ this is at least $d^2/2$. For $d\ge1$ it equals $g_0(d)+(s-2(d-1))^2/4$. This proves the same lower bound in the descent case.

### 14.3. What the assigned runs imply

In either case, each assigned run is realizable by a separate set of cuts. At a descent the high and low assignments for each label are disjoint. Summing their weights across runs and using the local energy estimates gives

$$
 \boxed{\displaystyle
 (j+1)T\ge n-d,\qquad R\le\frac{nj+d}{j+1},\qquad
 E\ge j+g_0(d),\qquad 0\le d\le2 .}
\tag{B4}
$$

## 15. Completing the bound at two extra atoms

### 15.1. All descent counts other than one

On $[0,2]$ we have $g_0(d)\ge d^2/4$. For $d\ge1$ the difference is $(2-d)(3d-2)/4\ge0$, and for $d\le1$ it is $d^2/4$. Cauchy–Schwarz gives
$(nj+d)^2\le(n^2j+4)(j+d^2/4)$.
By (B4) we obtain $R^2\le (n^2j+4)E/(j+1)^2$. For $j=0$ or $j\ge2$ the difference of this coefficient from the desired one, in the favorable order, is

$$
 \frac{n^2}{4}-\frac{n^2j+4}{(j+1)^2}
 =\frac{n^2(j-1)^2-16}{4(j+1)^2}>0 .
$$

This also covers $E=0$.

### 15.2. One descent, with $d\ge1$ or $a\le b$

If $j=1$ and $d\ge1$, we have
$g_0(d)-d/2=(d-1)(2-d)/2\ge0$ and
$2d/n+d^2/n^2\le(2/5+2/25)d<d/2$.
Now (B4) gives $R\le(n+d)/2$ and $E\ge1+d/2$, which suffice.

Suppose $j=1$, $d<1$ and $a\le b$. One of the two runs consists entirely of unaffected point labels. Let its integer length be $t_0$. The other can retain $n-t_0-d$. If $t_0\ge n/2$ the result follows from $E\ge1$. Otherwise $t_0\le(n-1)/2$, so

$$
 \frac{R^2}{E}\le\frac{(t_0+d)^2}{1+d^2/2}
 \le t_0^2+2\le\frac{(n-1)^2}{4}+2<\frac{n^2}{4}.
$$

The last difference is $(2n-9)/4>0$.

### 15.3. One descent across the adjacent split labels

We are left with $j=1$, $a>b$ and $d<1$. If $T\ge n/2$, $E\ge1$ suffices. Otherwise put $z=n/2-T>0$. Let $l,r$ be the numbers of point labels in the left and right runs. From (B4) and the two separately attainable run masses we have

$$
 \begin{gathered}
 0<z\le d/2<1/2,\qquad l+r=n-2,\\
 l+U_H+V_H-d_H\le T,\qquad r+U_L+V_L-d_L\le T .
 \end{gathered}
\tag{B5}
$$

We prove $e_{\rm loc}\ge z$. The restriction to two atoms per non-Dirac law will enter in this step.

**Even $n=2m$.** Both integers $l,r$ are at most $m-1$ and their sum is $2m-2$. Both equal $m-1$. Hence the two retained portions in (B5) are each at most $1-z$. Retaining either single law in the corresponding portion is possible. Thus $U_H,V_L,U_L,V_H\le1-z$.

If any of these four masses is zero, one of $u,v$ is at least $z$, and (B3) suffices since $u+v-uv\ge\max(u,v)$. Otherwise both laws have an atom in high and an atom in low, exhausting the two atoms of each. Then $u=v=0$ and $U_H+U_L=V_H+V_L=1$. At least one of the two bands has a strict inversion. If neither had one, the sum of the two retained masses there would be two, contradicting its upper bound $2-2z$. A tie within a band permits simultaneous closed retention and is included in this argument. A high inversion gives $C_H=U_H V_H$ and
$e_{\rm loc}\ge U_L V_H+U_H V_H=V_H\ge z$ since $V_L\le1-z$. A low inversion gives $C_L=U_L V_L$ and $e_{\rm loc}\ge U_L V_H+U_L V_L=U_L\ge z$ since $U_H\le1-z$.

**Odd $n=2m+1$.** The two integers are at most $m$ and sum to $2m-1$. Reverse both label order and line orientation if necessary to take $l=m,r=m-1$. This transformation sends closed cuts to closed cuts and preserves all strict inversion costs after reversing the edge order. Now
$U_H+V_H-d_H\le1/2-z$, $U_L+V_L-d_L\le3/2-z$ and in particular $U_H,V_H\le1/2-z$. If $u\ge z$ or $v\ge z$, the term $u+v-uv$ suffices. Otherwise
$U_L=1-U_H-u>1/2$ and $V_L=1-V_H-v>1/2$.

If both laws are entirely in low, then $d_L\ge1/2+z$, and
$e_{\rm loc}\ge d_L^2/2\ge z+(1/2-z)^2/2\ge z$.
Otherwise at least one law has positive mass outside low. Its low part is a single atom. For a left low atom of mass $U_L$ at $x$, write $s$ for the right low mass strictly below $x$. The restricted inversion cost is $U_L s$, and discarding that right mass restores order, so $d_L\le s$. For a right low atom the reflected argument uses the left low mass strictly above it. In either case

$$
 C_L\ge \min(U_L,V_L)d_L\ge d_L/2.
\tag{B6}
$$

Also $u+v-uv\ge(u+v)/2$ and $U_L V_H\ge V_H/2$. By the low retention constraint,

$$
 u+v+V_H+d_L\ge1/2+z-U_H\ge2z .
$$

Together with (B3) and (B6) this gives $e_{\rm loc}\ge z$.

In both parities, $E\ge1+z$ and $R=n/2+z$. The difference
$n^2(1+z)/4-(n/2+z)^2=z(n^2/4-n-z)$ is positive since $n\ge5$ and $0<z<1/2$. This closes the last case.

### 15.4. Exact constants

With at most $n+2$ atoms there is either no non-Dirac label, one such label, or two labels with two atoms each. This includes a single label with three atoms. The nonconsecutive cases follow from (A7) and the adjacent case from Sections 14–15.

For even $n=2m$, use the word
$(m+1,m+2,\ldots,2m,1,2,\ldots,m)$
in physical order with all weights one. It has $E=1$ and $T=m$. For odd $n=2m+1$ use the word

$$
 (m+1)_{1/2},\ m+2,\ldots,2m+1,\quad
 1,2,\ldots,m,\ (m+1)_{1/2},
$$

where a subscript is the mass and the other masses are one. The two displayed runs each have weight $m+1/2$. A subsequence using both runs can use only the two central copies, of total weight one. Thus $T=n/2$. The two edges incident to the central label contribute $1/2$ each and the others contribute zero. Both words can be placed at distinct successive integers. Hence

$$
 \boxed{\displaystyle C_{n,n+1}=C_{n,n+2}=\frac{n^2}{4}
       \qquad(n\ge5).}
\tag{B7}
$$

The odd example needs $n+1$ atoms and (A6) shows this budget is necessary to reach the displayed value for odd $n$. The even example uses $n$ atoms. No part of this proof of (B7) depends on the large-budget formula.

## 16. Strict excess at three extra atoms

### 16.1. The physical word for an even chain

Let $n=2m\ge6$, choose $0<d<1$, and put $c=d/2$, $H=m-c$. The intended contact is only at the first edge. The source intervals are $[0,1)$ and $[i-1-d,i-d)$ for $2\le i\le n$. They cover $[0,2H)$. The only positive overlap is $[1-d,1)$, belonging to labels 1 and 2. The fold $H$ lies inside the exclusive interval $[m-d,m+1-d)$ of label $m+1$, at distance $c$ from its left endpoint. Its two parts have masses $c$ and $1-c$.

The following explicit word in increasing physical order gives the construction. A subscript specifies a mass, and every unsubscripted letter has mass one. The pair in parentheses is appended once for each indicated $k$, in increasing order.

$$
 (m+1)_{1-c},\quad 1_{1-d},\quad m+2,\quad
 2_d,\quad 1_d,\quad 2_{1-d},\quad
 \bigl(m+1+k,\ k+1\bigr)_{k=2}^{m-1},\quad (m+1)_c .
\tag{C1}
$$

One may simply use consecutive integer positions. To see the order from the fold directly, take $\tau=\min(d,1-d)/20$. On the first pass the first four atoms are at
$1-d+\tau,1+\tau,1+2\tau,2-d+\tau$
with labels $1,2,1,2$ and masses $1-d,d,d,1-d$. The remaining first-pass positions are $i-d+\tau$ for $3\le i\le m$ with their own unit labels, and $H+\tau$ for the last central mass $c$. On the second pass put mass $1-c$ of label $m+1$ at $-2\tau$, followed by unit atoms of labels $m+1+k$ at $k-c-2\tau$ for $1\le k\le m-1$. In particular
$k-d+\tau<k-c-2\tau<k+\tau$ because $c>3\tau$. For $k\ge2$ the latter second-pass position is also below $k+1-d+\tau$ since $c<1$. The two contact copies lie strictly between the second-pass atom at $1-c-2\tau$ and the first-pass atom at $2-d+\tau$, using $\tau<1-d$. These inequalities and $H>m-d$ give exactly (C1). The split labels $1,2,m+1$ are distinct. All label totals are one, and the word has exactly $n+3$ letters.

### 16.2. Maximum over all cuts and all adjacent comparisons

The maximum weight ending at letter $t$ is its own weight plus the largest earlier ending weight with label at most its own, with zero allowed for the empty prefix. This follows by deleting or appending the last letter of a subsequence. For the first six letters of (C1) the ending weights are

$$
 1-c,\quad1-d,\quad2-c,\quad1,\quad1,\quad2-d .
$$

For each $k=2,\ldots,m-1$, the next two values are $k+1-c$ and $k+1-d$. Indeed the larger label extends the previous global maximum $k-c$, while the smaller one can use only the lower group and extends its maximum $k-d$. This proves the two values by induction starting from the first six letters. The last central letter has ending weight $c+\max(1-c,m-d)=m-c$. No ending weight is larger, so both cut conventions give $T=m-c$ by Section 2.1.

The only positive comparison probabilities are $d^2$ on edge 1, $1-c$ on edge $m$ and $c$ on edge $m+1$. On the first edge only the later occurrence of label 1 and the earlier occurrence of label 2 invert. On the middle two edges the extreme occurrences of label $m+1$ give the respective contributions. All remaining adjacent pairs occur in label order. We have

$$
 E=1+d^2,\qquad R=m+d/2,\qquad
 \frac{R^2}{E}=m^2+\frac14-\frac{(md-1/2)^2}{1+d^2}.
\tag{C2}
$$

The choice $d=1/(2m)=1/n$ is the unique maximizer **within this one-parameter construction**. It proves

$$
 \boxed{\displaystyle C_{n,n+3}\ge\frac{n^2}{4}+\frac14
       \qquad(n\ge6\text{ even}).}
\tag{A8}
$$

For this budget (F2) gives $K=1,q=0,h=1$ and $A=\mathcal P=1/2$. Thus the lower bound (S5) is strictly below (A8). The extra letter compared with an even-chain construction using one paired subdivision and one exclusive atom per label splits the middle exclusive piece. This is consistent with (F3), which has a different budget hypothesis.

### 16.3. The nine-letter example

For $n=6$ and $d=1/6$ the labels, weights and maximum ending weights are as follows. The last two rows are in twelfths.

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Label | 4 | 1 | 5 | 2 | 1 | 2 | 6 | 3 | 4 |
| Weight | 11 | 10 | 12 | 2 | 2 | 10 | 12 | 12 | 1 |
| Best ending weight | 11 | 10 | 23 | 12 | 12 | 22 | 35 | 34 | 35 |

The five edge costs in units of $1/144$ are $4,0,132,12,0$. Hence $T=35/12$, $E=37/36$, $R=37/12$ and $R^2/E=37/4>9$.

### 16.4. The odd chain and the threshold for strict excess

Let $n=2m+1\ge5$, $c=m+1$ and $0<t<1$. Place the following letters at successive distinct integer positions, again using subscripts for nonunit weights,

$$
 c_{(1-t)/2},\ c+1,\ldots,n,\quad
 1_{1-t},\ 2_t,\ 1_t,\ 2_{1-t},\ 3,\ldots,m,\quad c_{(1+t)/2}.
\tag{C3}
$$

For $m=2$ the range $3,\ldots,m$ is empty. The three distinct split labels are $1,2,c$, all with total mass one. Thus there are $n+3$ atoms.

The first group, ending at $n$, is increasing and has weight $m+(1-t)/2$. In the lower group the first four ending weights are $1-t,1,1,2-t$. The subsequent unit letters, if any, raise its maximum to $m-t$. Appending the final central letter gives $m-t+(1+t)/2=m+(1-t)/2$. A subsequence meeting both the first group and the remainder can only use the two central copies, of total weight one, since every label in the first group is at least $c$ and every label in the remainder at most $c$. This proves $T=(n-t)/2$ for all cuts, including the case $m=2$.

The first edge contributes $t^2$. The edge $(m,c)$ contributes $(1-t)/2$ because every copy of label $m$ is between the two central letters. This includes both copies of label 2 when $m=2$. The edge $(c,c+1)$ contributes $(1+t)/2$. Every other adjacent pair is in order. Hence

$$
 E=1+t^2,\qquad R=\frac{n+t}{2},\qquad
 \frac{R^2}{E}=\frac{n^2+1}{4}
               -\frac{(nt-1)^2}{4(1+t^2)} .
\tag{C4}
$$

Taking $t=1/n$ gives the odd analogue of (A8). The calculation optimizes only this family. It agrees with (S5) for odd $n$ at $N=n+3$, where $K=1$ and $A_*=1/2$. The direct word proof needs no allocation theorem.

Combining (A6), (B7), (A8) and (C4) gives

$$
 \boxed{\displaystyle
 C_{n,n+3}\ge\frac{n^2+1}{4},\qquad
 \min\{N\ge n:C_{n,N}>n^2/4\}=n+3
       \qquad(n\ge5).}
\tag{C5}
$$

For arbitrary Borel laws strict excess requires two consecutive non-Dirac laws by (A7). For finitely supported laws it also requires at least $n+3$ labelled atoms.

## 17. Scope and remaining questions

The formula (F3) is sharp in its stated range. The explicit threshold has not been optimized. Equation (F34) determines each finite case by a rational computation, but it does not give a simple closed formula throughout the intervening range. At $N=n+3$ the strict excess in (C5) is established for both parities. Its exact size and the classification of maximizing masses at that budget remain open here. The guarantee (S5) is a construction throughout its stated range. The comparison in Section 16 shows why treating it as an identity at small budgets would be incorrect.

The equality restrictions (F35) are necessary at positive energy and their mass bounds are sharp. They are not a classification of all physical equality cases. The attainment and nonattainment conclusions distinguish optimization under one fixed finite budget from attaining the unrestricted coefficient. All assertions concern independent real random variables in a prescribed label order, the sum of strict inversion probabilities over adjacent pairs, and the endpoint conventions specified in Section 1.1.

### Related manuscripts

The passage recursion, arc replacements and two-pass background are developed in *Sharp trimming for five or more linearly ordered blocks*. The treatment of coincident atoms and the comparison of the two cut conventions are related to *Sharp trimming on the line with atoms* and *Retained mass at collapsed cuts*. The constructions with continuous contact pieces are related to *Atomizing the first label in the two-pass example*, *Simultaneous atomization in the two-pass example* and *Closed and half-open cuts in the two-pass example*. The proofs needed here have been included above. This draft makes no claim of external priority.

**Independent written mathematical audit of the full English text (24 December 2026) — PASS.** This draft has not been peer reviewed or verified in Lean. External sources and priority have not been checked.
