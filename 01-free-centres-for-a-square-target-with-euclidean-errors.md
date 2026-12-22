# Free centres for a square target with Euclidean errors

*Work in progress · 20 December 2026*

**Status.** The mathematical argument and the full English draft have passed an independent written check. This note is unrefereed and has not been verified in Lean. Priority is unassessed.

**Result.** A compact family of bounded prescriptions on one fully split Stacey space admits no locally Lipschitz selection of best continuous affine approximants near a particular prescription, even with completely free centres. The same obstruction holds for the centres alone. Both conclusions already hold on the subfamily consisting of $A_s$ and $C_s$, where the critical error is identically one. On the family constructed here the optimal uniform Hölder exponent is $1/2$.

## 1. The free choice problem

Use the space and error of *Forced tips for a square target with Euclidean errors*, §1. The target is $K=[-2,2]^2$. The compact base is the disjoint union
$$
 X=\{x_\ast\}\sqcup(\mathbb N\cup\{\infty\}),\qquad
 \mathbb N=\{1,2,\ldots\},
$$
where $x_\ast$ is isolated and the second component is the one-point compactification of $\mathbb N$. There are two tips over every point. In the coordinate model the state space is
$$
 \mathcal S=\{(\mu,w):\mu\text{ is a Borel probability on }X,\quad
 w\in[-1,1]^X,\quad |w_x|\le\mu(\{x\})\text{ for every }x\}.
$$
Probabilities carry the weak topology induced by continuous functions, and $w$ carries the coordinatewise topology. Set
$$
 j_0(x)=(\delta_x,0),\qquad j_\pm(x)=(\delta_x,\pm\mathbf 1_{\{x\}}).
$$
Thus $j_0(x)$ is the midpoint of $j_+(x)$ and $j_-(x)$.

A prescription assigns labels $p_x^\pm\in K$ to the tips. No continuity of either label function on the base is required. In the relative topology of the tips, each tip is isolated by its own signed coordinate. For continuous affine $F:\mathcal S\to K$ write
$$
 \mathcal E_p(F)=\sup_{x,\sigma=\pm}\|F(j_\sigma(x))-p_x^\sigma\|_2,\qquad
 \delta(p,p')=\sup_{x,\sigma=\pm}\|p_x^\sigma-{p'}_x^\sigma\|_2 .
$$
Let $r_p=\inf_F\mathcal E_p(F)$ over all such maps. Write $\mathcal A(p)$ for all minimizers and $\mathcal C(p)=\{F\circ j_0:F\in\mathcal A(p)\}$ for their centres. The centre can be chosen afresh for every prescription. We use the uniform norm of Euclidean values on $\mathcal S$ for maps and on $X$ for centres.

## 2. Three constraints at the limit point

For parameters used below let $P(a,b,s)$ have labels
$$
 p_{x_\ast}^\pm=(a,0),\qquad p_n^\pm=((-1)^n a,0),\qquad
 p_\infty^-=(a,0),\qquad p_\infty^+=(a-2b,2s).
$$
Each prescription uses at most three distinct labels. Denote the two alternating values by $L=(-a,0)$ and $R=(a,0)$. The prescribed midpoint and half-difference at infinity are
$$
 m=(a-b,s),\qquad h=(-b,s).
$$

For any competitor put $t=\mathcal E_p(F)$, $z=F(j_0(\infty))$ and $F(j_\pm(\infty))=z\pm v$. The even and odd subsequences of $j_+(n)$ both converge to $j_0(\infty)$ because $\delta_n$ converges weakly to $\delta_\infty$ and the moving unit coordinates converge pointwise to zero. Continuity gives
$$
 \|z-L\|_2,\ \|z-R\|_2\le t .
$$
Averaging the two squared errors at infinity gives
$$
 \|z-m\|_2^2+\|v-h\|_2^2
 =\tfrac12\sum_{\sigma=\pm1}\|(z-m)+\sigma(v-h)\|_2^2
 \le t^2 . \tag{1}
$$
Thus the closed Euclidean ball of centre $z$ and radius $t$ contains $L,R,m$. If two of these points are $2t$ apart, their midpoint is forced. If also $\|z-m\|_2=t$, then (1) forces both realized tips at infinity.

## 3. Exact unrestricted critical errors

For $0\le s\le1/2$ let
$$
 b_s=1-\sqrt{1-s^2}=\frac{s^2}{1+\sqrt{1-s^2}},\qquad q_s=\sqrt{1-s^2/4}.
$$
The table gives each prescription $D$, its critical error, and the values forced at infinity for **every** best approximant.

| $D$ | Prescription | $r_D$ | Centre $z_D$ | Half-difference $h_D$ |
|---|---|---|---|---|
| $A_s$ | $P(1,b_s,s)$ | $1$ | $(0,0)$ | $(-b_s,s)$ |
| $B_s$ | $P(1,0,s)$ | $\sqrt{1+s^2/4}$ | $(0,s/2)$ | $(0,s)$ |
| $C_s$ | $P(q_s,0,s)$ | $1$ | $(0,s/2)$ | $(0,s)$ |

All labels lie in $[-1,1]^2$, since $0\le b_s\le s^2\le1/4$ and $2s\le1$. The three curves are continuous in $\delta$ and meet at $p_0=A_0=B_0=C_0$. Their union is compact.

For $A_s$ the two alternating values are at distance two, forcing error at least one and $z=0$ at equality. Here $\|m\|_2^2=(1-b_s)^2+s^2=1$. For $B_s,C_s$ the pair $L,m$ is at distance $2\sqrt{a^2+s^2/4}$, with midpoint $(0,s/2)$. The distance from that midpoint to $R$ is also $\sqrt{a^2+s^2/4}$. This gives the lower bounds in the table and forces $z_D$ at equality. In all three cases (1) then forces $v=h_D$.

To attain these bounds on the entire state space define
$$
 F_D(\mu,w)=z_D+w_\infty h_D . \tag{2}
$$
The coordinate $w_\infty$ is continuous, and the formula is affine. Its range lies in $[-1/4,1/4]\times[-3/4,3/4]\subset K$. The half-difference is supported at the singleton $\{\infty\}$. On tips over $x_\ast$ and all $n$, the output is $z_D$ and the error is $r_D$. At infinity the errors at both tips equal $\|z_D-m\|_2=r_D$. This proves the table without imposing a centre on the competitors.

## 4. Separation of all optimal choices

For two nonempty sets of maps let $\operatorname{gap}(U,V)=\inf_{u\in U,v\in V}\|u-v\|_\infty$. This measures the smallest possible distance between choices. For any two members $D,D'$ of the family,
$$
 \begin{aligned}
 \operatorname{gap}(\mathcal C(D),\mathcal C(D'))&=\|z_D-z_{D'}\|_2,\\
 \operatorname{gap}(\mathcal A(D),\mathcal A(D'))&=
 \max_{\sigma=\pm1}\|(z_D-z_{D'})+\sigma(h_D-h_{D'})\|_2 .
 \end{aligned} \tag{3}
$$
Evaluation at the forced midpoint and forced tips gives the lower bounds. The maps (2) attain both. Their centres are constant on $X$, and the norm of their difference is convex as a function of $w_\infty\in[-1,1]$, with both endpoints realized. No uniqueness away from infinity is needed.

For $D=B_s$ or $D=C_s$ this yields
$$
 \operatorname{gap}(\mathcal C(A_s),\mathcal C(D))=s/2,\qquad
 \operatorname{gap}(\mathcal A(A_s),\mathcal A(D))=\sqrt{s^2/4+b_s^2}.
$$
Only the plus label at infinity changes between $A_s$ and $B_s$, giving $\delta(A_s,B_s)=2b_s$. To keep both critical errors exactly one, compare $A_s$ with $C_s$. Put $d_s=1-q_s=s^2/(4(1+q_s))$. Then
$$
 \delta(A_s,C_s)=\max\{d_s,2b_s-d_s\}=2b_s-d_s,
$$
since $0\le d_s\le s^2/4$ and $s^2/2\le b_s\le s^2$. In either comparison
$$
 \tfrac34s^2\le\delta(A_s,D)\le2s^2.
$$

For every selection $T$ of either centres or full best approximants and any $\gamma>1/2$,
$$
 \frac{\|T(A_s)-T(C_s)\|_\infty}{\delta(A_s,C_s)^\gamma}
 \ \ge\ 2^{-1-\gamma}s^{1-2\gamma}\ \longrightarrow\ \infty
 \qquad(s\downarrow0).
$$
Every neighbourhood of $p_0$ in the constant-error subfamily contains these pairs for all sufficiently small positive $s$. In particular, allowing a new optimal centre for every input cannot give a uniform Lipschitz selection.

## 5. The exponent on this family

The explicit maps (2) give a matching upper estimate on the union of the three curves. For two inputs write $\delta=\delta(D,D')$ and arrange $r_D\ge r_{D'}$. Corresponding members of the triples $L,R,m$ differ by at most $\delta$, as do the prescribed half-differences. Take the pair in the first triple at distance $2r_D$ with midpoint $z_D$. Both points are within $r_{D'}+\delta$ of $z_{D'}$. Averaging the two squared distances gives
$$
 \|z_D-z_{D'}\|_2^2+r_D^2\le(r_{D'}+\delta)^2.
$$
Consequently
$$
 \|F_D-F_{D'}\|_\infty\le \delta+\sqrt{2r_{D'}\delta+\delta^2}.
$$
The radii and input distances are bounded, so this is a uniform $1/2$-Hölder estimate for the maps and their centres on this family.

The obstruction in §4 concerns pairs of nearby inputs. For comparison with $p_0$ alone the same selection satisfies
$$
 \|F_{D_s}-F_{p_0}\|_\infty\le s/2+\sqrt{s^2+s^4}\le 2s\le\delta(D_s,p_0)
 \qquad(D_s\in\{A_s,B_s,C_s\}),
$$
where the last bound uses the second coordinate of the plus label at infinity.

## 6. Relation to the prescribed-centre results

In *Forced tips for a square target with Euclidean errors*, §4, one common best map works for the entire example when the centre is free. There the varying labels are at an isolated point. Here continuity at the accumulation point couples the two alternating limits to the prescribed midpoint there. The resulting separation applies to all optimal choices.

In *Lipschitz realization of prescribed centres for fixed polytope targets*, Theorems 1 and 4, the tip errors use the maximum norm. The Euclidean norm selects a half-difference from a polytope. Here the error constraints themselves are Euclidean balls. The matching upper estimate in §5 concerns only the displayed family. The general conclusion for bounded prescriptions on this fixed model is the impossibility of a Lipschitz selection.
