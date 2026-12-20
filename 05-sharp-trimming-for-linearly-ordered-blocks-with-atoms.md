# Sharp trimming on the line with atoms

**Work in progress.** The argument for distributions with atoms has been independently checked on paper. This extension has not been verified in Lean or peer reviewed. Priority has not been assessed.

A tie contributes nothing to a strict inversion. At a cut through a tie, the two labels can therefore keep their respective atoms if both intervals include the cut. We transfer this problem to the atomless case by giving each label its own interval at every jump. The transfer preserves every adjacent inversion probability and the optimum over ordered cuts. If the cuts must form a disjoint half-open partition, the loss can be as large as one maximal atom per internal cut.

## 1. Two conventions for retaining mass

Fix an integer $n\ge5$. Let $X_1,\ldots,X_n$ be independent real random variables with arbitrary Borel probability laws $P_1,\ldots,P_n$. Write $P=(P_1,\ldots,P_n)$. We use the sum of the strict adjacent inversion probabilities

$$
 E(P)=\sum_{i=1}^{n-1}\Pr(X_i>X_{i+1})
     =\sum_{i=1}^{n-1}(P_i\otimes P_{i+1})\{(x,y):x>y\}.
$$

Ties contribute zero, and there is no comparison between the last and first labels. For $s\le t$ in the extended real line put

$$
 I_{\mathrm{closed}}(s,t)=\{x\in\mathbb R:s\le x\le t\},
 \qquad
 I_{\mathrm{half}}(s,t)=\{x\in\mathbb R:s\le x<t\}.
$$

For either convention $k$, take all cuts $-\infty=c_0\le c_1\le\cdots\le c_n=+\infty$ and define

$$
 S_k(P,c)=\sum_{i=1}^n P_i(I_k(c_{i-1},c_i)),\qquad
 T_k(P)=\sup_c S_k(P,c),\qquad R_k(P)=n-T_k(P).
$$

The cuts impose a single order even across empty surviving blocks. The surviving masses may differ. With closed intervals, two labels may each retain their own mass at a common endpoint. Repeating a finite cut can retain a whole singleton for an intervening label. Each labelled atom is counted at most once. A repeated infinite cut gives an empty interval under either convention.

Write $p_i(x)=P_i(\{x\})$ for real $x$, set $p_i(\pm\infty)=0$, and put

$$
 \delta=\sup_{i,x}p_i(x),\qquad B_n=\frac{n^2+2n-2}{4},\qquad r_+=\max(r,0).
$$

If $\delta>0$, only finitely many labelled atoms have mass above $\delta/2$, so the supremum is a maximum.

**Theorem.** The closed optimum is attained, and

$$
 \boxed{R_{\mathrm{closed}}(P)^2\le B_n E(P).} \tag{1}
$$

For half-open cuts,

$$
 0\le R_{\mathrm{half}}(P)-R_{\mathrm{closed}}(P)\le(n-1)\delta,\qquad
 \boxed{\bigl(R_{\mathrm{half}}(P)-(n-1)\delta\bigr)_+^2\le B_n E(P).} \tag{2}
$$

The factor $B_n$ is sharp in both bounds. For each $n$ the coefficient $n-1$ of $\delta$ cannot be reduced, even at $E=0$ and for arbitrarily small positive $\delta$. The half-open supremum need not be attained.

Our input is [*Sharp trimming for five or more linearly ordered blocks*, §§1–2 and 6](https://github.com/unti-fourier/thesis-extension-notes/blob/main/05-sharp-trimming-for-linearly-ordered-blocks.md). For atomless laws it gives a maximizing half-open cut, the bound with $B_n$, and an attaining family with $E>0$. We use that theorem only after making the laws atomless. No density or bounded support assumption is imposed on the original laws.

## 2. Expanding each atom in label order

Let $D$ be the union of the sets of atoms of all $P_i$. It is countable. Define

$$
 s_0(x)=0,\qquad s_i(x)=\sum_{j=1}^i p_j(x),\qquad
 w(x)=s_n(x),\qquad \sum_{y\in D}w(y)=\sum_{i=1}^n P_i(D)\le n.
$$

For real $x$ define the left and right endpoints of its expanded interval by

$$
 a(x)=x+\sum_{\substack{y\in D\\y<x}}w(y),\qquad
 b(x)=a(x)+w(x).
$$

Extend both maps by fixing $\pm\infty$. For finite $x<y$,

$$
 x\le a(x)\le b(x)\le x+n,\qquad a(y)-b(x)\ge y-x>0. \tag{3}
$$

Thus distinct points stay strictly ordered, including when $D$ is dense. The finite measure of the jumps makes $b$ right-continuous with left limit $a(x)$ at $x$. Each $p_i$ is Borel since it vanishes off the countable set $D$.

Take independent uniform variables $U_i$ on $[0,1)$, independent of all the $X_i$. Set

$$
 Z_i=a(X_i)+s_{i-1}(X_i)+p_i(X_i)U_i,\qquad Q_i=\operatorname{Law}(Z_i).
$$

The $Z_i$ are independent. Each atom of $P_i$ at $x$ contributes to $Q_i$ the restriction of Lebesgue measure to

$$
 [a(x)+s_{i-1}(x),\,a(x)+s_i(x)).
$$

Indeed, the conditional law is uniform there and its mixing weight equals the interval length. Off $D$ the map is $a$, which is injective by (3). This part also gives no atoms, so every $Q_i$ is atomless.

For distinct input values, (3) preserves their order. For $X_i=X_{i+1}=x$, the construction gives $Z_i\le a(x)+s_i(x)\le Z_{i+1}$. Consequently

$$
 \mathbf 1_{\{Z_i>Z_{i+1}\}}=\mathbf 1_{\{X_i>X_{i+1}\}},
 \qquad E(Q)=E(P),\quad Q=(Q_1,\ldots,Q_n). \tag{4}
$$

## 3. Transporting the cuts in both directions

**Collapse.** For $t\in\mathbb R$ define the nondecreasing generalized inverse

$$
 \pi(t)=\inf\{x\in\mathbb R:b(x)\ge t\},\qquad
 \pi(\pm\infty)=\pm\infty.
$$

The infimum is finite by (3). Right continuity gives $b(\pi(t))\ge t$, and taking the left limit gives $a(\pi(t))\le t$. By strict separation in (3), $\pi(t)$ is the unique $x$ such that $a(x)\le t\le b(x)$. In particular $\pi(Z_i)=X_i$.

Given any expanded cuts $d$, take $c_i=\pi(d_i)$. Monotonicity gives

$$
 d_{i-1}\le Z_i<d_i\quad\Longrightarrow\quad c_{i-1}\le X_i\le c_i.
$$

Thus $S_{\mathrm{half}}(Q,d)\le S_{\mathrm{closed}}(P,c)$. The inequality can be strict if a cut splits a label's interval.

**Lift.** Conversely, for fixed original cuts $c$ take

$$
 d_i=a(c_i)+s_i(c_i)\qquad (0\le i\le n), \tag{5}
$$

with $d_i=c_i$ at either infinity. The lifted cuts are ordered by (3) at distinct real points and by the nondecreasing partial sums at repeated points. Repeated infinite endpoints stay fixed. They satisfy $\pi(d_i)=c_i$.

If $c_{i-1}<X_i<c_i$, (3) places $Z_i$ strictly between the lifted cuts. At a finite lower endpoint $X_i=c_{i-1}=x$, we have $Z_i\ge a(x)+s_{i-1}(x)=d_{i-1}$. At a finite upper endpoint $X_i=c_i=x$ with $p_i(x)>0$, we have $Z_i<a(x)+s_i(x)=d_i$ because $U_i<1$. If $p_i(x)=0$, this last endpoint event has probability zero for the fixed cut. When $c_{i-1}=c_i=x$ is finite, $[d_{i-1},d_i)$ is precisely the label’s interval at $x$, of length $p_i(x)$. This proves the reverse inclusion almost surely for (5), including a run of repeated cuts.

Hence each original closed score equals its lifted half-open score. Together with collapse this gives

$$
 T_{\mathrm{closed}}(P)=T_{\mathrm{half}}(Q). \tag{6}
$$

Collapsing a maximizing cut for the atomless family $Q$ now attains the left side. Equations (4) and (6) transfer the atomless bound to (1).

## 4. The cost of requiring a partition

At the same original cuts the score difference is exactly

$$
 S_{\mathrm{closed}}(P,c)-S_{\mathrm{half}}(P,c)
   =\sum_{i=1}^{n-1}p_i(c_i)\le(n-1)\delta. \tag{7}
$$

Only the right endpoint of label $i$ is lost, even when its two endpoints coincide. Taking suprema gives the first part of (2). The positive part in (2) is bounded by $R_{\mathrm{closed}}(P)$, so (1) gives the second part. The atomless attaining family from the cited theorem has $\delta=0$ and identical scores in both conventions. It proves sharpness of $B_n$ in each.

**Shared atoms.** Fix $0<h\le 1/2$. Let $U_{s,t}$ denote the uniform probability law on $(s,t)$ and $\delta_x$ the point mass at $x$. Take

$$
 \begin{aligned}
 P_1&=(1-h)U_{0,1}+h\delta_1,\\
 P_i&=h\delta_{i-1}+(1-2h)U_{i-1,i}+h\delta_i
                   &&(2\le i\le n-1),\\
 P_n&=h\delta_{n-1}+(1-h)U_{n-1,n}.
 \end{aligned}
$$

Here $\delta=h$ and $E=0$ because $X_i\le i\le X_{i+1}$ almost surely. The internal cuts $c_i=i$ keep all mass under the closed convention. Every half-open partition assigns each of the $n-1$ distinct shared points to just one label, losing at least $h$ at each point. The same cuts $c_i=i$ lose exactly this much. Thus $R_{\mathrm{half}}=(n-1)h$. For an example with all internal cuts repeated, take $P_i=\delta_0$ for every $i$. Placing all internal cuts at zero gives $T_{\mathrm{closed}}=n$, while every half-open partition has score one.

**A supremum without a maximum.** Take $P_1=\delta_0$ and $P_i=U_{i-2,i-1}$ for $2\le i\le n$. With $c_1=\varepsilon\in(0,1)$ and $c_i=i-1$ for $2\le i<n$, the half-open score is $n-\varepsilon$. Yet $c_1\le0$ loses the first atom, and $c_1>0$ loses positive mass from the second label. Hence $T_{\mathrm{half}}=n$ with no maximizing cuts.

## 5. Relation to existing results

**Closed endpoints and last passage.** [Dauvergne, Nica and Virág (2021), §2.1, equations (5)–(7), and Lemmas 2.1–2.4](https://arxiv.org/pdf/2106.09836#page=7) already allow closed path segments and count jumps at both endpoints. Map the extended line increasingly onto $[0,1]$ by a homeomorphism, put the right-continuous CDF of each transformed law $P_i$ on line $n+1-i$, and extend it constantly beyond $1$. A single path from $(0,n)$ to $(1,1)$ has exactly the closed score. Their optimizer existence result therefore also gives closed attainment. The transfer above additionally identifies this score optimum with an atomless optimum at the same strict inversion energy.

**Randomizing jumps.** For one CDF $F$, the distributional transform uses $F(X-)+U(F(X)-F(X-))$ with an independent uniform $U$. [Oertel (2015), Proposition 2.16 and Theorem 2.18](https://arxiv.org/html/1312.4997) proves uniformity and recovery by a generalized inverse for the Rüschendorf transform. Here all labels share one expanded line, and the output laws need only be atomless. Subdividing its jumps in label order is what keeps ties from creating inversions and allows the lift (5).

**Cutoffs and adjacent comparisons.** Write $F_i(t)=\Pr(X_i\le t)$, with $F_i(t-)=\Pr(X_i<t)$ and the usual values at infinity. The closed score equals

$$
 1+\sum_{i=1}^{n-1}\bigl(F_i(c_i)-F_{i+1}(c_i-)\bigr).
$$

The half-open score uses $F_i(c_i-)$ in the first term as well. [Syring (2021), §2.1, equation (1)](https://arxiv.org/pdf/2108.04898#page=5) uses strictly ordered cutoffs and right-continuous CDFs on both sides of each contrast. For the mean strict adjacent success probability $P_A=(n-1)^{-1}\sum_{i=1}^{n-1}\Pr(X_i<X_{i+1})$ used in [Maiti et al. (2019), §3.3](https://arxiv.org/pdf/1904.10046#page=8), the exact identity here is

$$
 (n-1)(1-P_A)=E(P)+\sum_{i=1}^{n-1}\Pr(X_i=X_{i+1}).
$$

These endpoint and tie terms explain why the atomless note's comparison in §7 needs qualification for arbitrary laws. The comparisons above concern the cited formulations only. They do not establish priority.
