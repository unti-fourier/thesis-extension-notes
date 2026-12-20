# Forced tips for a square target with Euclidean errors

*Work in progress · 19 December 2026*

**Status.** The mathematical argument and the full English text have passed an independent written check. This note is unrefereed and has not been verified in Lean. Priority is unassessed.

**Result.** For a fixed square and a common prescribed centre, we give pairs of prescriptions at distance between $3s^2$ and $4s^2$ whose unique centre-preserving best continuous affine approximants are exactly $s$ apart. Both prescriptions approach the same limit as $s\downarrow0$. No selection of best approximants preserving this centre satisfies a uniform two-point Hölder estimate of exponent greater than $1/2$ on any neighbourhood of that limit in the family. With the centre free, one best approximant works for the entire family.

## 1. The space and the error

Let $e_1,e_2$ be the coordinate unit vectors in $\mathbb R^2$. Fix the target $K=[-2,2]^2$ and use the Euclidean norm for every vector error. Take the compact disjoint union
$$
 X=\{x_\ast\}\sqcup(\mathbb N\cup\{\infty\}),
 \qquad \mathbb N=\{1,2,\ldots\},
$$
where $x_\ast$ is isolated and $\mathbb N\cup\{\infty\}$ is the one-point compactification of $\mathbb N$. Put two tips over every point, including $\infty$.

We use the coordinate model of the fully split Stacey space from *Best uniform affine approximation on Stacey simplices over compact Hausdorff bases*, §2. Write $\mu_x=\mu(\{x\})$ and set
$$
 \mathcal S=\{(\mu,w):\mu\text{ is a probability on }X,\quad
 w\in[-1,1]^X,\ |w_x|\le\mu_x\text{ for all }x\}.
$$
Give the probabilities the weak topology induced by continuous functions and give $w$ the coordinatewise topology. Write $j_0(x)=(\delta_x,0)$ and $j_\pm(x)=(\delta_x,\pm\mathbf 1_{\{x\}})$. Each $j_0(x)$ is the midpoint of its two tips.

Continuous affine maps on $\mathcal S$ are determined by their tip values. Indeed, the weights $(\mu_x\pm w_x)/2$ on the two tips over $x$ are nonnegative and sum over all tips to one. Retain the weights over $x_\ast,\infty,1,\ldots,N$ and place the remaining mass at $j_0(\infty)$. These finite convex combinations of tips converge to $(\mu,w)$.

For a prescription $p=(p_x^\pm)_{x\in X}$ in $K$, define
$$
 \mathcal E_p(F)=\sup_{x,\sigma=\pm}\|F(j_\sigma(x))-p_x^\sigma\|_2,
 \qquad
 \delta(p,p')=\sup_{x,\sigma=\pm}\|p_x^\sigma-{p'}_x^\sigma\|_2.
$$
The critical error is the infimum of $\mathcal E_p(F)$ over **all** continuous affine $F:\mathcal S\to K$. Among its minimizers we require $F(j_0(x))=f=e_1$ for every $x$. We measure maps by the supremum of Euclidean distances over all states.

## 2. Two ways to force a single half-difference

For $0\le s\le1/4$ put $q=\sqrt{1-s^2}$. The prescriptions $A_s,B_s$ agree off $x_\ast$. Their ordered labels at $x_\ast$ are

| Prescription | Plus tip | Minus tip |
|---|---|---|
| $A_s$ | $(2-q,s)$ | $(-q,s)$ |
| $B_s$ | $(1+4s^2,s)$ | $(-1,s)$ |

All labels lie in $K$. Since $1-q=s^2/(1+q)$, the two label changes are $4s^2-(1-q)$ and $1-q$. Hence
$$
 \delta_s=\delta(A_s,B_s)=4s^2-(1-q),
 \qquad 3s^2\le\delta_s\le4s^2. \tag{1}
$$

At centre $f$, the realized tips are $f\pm h$ with
$$
 h\in P=(K-f)\cap(f-K)=[-1,1]\times[-2,2].
$$
For labels $p^\pm$ at $x_\ast$, error at most one requires $h$ to lie in both closed Euclidean unit balls centred at $a=p^+-f$ and $b=f-p^-$.

For $A_s$ the centres $(1-q,s)$ and $(1+q,-s)$ are exactly two units apart. Their balls meet only at $h_A=(1,0)\in P$.

For $B_s$ the centres are $(4s^2,s)$ and $(2,-s)$. The second ball meets $P$ only at $h_B=(1,-s)$, since the first coordinate in $P$ is at most one. The squared distance to the first centre is
$$
 (1-4s^2)^2+4s^2=1-4s^2+16s^4,
$$
which is less than one for $0<s\le1/4$ and equals one at zero. Thus each feasible set is a singleton and $\|h_A-h_B\|_2=s$.

## 3. The true critical error and the unique maps

On the sequence component both prescriptions have the same labels
$$
 p_n^+=p_n^-=f+(-1)^n e_2,\qquad
 p_\infty^+=p_\infty^-=f+e_2 .
$$
Both the even and odd subsequences of $j_+(n)$ converge to $j_0(\infty)$. For any continuous competitor, its value there must be within its uniform error of both $f+e_2$ and $f-e_2$. Their distance is two, so the error is at least one even with a free centre.

With the prescribed centre, at every point of this component the common label is $f+u$ with $u=\pm e_2$. Error at most one gives
$$
 2+2\|h\|_2^2=\|h-u\|_2^2+\|-h-u\|_2^2\le2 .
$$
Thus the half-difference vanishes on the entire component.

For $D=A_s$ or $B_s$, use the corresponding $h_D$ from §2 and define
$$
 F_D(\mu,w)=f+w_{x_\ast}h_D . \tag{2}
$$
This continuous affine map takes values on the segment joining $f-h_D$ to $f+h_D$ in $K$. It has the required centre and realizes exactly the forced tips. It attains error one, proving that the critical error is one. The determination by tip values in §1 proves uniqueness among best approximants with centre $f$.

Since $|w_{x_\ast}|\le1$ with equality at either exceptional tip, (2) gives
$$
 \boxed{\|F_{A_s}-F_{B_s}\|_\infty=s.} \tag{3}
$$

## 4. The two-point obstruction and its limits

Let $p_0=A_0=B_0$. Both families converge to $p_0$. By (1) and (3), every selection of best approximants preserving $f$ on this family satisfies, for $0<s\le1/4$ and $\gamma>1/2$,
$$
 \frac{\|F_{A_s}-F_{B_s}\|_\infty}{\delta_s^\gamma}
 \ge 4^{-\gamma}s^{1-2\gamma}\longrightarrow\infty .
$$
In fact $\sqrt{\delta_s}/2\le s\le\sqrt{\delta_s/3}$. These pairs give the square-root lower bound in every neighbourhood of $p_0$. A general upper estimate at exponent $1/2$ is outside the claim.

In comparisons with $p_0$ itself the output distances are zero for $A_s$ and $s$ for $B_s$, while each input distance is at least $s$. The one-point estimate at the limit is therefore Lipschitz on this family.

**Free centre.** One common best approximant is
$$
 G(\mu,w)=(1-\mu_{x_\ast})f+w_{x_\ast}e_1 .
$$
It is continuous affine because $\{x_\ast\}$ is clopen. The bound $|w_{x_\ast}|\le\mu_{x_\ast}$ puts its range in $[-1,1]e_1$. Its exceptional tips are $e_1,-e_1$, with midpoint zero. Their maximum squared errors are $2(1-q)$ for $A_s$ and $16s^4+s^2$ for $B_s$, both strictly below one. On the sequence component it takes the value $f$ and has error one.

**Scope.** Two sets can have positive Hausdorff distance and still intersect. For $s>0$, the feasible half-difference sets at $x_\ast$ are distinct singletons. They force (3) for every selection of best approximants preserving $f$. The proof uses no active-face formula for a particular minimization rule. The target stays polyhedral throughout, while the two error constraints in §2 are Euclidean balls.
