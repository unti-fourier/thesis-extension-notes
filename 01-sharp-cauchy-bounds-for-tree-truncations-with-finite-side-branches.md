# Sharp Cauchy bounds for tree truncations with finite side branches

*Work in progress · 20 December 2026*

**Status.** The mathematical argument and the full English text have passed an independent written check. This draft has not received peer review. It has not been verified in Lean. Priority is unassessed.

**Summary.** A branch attached before level $k$ can still contribute to the Cauchy error after level $k$. We bound the error on finite windows and infinite tails, with matching examples for $k\ge1$ and windows spanning at least two steps. The bounds use the variation seen by infinite rays and the deviations on finite branches. For a branch crossing the cut we also compare with its values at the cut. On one fixed prescription the usual coordinatewise clipping rule can turn a centre error of order $s$ into an affine error of order $\sqrt{s}$. On the same sequence a different realization preserves every centre distance exactly.

## 1. Truncations and realizations

Let $T$ be a locally finite rooted tree, with vertex set $V$, end space $X$ and root at depth zero. In $L=V\sqcup X$ the vertices are isolated. A neighbourhood base at an end consists of the cylinders $U_v$ along its ray, each containing $v$, its descendants and all the ends through $v$. Each level is finite. The finite discrete truncations give $L$ as their compact metrizable inverse limit.

Write $\pi_n$ for truncation at depth $n$, fixing shorter paths. We use exact compatibility on all retained vertices, including the last level. Thus one assignment $a:V\to K$ gives all the functions
$$
 K=\{z\in\mathbb R^2:\|z\|_2\le1\},\qquad
 u_n(x)=a(\pi_n x),\qquad g_n=u_n|_X.
$$
The disc is Euclidean. Distances, diameters and errors use $|z|_\infty=\max_i|z_i|$, and $\|f\|_Y=\sup_{y\in Y}|f(y)|_\infty$. Write $\operatorname{osc}_A f=\operatorname{diam}_\infty f(A)$. Empty maxima and suprema of nonnegative quantities are zero.

We use the fully split Stacey model. On $\widehat L=L\times\{0,+1,-1\}$ the two tips over each point are isolated. Basic neighbourhoods of $(x,0)$ consist of that point and all three points over each $y\in U\setminus\{x\}$ for an open neighbourhood $U$ of $x$. The state space $\mathcal S$ consists of positive unital linear functionals on the real continuous functions satisfying $2f(x,0)=f(x,+1)+f(x,-1)$, with the weak-star topology. Write $j_0,j_\pm$ for the evaluation states.

The realization $Z_n$ assigns $u_n(x)$ to both tips at $x$. Its coordinates at a state are the state applied to the two lifted coordinates. More generally, a half-difference $h_n\in c_0(L_{\rm d},\mathbb R^2)$ gives tip values $u_n(x)\pm h_n(x)$, assumed to lie in $K$. Here $c_0$ means that each positive threshold is reached at only finitely many points. The resulting functions are continuous on $\widehat L$ since a central neighbourhood can exclude those finitely many exceptional fibres apart from its own, whose tips are already excluded. The midpoint identity holds. Applying states gives continuous affine maps into $K$ by the supporting inequalities of the disc.

For any two such maps the uniform distance on $\mathcal S$ equals the supremum of their tip distances. The midpoint identity bounds the central differences by this supremum, positivity preserves the bound, and all tip evaluations are states. In particular
$$
 \|Z_m-Z_n\|_{\mathcal S}=\|u_m-u_n\|_L. \tag{1}
$$
The same equality holds if one common admissible half-difference is used at every stage. A centre alone need not specify the two tips.

## 2. The cut and the error bounds

Let $V_\infty$ consist of the vertices on infinite rays. When $X=\varnothing$ the tree is finite. Indeed, an infinite finitely branching tree would allow successive choices of a child with infinitely many descendants. In this finite case only, use the root as $V_\infty$.

Each component $R$ of $V\setminus V_\infty$ is finite by the same argument. It attaches to a single vertex $b_R\in V_\infty$. Write $d_R=|b_R|$ and $h_R=\max_{w\in R}|w|$ for depths. The attachment vertex itself is outside $R$.

Fix integer levels $0\le k\le N$. We allow $N=\infty$, meaning a supremum over finite stages only. Suppress the window $[k,N]$ in the notation and put
$$
 \begin{aligned}
 W&=\sup_{k\le i\le j\le N}\|Z_j-Z_i\|_{\mathcal S},&
 D&=\sup_{k\le i\le j\le N}\|g_j-g_i\|_X,\\
 E&=\sup_{k\le j\le N}\|Z_j-Z_k\|_{\mathcal S},&
 D^0&=\sup_{k\le j\le N}\|g_j-g_k\|_X,\\
 \Omega&=\sup_{k\le j\le N}\max_{|v|=k}\operatorname{osc}_{U_v}u_j .
 \end{aligned}
$$
For finite $N$ we will see that $E=\|Z_N-Z_k\|_{\mathcal S}$. Define the branch deviations
$$
 B_R(N)=\max_{\substack{w\in R\\|w|\le N}}|a(w)-a(b_R)|_\infty,\qquad
 B_R=B_R(\infty).
$$
Use the following three quantities.
$$
 \begin{aligned}
 P&=\sup_{k\le d_R<N} B_R(N),\\
 Q&=\sup_{d_R<k<\min(h_R,N)} B_R(N),\\
 C&=\sup_{\substack{R,\ w\in R\\d_R<k<|w|\le N}}
              |a(w)-a(\pi_k w)|_\infty .
 \end{aligned} \tag{2}
$$
The first term uses attachments at or below the cut. The second uses earlier attachments whose branches reach strictly beyond it. The third measures the latter branches from the depth-$k$ ancestor on each path. Only finitely many components can enter $Q$ or $C$ at a fixed $k$, even if the branch lengths are unbounded. We have $C\le2Q$.

**Theorem.** For every such window,
$$
 \boxed{\max(D,P,C)\le W\le
 U:=\max\{D+P,\ 2P,\ 2\min(Q,C)\}.} \tag{3}
$$
In particular $\max(D+P,2P,2Q)$ is an upper bound using only the original attachment deviations and the end data. The comparison with the first stage in the window satisfies
$$
 \boxed{\max(D^0,P-D^0,C)\le E\le\max(D^0+P,C).} \tag{4}
$$
A version with a single branch quantity uses $T_{k,N}=\max(P,C)$. Equivalently, compare each $w\in R$ with $k<|w|\le N$ to its ancestor at depth $\max(k,d_R)$ and take the supremum of these distances. Then
$$
 \max(D,T_{k,N})\le W\le\max(D+T_{k,N},2T_{k,N}).
$$
In particular $W\le2\max(D,T_{k,N})$. Moreover $W\le\Omega\le2E\le2W$. When all vertices extend to ends these formulas give $W=D$, $E=D^0$ and $D\le\Omega\le2D$.

*Proof.* Write $v\preceq w$ for ancestry, including equality. Compatibility and (1) give
$$
 W=\sup_{\substack{v\preceq w\\ k\le |v|\le|w|\le N}}|a(w)-a(v)|_\infty. \tag{5}
$$
Indeed, two truncations of the same point give comparable vertices. Paths ending before $k$ contribute zero. Conversely, evaluating at $w$ at the two indicated depths recovers each term. Restricting to pairs in $V_\infty$ gives $D$, since the deeper vertex then extends to an end. For the finite-tree convention both of these restricted quantities are zero. Requiring $|v|=k$ in (5) gives $E$, and restricting further to $V_\infty$ gives $D^0$. At finite $N$ the pair of stages $k,N$ already captures every difference from level $k$ by evaluating at the intermediate vertex $w$ itself.

The lower bound in (3) follows by taking pairs in $V_\infty$, pairs starting at $b_R$ for $P$, and pairs starting at $\pi_k w$ for $C$. For the upper bound, the case $w\in V_\infty$ costs at most $D$. Otherwise the deeper vertex $w$ belongs to some $R$.

* If $d_R\ge k$ and $v\in V_\infty$, the path through $b_R$ costs at most $D+P$. If $v\in R$, comparison with the same $b_R$ costs at most $2P$.
* If $d_R<k$, a nonzero comparison lies in a branch crossing the cut. Both vertices have the same depth-$k$ ancestor. Comparison through that ancestor costs at most $2C$, and comparison through $b_R$ costs at most $2Q$.

This proves (3). For (4), the initial vertex of the comparison is always $\pi_k w$. A crossing branch contributes at most $C$, with supremum exactly $C$ over those comparisons. When $d_R\ge k$, the vertices $w$ and $b_R$ have the same depth-$k$ ancestor. The displacement from that ancestor to $b_R$ is at most $D^0$. The triangle inequality gives the upper bound and $P\le E+D^0$.

If $N=k$, all the quantities in (3) and (4) vanish. If $N=k+1$, then $W=E=\max(D,P,C)$ because a branch entering $P$ must attach at depth $k$.

For $W\le\Omega$, evaluate a comparable pair at the later depth in its common depth-$k$ cylinder. For $\Omega\le2E$, compare both values with the constant value of $u_k$ on that cylinder. $\square$

**Rates and convergence.** Set $N=\infty$. If $(B_R)_R\in c_0$, define
$$
 H(\tau)=\max\bigl(\{0\}\cup\{h_R:B_R>\tau\}\bigr),\qquad \tau>0.
$$
For $k\ge H(\tau)$, both $P$ and $Q$ are at most $\tau$, so
$$
 W\le\max(D+\tau,2\tau). \tag{6}
$$
Conversely $W\ge P$ and only finitely many branches attach before any fixed level. Hence $W\to0$ exactly when $D\to0$ and $(B_R)_R\in c_0$. This recovers the qualitative criterion. The delay in (6) depends on the **last depths** of exceptional branches. If the tree has finite height $h$, all Cauchy moduli vanish for $k\ge h$.

For a family of assignments on one fixed tree, convergence is uniform over the family exactly when the end moduli vanish uniformly and $(\sup_a B_R(a))_R\in c_0$. For sufficiency use the same $H(\tau)$ in (6) with those suprema in place of $B_R$. Necessity follows from $D,P\le W$.

## 3. Sharpness at the same cut

**The two envelopes in (3).** Fix any $k\ge1$, $N\ge k+2$. For every
$$
 0\le d,p,q\le\tfrac14,\qquad 0\le c\le2q,
$$
we obtain the same $(D,P,Q,C)=(d,p,q,c)$ and the same individual attachment maxima $B_R$ in two assignments attaining the lower and upper bounds respectively.

Use a single infinite ray $v_0,v_1,\ldots$ with $|v_i|=i$. All values below are scalar multiples of $e_1=(1,0)$. Give $v_{k+1}$ value $d$ and all other ray vertices value zero. At each of the three indicated attachment vertices add one finite path. List its values in order away from the attachment, omitting the attachment itself. Put $s=\min(q,c)$.

| Attachment | Lower example | Upper example |
|---|---|---|
| $v_{k-1}$ | $q-c,\ q,\ q$ | $q-c,\ q,\ q-2s$ |
| $v_k$ | $p,\ p$ | $p,\ -p$ |
| $v_{k+1}$ | $d-p$ | $d+p$ |

On the first path the value at the cut is $q-c$. Its maximum absolute value on the path is $q$ and the maximum displacement from the cut is $c$, since $|c-2s|\le c$. The diameter from the cut onward is $c$ in the lower example and $2s$ in the upper example. The second path gives $p$ and $2p$ respectively. On the third path the comparison includes its ray ancestors down to depth $k$. The values $0,d,d-p$ have diameter $\max(d,p)$ and $0,d,d+p$ have diameter $d+p$. Vertices in different side branches are incomparable. Formula (5) now gives both claimed equalities. In particular no bound using only these four numbers improves either envelope on the indicated parameter range.

Taking $q=c=0$ proves sharpness of both bounds in terms of $D$ and $T_{k,N}$, including the factor two when $d=0<p$. At $k=0$ the same construction with the first path omitted proves sharpness for $Q=C=0$. Omitting the middle path in the general construction gives equality at the two ends of (4), with $D^0=d$. The two starting-stage errors are $\max(d,|d-p|,c)=\max(d,p-d,c)$ and $\max(d+p,c)$. If only the original $B_R$ are recorded, making the first path constant $q,q,q$ preserves $Q=q$ and gives $C=0$. The upper example with $c=q$ yields the full $2Q$ contribution. The cylinder factor two is also attained by placing two terminal children with values $p,-p$ at $v_k$ on an otherwise zero ray. Then $W=E=p$ and $\Omega=2p$.

**Unbounded lengths.** On a ray attach a path of length $j+3$ at depth $d_j$ for each $j\ge1$. Take $d_1=1$, $h_j=d_j+j+3$ and $d_{j+1}=h_j+1$. Give the last two vertices on this path values $t_j,-t_j$ and all other vertices zero, where $0<t_1\le1/4$ and $t_{j+1}=t_j^2$. At $k=h_j-2$ and $N=\infty$,
$$
 D=0,\qquad P=t_{j+1},\qquad Q=C=t_j,\qquad W=2t_j.
$$
Thus $W/(D+P)=2/t_j$ diverges even though the attachment deviations tend to zero and the sequence converges uniformly. Controlling only branches attached from level $k$ onward loses every fixed multiplicative bound.

**True critical error.** For a prescription $p_x^\pm\in K$, the uniform tip error of a continuous affine map $A:\mathcal S\to K$ is $\sup_{x,\sigma}|A(j_\sigma(x))-p_x^\sigma|_\infty$. Its minimum, when attained, is the critical error. Along distinct vertices tending to an end, either choice of tip evaluation converges to the central evaluation there. Hence two cluster labels at the same end at distance $2r$ force error at least $r$.

Each example in this section can use the midpoint rule $a(v)=(p_v^++p_v^-)/2$. Give every zero-valued ray vertex labels $\pm e_2$ where $e_2=(0,1)$. Give each remaining vertex both labels equal to its assigned value, and give the end both labels zero. The two cluster labels force error at least one. Every truncation takes values on $[-1/2,1/2]e_1$, so every $Z_n$ has error at most one. These are therefore sharp examples among the specified realizations at the true critical error. This feasibility statement concerns the displayed data.

## 4. When the two realized tips differ

Write $A_n$ for a realization with half-difference $h_n$. The tip norm identity gives the exact formula
$$
 \|A_j-A_i\|_{\mathcal S}
 =\sup_{x\in L}\max_{\nu=1,2}
 \bigl(|u_{j,\nu}(x)-u_{i,\nu}(x)|+
       |h_{j,\nu}(x)-h_{i,\nu}(x)|\bigr). \tag{7}
$$
Indeed $\max_{\sigma=\pm1}|s+\sigma t|=|s|+|t|$ for real $s,t$. Thus (3) transfers unchanged to a common half-difference. There is no such bound for arbitrary choices at successive stages. For example, take a zero ray with labels $\pm e_2$, a zero-labelled leaf attached at every depth, and zero labels at the end. Set $u_n=0$ and put $h_n=e_1/2$ on leaves of depth at most $n$, zero elsewhere. All stages have the optimal error one, and previously retained leaf values persist. The centres have $W=0$, but the affine Cauchy modulus is $1/2$ on every infinite tail.

**Exact truncation of the pair.** Suppose the two realized tip functions themselves are $a^\pm\circ\pi_n$ for fixed assignments $a^\pm:V\to K$. They give continuous affine realizations at every stage exactly when $a^+(v)=a^-(v)$ at every vertex on an infinite ray. Indeed at stage $|v|$ the tip pair is constant on $U_v$. On a ray through $v$, both signs of tip evaluation converge to the same central evaluation at its end. Conversely, equality on all such vertices leaves a half-difference with finite support at each stage. Only finitely many shorter vertices and finitely many finite subtrees at the cut can contribute. In this case (3) and (4) apply directly to the pair assignment $(a^+,a^-)$ with the maximum of its two norms in every term. The tip norm identity replaces (1) and the proof by comparable vertices is unchanged.

**One fixed prescription and a fixed realization rule.** Suppose all $u_n$ are admissible continuous centres for the same prescription at its true critical error $r$. Thus $u_n(x)$ is a feasible midpoint, and it lies within $r$ of each cluster label from punctured neighbourhoods of $x$. In each fibre form
$$
 H_x(z)=\{h:z\pm h\in K,\quad |z\pm h-p_x^\pm|_\infty\le r\},
$$
with both signs required. The clipping rule takes in each coordinate the nearest point to zero in the corresponding projection of $H_x(z)$. By *Hölder realization of prescribed critical centres on fully split Stacey spaces*, Lemma 2 and Theorem 1, equation (2), this gives a feasible half-difference and a continuous affine realization $A_n^{\rm clip}$ at the minimum error. In that estimate the prescription and radius differences vanish, so its input parameter is twice the centre distance. Consequently
$$
 W\le\sup_{k\le i\le j\le N}\|A_j^{\rm clip}-A_i^{\rm clip}\|_{\mathcal S}
 \le\Psi(W)\le\Psi(U),\qquad
 \Psi(w)=2w+\sqrt{4\sqrt2\,w+8w^2}. \tag{8}
$$
The lower bound follows by evaluating at the central states. We make no optimality claim for the numerical coefficients in $\Psi$.

## 5. A square-root loss along a single compatible sequence

We now keep one tree, one prescription and one true critical error. The same centres admit both square-root loss under clipping and exact distance preservation under a different realization.

Let $r=1/4$, $e=e_1$, $b=(1-r)e$, and set
$$
 0<\epsilon_0\le1/64,\qquad
 \epsilon_{j+1}=\epsilon_j^4,\qquad
 s_j=\sqrt{\epsilon_j(1-\epsilon_j)}\quad(j\ge0).
$$
Put
$$
 z_j=(1-2\epsilon_j,s_j),\quad
 z'_j=(1-\epsilon_j,s_j),\quad
 w_j=(1-2\epsilon_j,2s_j).
$$
Then $\|w_j\|_2=1$, $z'_j=(e+w_j)/2$ and $z_j\in K$. Since $t(1-t)$ increases on $[0,1/64]$, the $s_j$ decrease to zero and $s_j<1/8$, so $2s_j\le r$.

Start with the ray $v_0,v_1,\ldots$ from the root. Attach a two-edge path $v_j,y_j,\ell_j$ at every $v_j$, and a second infinite ray from $v_0$. Assign
$$
 a(v_j)=a(y_j)=z_j,\qquad a(\ell_j)=z'_j.
$$
All vertices of the second ray after the root have value $z_0$.

On the main ray, its end and all $y_j$, prescribe both labels equal to $b$. At $\ell_j$ prescribe $(b,b-2\epsilon_j e)$ in plus, minus order. On the second ray after the root and at its end prescribe $(1-r,s_0+r)$ and $(1-r,s_0-r)$. These labels are in the disc since $(3/4)^2+(3/8)^2<1$. They force error at least $r$ at the second end. This example uses prescribed centres with exact compatibility. The assignment $a$ here need not be the midpoint of the prescribed labels.

**Feasibility and clipping.** On the second ray the constant $z_0$ works with zero half-difference. On the main ray and its end the truncations use $z_i$ for some $i$, within $r$ of $b$. The same holds on every $y_j$. At $\ell_j$ before depth $j+2$ the centre is $z_i$ with $i=\min(n,j)$. Its horizontal differences from the two labels are $r-2\epsilon_i$ and $r-2\epsilon_i+2\epsilon_j$, both in $[0,r]$, and $s_i\le r$. Thus clipping gives zero half-difference at all these points.

From stage $j+2$ onward, the centre at $\ell_j$ is $z'_j$. The two horizontal coordinates of the tips are bounded above by $1$ and $1-2\epsilon_j$, and their sum equals the sum of the bounds. The disc forces the first tip to be $e$, so the other is $w_j$. These satisfy the error constraints since $2s_j\le r$. The nonzero half-differences at each stage are finitely supported, proving continuity of the realizations. This proves the true minimum is $r$ for the single prescription. The cluster constraints also follow from this realization and continuity.

**Exact tail errors.** Take $k=j+1$ and $N=\infty$. On the branch attached at $v_j$ the cut passes through $y_j$. At the next stage its leaf changes centre by $\epsilon_j$ and changes the ordered realized tips from $(z_j,z_j)$ to $(e,w_j)$. Their maximum displacement is $\max(2\epsilon_j,s_j)=s_j$. Earlier leaves have stabilized. At all remaining points that can still change, centre values lie in
$$
 [1-2\epsilon_{j+1},1]\times[0,s_{j+1}],
$$
and clipped tips lie in the same horizontal interval with vertical range $[0,2s_{j+1}]$. Since $\max(2\epsilon_{j+1},s_{j+1})\le\epsilon_j^2$ and $2\epsilon_j\le s_j$, these remaining points cannot increase either maximum. We have
$$
 D\le\epsilon_j^2,\qquad P=\epsilon_{j+1},\qquad Q=C=\epsilon_j,
 \qquad
 \boxed{W=\epsilon_j,\quad
 \sup_{m,n\ge j+1}\|A_m^{\rm clip}-A_n^{\rm clip}\|_{\mathcal S}
 =s_j=\sqrt{W(1-W)}.} \tag{9}
$$
For every $\gamma>1/2$ the ratio $s_j/W^\gamma=\sqrt{1-W}\,W^{1/2-\gamma}$ diverges. Thus the square-root exponent is sharp for this rule on one sequence. Here $D+P=o(W)$, so the branch crossing the cut is also quantitatively necessary.

**A common half-difference.** At every stage instead take $h(\ell_j)=(\epsilon_j,-s_j)$ and zero elsewhere. This belongs to $c_0(L_{\rm d},\mathbb R^2)$. At a processed leaf it gives the same forced pair. For an earlier centre $z_i$, $i\le j$, the plus tip has horizontal coordinate in $[0,1-\epsilon_i]$ and vertical magnitude at most $s_i$. The minus tip has horizontal coordinate in $[0,1-2\epsilon_i]$ and vertical magnitude at most $2s_i$. The squared Euclidean norms are therefore at most $1-\epsilon_i$ and $1$, respectively. Both horizontal errors are $r-2\epsilon_i+\epsilon_j\in[0,r]$, and the vertical errors are at most $2s_i\le r$. This realizes every prescribed centre optimally. By (7) the affine Cauchy modulus now equals $W$ for every window.

**Scope.** The identity for trees without terminal leaves is the one in *Cylinder oscillation and uniform convergence on the ends of a rooted tree*, §2, equations (2)–(4). The finite-window estimates keep track of branches already in progress at the cut. The square-root example concerns the specified clipping rule for one fixed prescription and varying centres. It does not rule out other choices of tips, even for this same sequence.
