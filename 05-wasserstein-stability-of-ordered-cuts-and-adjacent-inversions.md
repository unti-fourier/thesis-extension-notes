# Wasserstein stability of ordered cuts and strict adjacent inversions

**Work in progress.** The estimates and examples have been independently checked on paper. This note has not been peer reviewed or verified in Lean. Priority has not been assessed.

## 1. Two quantities and two stability estimates

Fix an integer $n\ge 2$ and a real number $M>0$. Let $P=(P_i)_{i=1}^n$ and $Q=(Q_i)_{i=1}^n$ be families of Borel probability measures on $\mathbb R$ with finite first moments. Each $P_i$ has a Lebesgue density bounded by $M$. The $Q_i$ may have atoms. Write

$$
w_i=W_1(P_i,Q_i)=\inf\mathbb E|X_i-Y_i|,\qquad W=\sum_{i=1}^n w_i,
$$

where the infimum runs over couplings of $P_i$ and $Q_i$.

For either family $F$, take all ordered cuts $-\infty=c_0\le c_1\le\cdots\le c_n=+\infty$. Put $I_i(c)=\{x\in\mathbb R:c_{i-1}\le x\le c_i\}$ and define

$$
S(F,c)=\sum_{i=1}^n F_i(I_i(c)),\qquad
T_{\rm closed}(F)=\sup_c S(F,c),\qquad
E(F)=\sum_{i=1}^{n-1}(F_i\otimes F_{i+1})\{(x,y):x>y\}.
$$

The cuts impose one linear order across empty blocks. Two labels may keep their respective atoms at a shared endpoint. Equal finite endpoints give a singleton, and equal infinite endpoints give the empty set. The inversion sum uses independent draws from adjacent labels. Ties contribute zero.

**Theorem.** For every such pair of families,

$$
\left|T_{\rm closed}(P)-T_{\rm closed}(Q)\right|
\le \min\{n-1,\,2\sqrt{(n-1)MW}\}, \tag{1}
$$

$$
|E(P)-E(Q)|\le \min\{n-1,\,2MW\}. \tag{2}
$$

For fixed $n,M$, the right side of (1) is attained at every prescribed $W\ge 0$. The same modulus holds for the removal cost $n-T_{\rm closed}$. In (2) the coefficient $2$ of $MW$ is best possible, even for arbitrarily small positive $W$. We do not determine the exact global modulus of $E$ here.

## 2. Mass crossing a cut

Choose independent couplings $(X_i,Y_i)$ across labels and write $a_i=\mathbb E|X_i-Y_i|$. The costs $a_i$ can approach $w_i$ simultaneously. Fix $c$ and abbreviate $I_i=I_i(c)$. Put $d_1=d_n=1$ and $d_i=2$ for $1<i<n$.

Consider either crossing event $C$, from $I_i$ to its complement or in the reverse direction, and let $m=\Pr(C)$. On $C$ with $|X_i-Y_i|\le r$, the starting point lies in a strip of width $r$ on the starting side of a finite endpoint. For each direction the strips have total length at most $d_i r$. Entry into a singleton uses two exterior strips. Exit from it has probability zero under $P_i$. An empty interval or the whole line admits no crossing.

Thus $\Pr(C,\ |X_i-Y_i|\le r)\le d_iMr$. Writing $t_+=\max(t,0)$ and integrating the tail gives

$$
a_i\ge\int_0^\infty\Pr(C,\ |X_i-Y_i|>r)\,dr
\ge\int_0^\infty(m-d_iMr)_+\,dr
=\frac{m^2}{2d_iM}.
$$

The absolute change in interval mass is the absolute difference of the two crossing probabilities, hence at most the larger one. Summing and applying Cauchy–Schwarz gives

$$
|S(P,c)-S(Q,c)|\le\sum_i\sqrt{2d_iMa_i}
\le 2\sqrt{(n-1)M\sum_i a_i}.
$$

Let $a_i\to w_i$ and use $|T_{\rm closed}(P)-T_{\rm closed}(Q)|\le\sup_c|S(P,c)-S(Q,c)|$. No maximizing cut is needed. Giving one label the whole line shows $1\le T_{\rm closed}\le n$, proving (1).

## 3. Directional costs for strict inversions

For the same couplings put

$$
u_i=\mathbb E(Y_i-X_i)_+,\qquad v_i=\mathbb E(X_i-Y_i)_+,\qquad
A=\sum_i a_i=\sum_i(u_i+v_i).
$$

A new inversion on edge $(i,i+1)$ requires $X_i\le X_{i+1}$ and $Y_i>Y_{i+1}$. Then

$$
0\le X_{i+1}-X_i\le (Y_i-X_i)_++(X_{i+1}-Y_{i+1})_+.
$$

The gap is at most twice one of the two summands. For the first possibility, condition on $(X_i,Y_i)$. The independent $X_{i+1}$ must lie in the interval starting at $X_i$ of length $2(Y_i-X_i)_+$. Its conditional probability is at most $2M(Y_i-X_i)_+$. Conditioning on the other pair for the second possibility gives a total bound of $2M(u_i+v_{i+1})$.

A lost inversion has $X_i>X_{i+1}$ and $Y_i\le Y_{i+1}$, including a final tie. Now $X_i-X_{i+1}\le (X_i-Y_i)_++(Y_{i+1}-X_{i+1})_+$. The same argument bounds its probability by $2M(v_i+u_{i+1})$. Summing the two directions separately gives

$$
\begin{aligned}
E(Q)-E(P)&\le 2M(A-u_n-v_1),\\
E(P)-E(Q)&\le 2M(A-v_n-u_1).
\end{aligned}
$$

Each interior label contributes its two directional costs on different edges. Dropping the nonnegative endpoint corrections and letting $A\to W$ gives (2), since $0\le E\le n-1$.

## 4. Simultaneous equality up to the retention threshold

Let $L=1/(2M)$ and $W_\ast=(n-1)/(4M)$. We first attain equality in both (1) and (2) for every $0\le W\le W_\ast$. Take every $P_i$ uniform on $[-L,L]$. For $0\le h\le L$, move the following portions to zero and fix all other points to obtain $Q_i$.

| Label | Portion moved |
|---|---|
| $1$ | $(0,h)$ |
| $1<i<n$ | $(-h,h)$ |
| $n$ | $(-h,0)$ |

Each move satisfies $|X_i-Y_i|=|X_i|-|Y_i|$. The difference of the two absolute first moments is a lower bound on every coupling cost, so these couplings are optimal. Each end costs $Mh^2/2$ and each interior label costs $Mh^2$. Thus $W=(n-1)Mh^2$.

Every cut scores one for the common atomless law. For $Q$, put all internal cuts at zero. Each end keeps $1/2+Mh$ and each interior singleton keeps $2Mh$. By (1),

$$
T_{\rm closed}(Q)-T_{\rm closed}(P)=2(n-1)Mh
=2\sqrt{(n-1)MW}.
$$

On each edge, if both starting points lie in $(-h,h)$, the left image is nonpositive and the right image is nonnegative. Outside this square the comparison is unchanged almost surely. The two independent uniform draws give equal mass to either strict order inside the square. Hence

$$
E(P)-E(Q)=(n-1)\frac{(2Mh)^2}{2}=2MW.
$$

**Beyond the retention threshold.** At $h=L$ the closed score for $Q$ reaches $n$ and $W=W_\ast$. For any prescribed $W>W_\ast$, translate the resulting $Q_1$ to the left by $W-W_\ast$, leaving the other labels fixed. The first transport moves only to the left, so its cost equals the difference of the means both before and after translation. The total cost therefore increases by exactly $W-W_\ast$. The zero cuts still keep every label. This proves global sharpness of (1). In this translated family $E(Q)=0$, so $E(P)-E(Q)=(n-1)/2$ stays fixed and (2) is strict for $W>W_\ast$.

## 5. Shared atoms without a density bound

Take $n=2$, $P=(\delta_0,\delta_0)$ and $Q=(\delta_h,\delta_0)$ with $h>0$. Define $T_{\rm half}$ by taking the supremum with $c_{i-1}\le x<c_i$ instead. Then $W=h$ and

| Family | $T_{\rm closed}$ | $T_{\rm half}$ | $E$ |
|---|---:|---:|---:|
| $P$ | 2 | 1 | 0 |
| $Q$ | 1 | 1 | 1 |

The common cut through zero keeps both original atoms under the closed convention. After the move, no ordered cut keeps both. Neither quantity in (1)–(2) admits a uniform modulus tending to zero over arbitrary laws. Moving the first atom to $-h$ instead raises $T_{\rm half}$ to two while $T_{\rm closed}$ stays two and $E$ stays zero. For $n>2$, append $P_i=Q_i=\delta_{h+i}$ for $3\le i\le n$. Take $c_1=0$ and $c_i=h+i+1/2$ for $2\le i<n$ to keep all added labels while attaining the two-label optima. Conversely, extending the second interval to $+\infty$ can only increase the score of the first two labels. Thus both optimal scores increase by exactly $n-2$, and no inversions are added.
