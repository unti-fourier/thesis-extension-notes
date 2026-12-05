# Reiter tests on extreme traces under full inner mass

*Unpublished research note. The argument has been independently checked in writing. It has not been peer reviewed or verified in Lean. Priority has not been established.*

Let a discrete group $\Gamma$ act by affine homeomorphisms on a nonempty compact Hausdorff Choquet simplex $K$. Give its extreme boundary $E=\operatorname{ex}K$ the relative topology. The question is whether approximate invariance on compact subsets of $E$ detects topological amenability on all of $K$. This includes the action on the weak-star trace simplex $K=T(A)$ of a unital $C^*$-algebra with a trace, even when the trace simplex is nonmetrizable.

## The boundary test

Write $\Lambda_x$ for the unique maximal Radon probability representing $x\in K$, with maximality taken in the Choquet order. Say that $E$ has **full inner mass for every maximal measure** if, for every $x\in K$,
$$
(\Lambda_x)_*(E)
=\sup\{\Lambda_x(C): C\subseteq E,\ C\text{ compact}\}=1. \tag{1}
$$
The compact set may depend on the measure and the desired error. Formula (1) makes sense for an arbitrary extreme boundary since each such $C$ is closed in $K$.

For a nonempty finite $S\subseteq\Gamma$, write $\operatorname{Prob}(S)$ for the probability vectors on $S$, extended by zero in $\ell^1(\Gamma)$. With $(g_*p)(t)=p(g^{-1}t)$, put
$$
D_Fa(x)=\max_{g\in F}\|g_*a(x)-a(gx)\|_1
$$
for a nonempty finite $F\subseteq\Gamma$.

**Theorem.** Under (1), the following conditions are equivalent.

1. For every such $F$, every compact $C\subseteq E$ and every $\varepsilon>0$, there are a finite $S\subseteq\Gamma$ and a continuous $a:E\to\operatorname{Prob}(S)$ such that $\sup_{x\in C}D_Fa(x)<\varepsilon$.
2. The action on $K$ is topologically amenable. For every such $F$ and every $\varepsilon>0$, there are a finite $S\subseteq\Gamma$ and a continuous $c:K\to\operatorname{Prob}(S)$ such that $\sup_{x\in K}D_Fc(x)<\varepsilon$.

Thus the first condition tests $E$ itself, including when it is not closed. Both conditions concern continuous probability kernels.

## Proof

Restriction proves that condition 2 implies condition 1. For the converse we use the following averaging identity. If $\mu$ is a Radon probability on $K$ with barycentre $r(\mu)$, then for every real $f\in C(K)$ the function $x\mapsto\Lambda_x(f)$ is Borel and
$$
\int_K\Lambda_x(f)\,d\mu(x)=\Lambda_{r(\mu)}(f). \tag{2}
$$
For continuous convex $f$, its upper envelope $x\mapsto\Lambda_x(f)$ is affine and upper semicontinuous on a simplex. The barycentre formula for upper semicontinuous affine functions gives (2). Differences of continuous convex functions are uniformly dense in $C(K,\mathbb R)$. Uniqueness of maximal representing measures also gives $\Lambda_{gx}=g_*\Lambda_x$. These facts hold on a compact Hausdorff Choquet simplex. [Choquet and Meyer (1963), Lemma 10 and Theorems 11–12, pp. 145–148](https://aif.centre-mersenne.org/item/10.5802/aif.135.pdf#page=8)

Fix $F$, a Radon probability $\mu$ on $K$, and $0<\eta<1$. Use (1) to choose a compact $C\subseteq E$ with $\Lambda_{r(\mu)}(C)>1-\eta$. Take a boundary kernel $a$ with $D_Fa<\eta$ on $C$. The set $L=C\cup\bigcup_{g\in F}gC$ is closed in $K$. Extend the coordinates of $a|_L$ by Tietze's theorem and project onto the finite-dimensional probability simplex to obtain a continuous $u:K\to\operatorname{Prob}(S)$. For $x\in C$, the extension agrees with $a$ at both $x$ and $gx$, so $D_Fu(x)<\eta$.

Define $k(x)=\int_K u\,d\Lambda_x$ coordinatewise. This is a Borel probability vector with support in $S$. Equivariance of $\Lambda_x$ and the triangle inequality give $D_Fk(x)\le\Lambda_x(D_Fu)$. Since $D_Fu$ is continuous and bounded by $2$, (2) gives
$$
\int_K D_Fk\,d\mu
\le\Lambda_{r(\mu)}(D_Fu)
\le\eta+2\Lambda_{r(\mu)}(K\setminus C)<3\eta. \tag{3}
$$
Only the continuous coordinates of $u$ need to be integrated against the representing measures.

Suppose condition 2 fails for $F$. In $C(K,\mathbb R)$ consider all $v$ such that $v\ge D_Fc$ for some continuous finite-support probability kernel $c$. This set is convex, is closed under increasing $v$, and has positive distance from zero. Hahn–Banach separation therefore gives a positive functional, which after normalization and Riesz representation gives a Radon probability $\rho$ and a number $b>0$ with $\int_K D_Fc\,d\rho\ge b$ for every such $c$.

The subgroup $H=\langle F\rangle$ is countable. Take positive weights $w_h$ of sum one on $H$. The probability $\mu=\sum_{h\in H}w_h h_*\rho$ is $H$-quasi-invariant, and $\rho\le w_e^{-1}\mu$, where $e$ is the identity. Apply (3) with this $\mu$. Set $\sigma=\rho+\sum_{g\in F}g_*\rho$. There is a continuous $c:K\to\operatorname{Prob}(S)$ with $\int_K\|c-k\|_1\,d\sigma<\eta$. Indeed, approximate $k$ by a finite simple probability vector and use Radon inner regularity to retain a compact subset of each cell, with arbitrarily small total discarded mass. The retained sets are disjoint. Extend the vector from their union by the same Tietze extension and simplex projection as above. The diameter of $\operatorname{Prob}(S)$ in $\ell^1$ is at most $2$.

The definition of $\sigma$ accounts for the approximation errors at both ends of every translate. Hence
$$
\int_K D_Fc\,d\rho
\le \int_K D_Fk\,d\rho+\int_K\|c-k\|_1\,d\sigma
<3\eta/w_e+\eta .
$$
Choosing $\eta$ sufficiently small contradicts the lower bound $b$. This proves the theorem.

## K-analytic extreme boundaries

**Corollary.** If $E$ is K-analytic, the compact-open Reiter tests in condition 1 are equivalent to topological amenability on $K$.

Here K-analytic means that $E$ can be obtained by the Souslin operation on compact subsets of $K$. Choquet and Meyer proved that in this case every maximal probability is carried by $E$. The compact approximation in their capacitability argument gives exactly (1). The corollary follows by applying the theorem. [Choquet and Meyer (1963), Proposition 19 and Corollary 20(1), p. 151](https://aif.centre-mersenne.org/item/10.5802/aif.135.pdf#page=14)

## What Lindelöfness gives

If $E$ is Lindelöf and $\lambda$ is a maximal Radon probability, every $\lambda$-measurable superset of $E$ has measure one. Thus $\lambda^*(E)=1$ in outer measure. If $E$ itself is measurable in the completion of every maximal $\lambda$, Radon inner regularity gives (1) and the theorem applies. [Ludvík and Spurný (2012), Lemma 4.4 in the authors' final manuscript](https://www.karlin.mff.cuni.cz/~spurny/doc/papers/ludvik-spurny-final.pdf#page=14) · [Lemma 4.3 in the first preprint](https://arxiv.org/pdf/1105.3413v1#page=10)

A specialization of Stacey's simplex construction shows why the measurability qualification matters. Take a Bernstein set $B\subset[0,1]$, so that $B$ and its complement meet every nonempty perfect subset of $[0,1]$. Each compact subset of either set is countable. Split each point of $B$ into two extreme tips. The construction gives a compact Choquet simplex with a continuous central embedding $j:[0,1]\to K$. Its extreme boundary consists of $j(t)$ for $t\notin B$ and the two tips over each $t\in B$. [Kalenda, Rondoš and Spurný (2025), §14.1 of the authors' version](https://arxiv.org/pdf/2305.16920v2#page=98)

To see that this boundary is Lindelöf, take an open cover. At each unsplit point a member contains all extreme points over some open interval about its base point, relative to $[0,1]$. Countably many such intervals cover $[0,1]\setminus B$. Their complement is a compact subset of $B$, hence only countably many tips remain to be covered. Now let $\lambda=j_*\mathrm{Leb}_{[0,1]}$. The maximal-measure criterion for this simplex applies because Lebesgue measure is atomless. For any compact $C\subseteq E$, the preimage $j^{-1}(C)$ is a compact subset of $[0,1]\setminus B$ and has Lebesgue measure zero. Thus the same maximal probability satisfies $\lambda^*(E)=1$ and $\lambda_*(E)=0$. This example establishes the limit of Lindelöfness as a sufficient condition for boundary concentration. [Kalenda, Rondoš and Spurný, Lemma 14.2(1) in the authors' version](https://arxiv.org/pdf/2305.16920v2#page=100) · [Published article](https://doi.org/10.1007/s12215-025-01249-x)

For comparison, Gardella, Geffen, Kranz, Naryshkin and Vaccaro consider discrete group actions on a **separable** unital $C^*$-algebra $A$ with $T(A)\ne\varnothing$. Their Theorem 2.5(6)–(7) identifies topological amenability on $T(A)$ with topological amenability on the **closure** of the extreme trace boundary. The test studied here uses compact subsets of the extreme boundary under the measure hypothesis (1). [Gardella et al. (2024), Theorem 2.5](https://doi.org/10.1007/s00208-024-02833-9)
