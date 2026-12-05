# Fixed-support Reiter defects on a Choquet simplex

*Work in progress. The proof has been independently checked in writing. It has not been peer reviewed or verified in Lean. Priority has not been established.*

Let $K$ be a nonempty compact Hausdorff Choquet simplex in a real locally convex space. Let an arbitrary discrete group $\Gamma$ act on $K$ by affine homeomorphisms. Write $E=\operatorname{ex}K$ for its extreme points and $Y=\overline{E}$ for their closure in $K$. Both sets are invariant. We compare the best uniform Reiter defects on $K$ and $Y$ with the same group elements to test and the same allowed support for the probabilities.

## The fixed-support equality

Fix nonempty finite subsets $F,S\subseteq\Gamma$. Write $\operatorname{Prob}(S)$ for the probability vectors supported in $S$, viewed in $\ell^1(\Gamma;\mathbb R)$ by extension by zero. Left translation is $(g_*p)(t)=p(g^{-1}t)$. For $Z=K$ or $Y$ and $c\in C(Z,\operatorname{Prob}(S))$, put
$$
 d_c(x)=\max_{g\in F}\|g_*c(x)-c(gx)\|_1,\qquad
 I_Z(F,S)=\inf_{c\in C(Z,\operatorname{Prob}(S))}\ \sup_{x\in Z}d_c(x).
$$

**Theorem.** For every such pair $F,S$,
$$
 I_K(F,S)=I_Y(F,S).
$$
In particular, given $a\in C(Y,\operatorname{Prob}(S))$ and $\eta>0$, one can find a continuous kernel on $K$ with values in $\operatorname{Prob}(S)$ and maximum defect less than $\sup_Y d_a+\eta$. The infima range over all continuous kernels. The approximating kernel on $K$ may take different values from $a$ on $Y$.

## Proof

Restriction to $Y$ gives $I_Y(F,S)\le I_K(F,S)$. Fix a continuous kernel $a:Y\to\operatorname{Prob}(S)$ and set $d=\sup_Y d_a$.

**Averaging over the closure.** Each $x\in K$ is the barycentre of a unique maximal Radon probability $\lambda_x$, with maximality taken in the Choquet order. Every maximal probability gives full mass to each $K$-Souslin set containing $E$. The closed set $Y$ itself is compact, so the constant Souslin scheme with value $Y$ gives $\lambda_x(Y)=1$. An affine homeomorphism and its inverse preserve continuous convex functions under composition, hence preserve the Choquet order on measures under pushforward. Uniqueness at the barycentre gives $\lambda_{gx}=g_*\lambda_x$. [Choquet and Meyer (1963), *Existence et unicité des représentations intégrales dans les convexes compacts quelconques*, Theorem 11(5), pp. 145–146](https://aif.centre-mersenne.org/item/10.5802/aif.135.pdf#page=9) and [Proposition 19, p. 151](https://aif.centre-mersenne.org/item/10.5802/aif.135.pdf#page=14)

For continuous convex $v$, the function $x\mapsto\lambda_x(v)$ is upper semicontinuous. The uniform density of differences of continuous convex functions gives Borel measurability of this scalar evaluation for every real $v\in C(K)$. For $v\in C(Y)$ the same follows by Tietze extension, since $\lambda_x(Y)=1$. Thus the section $x\mapsto\lambda_x|_Y$ of the barycentre map supplies equivariance and Borel measurability of each continuous scalar test. These properties suffice even when $K$ is nonmetrizable. [Choquet and Meyer (1963), Theorem 12 and its proof, p. 148](https://aif.centre-mersenne.org/item/10.5802/aif.135.pdf#page=11)

Set $k(x)_s=\int_Y a(y)_s\,d\lambda_x(y)$ for $s\in S$. The finite coordinates make $k:K\to\operatorname{Prob}(S)$ a Borel map. The two vectors in a defect have supports contained in $gS$ and $S$, respectively. For every $x\in K$ and $g\in F$, equivariance of the measures gives
$$
 \|g_*k(x)-k(gx)\|_1
 \le \int_Y\|g_*a(y)-a(gy)\|_1\,d\lambda_x(y)\le d .
$$

**One continuous kernel for both ends of each translate.** Fix a Radon probability $\rho$ on $K$ and let $\sigma=\rho+\sum_{g\in F}g_*\rho$. For any $\eta>0$ there exists $c\in C(K,\operatorname{Prob}(S))$ with $\int\|c-k\|_1\,d\sigma<\eta$. To see this, partition the finite-dimensional probability simplex into finitely many Borel cells of $\ell^1$-diameter at most $\delta$. In the inverse image of each cell, retain a compact subset so that the total discarded $\sigma$-mass is less than $\epsilon$. On each retained set prescribe one probability vector from its cell. The retained sets are disjoint and finite in number, so this map is continuous on their union. Extend its coordinates by Tietze's theorem and compose with the Euclidean nearest-point projection onto $\operatorname{Prob}(S)$. The integrated error is at most $\delta(1+|F|)+2\epsilon$, which can be made less than $\eta$.

Writing $e(x)=\|c(x)-k(x)\|_1$, we have $d_c(x)\le d+e(x)+\max_{g\in F}e(gx)$. Consequently
$$
 \int_K d_c\,d\rho
 \le d+\int_K e\,d\rho+\sum_{g\in F}\int_K e\,d(g_*\rho)
 =d+\int_K e\,d\sigma<d+\eta .
$$
The kernel $c$ may depend on $\rho$ and $\eta$. This estimate uses the same $c$ for every $g\in F$.

**Uniformization.** In the real Banach space $C(K,\mathbb R)$ consider
$$
 \mathcal U=\{v:\ v\ge d_c\text{ for some }c\in C(K,\operatorname{Prob}(S))\}.
$$
This set is convex because kernels with values in $\operatorname{Prob}(S)$ admit convex combinations and the defect is convex. Also $\mathcal U+C(K,\mathbb R)_+\subseteq\mathcal U$. If $d<r<I_K(F,S)$, the constant function $r\mathbf 1$ has distance at least $I_K(F,S)-r$ from $\mathcal U$. Strong Hahn–Banach separation of this point from the closure of $\mathcal U$ gives a nonzero real functional $L$ with $L(r\mathbf 1)<\inf_{v\in\mathcal U}L(v)$. For $h\ge0$ and $v\in\mathcal U$, the functions $v+th$ belong to $\mathcal U$ for all $t\ge0$, forcing $L(h)\ge0$. Normalize $L(\mathbf 1)=1$. Its Riesz measure is then a Radon probability $\rho$ for which $\inf_c\int d_c\,d\rho>r$. Applying the preceding estimate to this $\rho$ with $\eta<r-d$ gives a contradiction. Thus $I_K(F,S)\le d$. Taking the infimum over $a$ proves the equality.

## Amenability and trace spaces

For a discrete group acting on a compact space $Z$, topological amenability means that for each finite $F$ the defects $I_Z(F,S)$ can be made arbitrarily small by varying the finite support $S$. Indeed, for a continuous probability kernel, compactness gives a single finite set carrying mass greater than $1-\delta$ at every point. Use a finite subcover of the open sets on which a finite coordinate sum exceeds $1-\delta$. Moving the remaining mass to a fixed coordinate of that set changes the kernel by at most $2\delta$ and each defect by at most $4\delta$. The theorem therefore gives equivalence of topological amenability on $Y$ and on $K$ for every discrete $\Gamma$.

For any unital $C^*$-algebra $A$ with nonempty trace space, $T(A)$ is a weak-star compact Choquet simplex. An action $\alpha$ by automorphisms induces the affine action $g\tau=\tau\circ\alpha_{g^{-1}}$. The fixed-support equality applies to $T(A)$ and the weak-star closure of its extreme traces, including for nonseparable $A$. For separable $A$, Gardella, Geffen, Kranz, Naryshkin and Vaccaro already prove the qualitative equivalence in Theorem 2.5(6)–(7) for an arbitrary discrete group. In their proof, (6) implies (7) by restriction. In the step from (7) to (8), they use representing probabilities on the extreme boundary in equations (2.3)–(2.4) to establish equivariance of a homomorphism into the centre of the finite part of $A^{**}$. Ozawa's Theorem 3 assumes a nonempty metrizable closed face of the trace space for this construction. Here the maximal probabilities give full mass to the closure and only finitely many continuous coordinates are integrated. [Ozawa (2013), *Dixmier Approximation and Symmetric Amenability for $C^*$-Algebras*, pp. 351–352, Theorem 3](https://repository.dl.itc.u-tokyo.ac.jp/record/39996/files/jms200303.pdf#page=3) and [Gardella et al. (2024), *Tracially amenable actions and purely infinite crossed products*, Theorem 2.5](https://doi.org/10.1007/s00208-024-02833-9)

There is also a qualitative route through Renault's Theorem 2.14. If $Y$ is topologically amenable and $\Gamma$ is countable, take increasing finite tests exhausting $\Gamma$ and boundary kernels with defects tending to zero. Their Borel averages above give an approximate invariant mean on the transformation groupoid of $K$. Each range fibre is countable, so integration of a Borel test is a countable sum of Borel coordinate functions. The groupoid is locally compact and $\sigma$-compact and has the counting Haar system. For arbitrary $\Gamma$, apply the countable argument to $H=\langle F\rangle$. Choose a representative $t$ of each coset $Ht$. Pushforward along $ht\mapsto h$ takes probabilities on $\Gamma$ to probabilities on $H$ equivariantly for $H$ and contracts the $\ell^1$ distance. This gives the required boundary kernels for $H$. The resulting Reiter kernels on $K$ extend by zero from $H$ to $\Gamma$ for the test $F$. Renault's theorem gives existence of topological approximate invariant means. The separation argument above also compares the numerical infima for the original prescribed $F$ and $S$. [Renault (2015), *Topological Amenability Is a Borel Property*, Theorem 2.14](https://journals.msp.org/mscand/article/download/386/385/417#page=10)

The companion nonseparable AF example concerns compact subsets of $E$ itself. Each such test admits zero defect there. An invariant probability on a compact set of midpoints already obstructs amenability on $Y$. That example alone does not decide the implication from amenability on $Y$ to amenability on $K$. The theorem here proves it by testing all of $Y$, including its nonextreme points.

A search on 5 December 2026 covered public GitHub repository READMEs, issues and pull requests, the Hexagon catalogue, and Zenodo records, using combinations of “Choquet simplex”, “extreme boundary”, “Reiter”, “fixed support”, and “topological amenability”. It did not identify a prior statement of equality for each prescribed pair $F,S$.
