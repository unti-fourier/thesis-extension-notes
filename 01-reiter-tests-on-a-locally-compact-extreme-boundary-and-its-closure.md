# Reiter tests on a locally compact extreme boundary and its closure

*Unreviewed work in progress. The arguments have been independently checked in writing. They have not been verified in Lean. Priority has not been established.*

Let a discrete group $\Gamma$ act by affine homeomorphisms on a nonempty compact Hausdorff Choquet simplex $K$. Its extreme boundary $E=\operatorname{ex}K$ has the relative topology. Assume that $E$ is locally compact and nonclosed, and put $Y=\overline E$ and $R=Y\setminus E$. This includes $K=T(A)$ for an action on a unital $C^*$-algebra with nonempty trace space.

## Three tests

Fix a nonempty finite $F\subset\Gamma$ and $\varepsilon>0$. For a continuous probability kernel $a$, write
$$
D_Fa(x)=\max_{g\in F}\|g_*a(x)-a(gx)\|_1,\qquad (g_*p)(h)=p(g^{-1}h).
$$
In each test, one finite set $S\subset\Gamma$ contains the supports of **all** values of the kernel. Vectors in $\operatorname{Prob}(S)$ are extended by zero to $\Gamma$.

1. **Uniform on compact subsets of $E$.** For each compact $C\subset E$, choose $S$ and $a:E\to\operatorname{Prob}(S)$ with $\sup_C D_Fa<\varepsilon$. Both choices may depend on $C$.
2. **Uniform on all of $E$.** Choose $S$ and $a:E\to\operatorname{Prob}(S)$ with $\sup_E D_Fa<\varepsilon$. The same kernel works at every point of $E$. The set $S$ may still depend on $F$ and $\varepsilon$.
3. **Uniform on $E$ with a continuous extension.** In test 2 require that $a$ extend to a continuous $b:Y\to\operatorname{Prob}(S)$.

Test 1 is the usual topological amenability test on $E$. For probabilities on a discrete group, coordinate convergence to a probability implies $\ell^1$ convergence. The image of the compact endpoint set $C_F=C\cup\bigcup_{g\in F}gC$ under a continuous probability kernel therefore has uniformly small tails. Moving the mass outside a finite $S$ to the identity changes the defect on $C$ by at most $4\delta$ if the omitted mass is below $\delta$ on $C_F$ and $e\in S$.

For this one test, a kernel $a:E\to\operatorname{Prob}(S)$ can even be matched on $C_F$ by a kernel on $Y$. The set $C_F$ is closed in $Y$. Extend the coordinates of $a|_{C_F}$ by Tietze's theorem, then project onto the finite probability simplex. This preserves all tested values. The extension can depend on $C$.

Test 3 for all $F,\varepsilon$ is exactly topological amenability on $Y$. Indeed $D_Fb$ is continuous and $E$ is dense, so $\sup_E D_F(b|_E)=\sup_Y D_Fb$. Restriction gives test 2, which in turn gives test 1.

## The closed remainder

Suppose $E$ passes test 1 for every $F$ and $\varepsilon$. Then the action on $Y$ is topologically amenable if and only if the action on $R$ is. To see that $E$ is open in $Y$, use local compactness to choose, for each $x\in E$, an open $V\subset Y$ with $x\in V\cap E$ and $\overline{V\cap E}^{\,E}$ compact. This compact set is closed in $Y$ and contains $V$ by density. Affine homeomorphisms preserve $E$, so $R$ is compact and invariant.

Restriction gives necessity. Sufficiency is the commutative case of the known permanence of amenability under equivariant extensions, applied to
$$
0\longrightarrow C_0(E)\longrightarrow C(Y)\longrightarrow C(R)\longrightarrow0.
$$
Ozawa and Suzuki relate topological amenability on a locally compact Hausdorff space to amenability of the commutative action and prove permanence under equivariant extensions. Here the group can be any discrete group and the spaces may be nonmetrizable. Buss, Echterhoff and Willett also state the ideal-and-quotient equivalence explicitly. [Ozawa–Suzuki (2021), Definition 2.2, Theorems 2.3 and 3.2, Proposition 3.7](https://doi.org/10.1007/s00029-021-00699-2) · [Buss–Echterhoff–Willett (2024), Proposition 3.23 in the authors' version](https://arxiv.org/pdf/2003.03469v7#page=37)

## A gap between uniform approximation and extension

In the companion example, $F_2$ acts on a nonseparable AF algebra. Tests on compact subsets of $E$ have defect zero. For the set $F_0$ of the two free generators and their inverses, the example has kernels $a_N$ supported in a common ball of radius $N-1$ with $\sup_E D_{F_0}a_N\le 2/N$. The closed remainder carries an invariant Haar probability on the midpoint set, giving $\sup_R D_{F_0}b\ge1$ for every continuous probability kernel $b$ on $Y$. [Companion AF example, boundary and closure estimates](01-extreme-trace-reiter-tests-on-a-nonseparable-af-algebra.md#reiter-tests-on-the-extreme-traces)

The support in test 2 must be allowed to depend on the tolerance in this example. Given any fixed finite $S$, choose $w\notin SS^{-1}$. For a kernel $a:E\to\operatorname{Prob}(S)$, the supports of $w_*a(x)$ and $a(wx)$ are disjoint. Telescoping along a word of length $|w|$ gives $2\le |w|\sup_E D_{F_0}a$.

The estimates on $E$ and $R$ also bound the distance to extendible kernels. For any continuous finite-support kernel $b$ on $Y$, the triangle inequality at the two endpoints of each arrow gives
$$
1\le\sup_Y D_{F_0}b=\sup_E D_{F_0}(b|_E)
\le \frac{2}{N}+2\sup_{x\in E}\|a_N(x)-b(x)\|_1.
$$
For $N>2$, the uniform distance from $a_N$ to every such restriction is at least $(1-2/N)/2$, even when $b$ can use a different finite support.
