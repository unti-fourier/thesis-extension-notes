# Reiter tests on the extreme traces of a nonseparable AF algebra

*Work in progress. The construction and the Reiter estimates have been independently checked in writing. This note has not been peer reviewed or formalized in Lean. Priority has not been established.*

Let $\Gamma=F_2=F(a,b)$ and $S_0=\{a,a^{-1},b,b^{-1}\}$. There is a simple unital **nonseparable** $C^*$-algebra $A$ and an action $\beta:\Gamma\to\operatorname{Aut}(A)$ with the properties below. Here AF means a directed inductive limit of finite-dimensional $C^*$-algebras. Write $T(A)$ for the trace simplex, $S(A)$ for the state space, and $E=\operatorname{ex}T(A)$ for the extreme traces with their relative weak-star topology. The same action on $A$ induces all the actions considered here by $g\tau=\tau\circ\beta_{g^{-1}}$.

For a finite $L\subset\Gamma$ and a compact $C$ in a $\Gamma$-space $Z$, a compact-open Reiter test asks, for each $\varepsilon>0$, for a continuous $f:Z\to\operatorname{Prob}(S)$ with a common finite support $S\subset\Gamma$ such that $\|g_*f(x)-f(gx)\|_1<\varepsilon$ for $g\in L$ and $x\in C$. Probability vectors are extended by zero on $\Gamma\setminus S$, and $(g_*p)(h)=p(g^{-1}h)$.

- On $E$, each compact-open test admits a kernel with defect **zero** on $L\times C$.
- On $T(A)$ and $S(A)$, a single fixed trace $z$ gives maximum defect **at least one** over $S_0$ for every kernel.
- On the weak-star closure $\overline E$, the same lower bound comes from integrating a kernel over a compact invariant set of midpoints with its Haar probability. The fixed trace $z$ lies outside $\overline E$.

This gives a counterexample to deducing topological amenability on the full trace simplex from compact-open tests on $E$ for nonseparable algebras. The example leaves the implication from amenability on $\overline E$ to amenability on $T(A)$ undecided in that generality.

## An action on the directed AF limit

Write $T=\widehat\Gamma$, let $m$ be its Haar probability, and let $T_d$ denote its underlying discrete set. The finite matrix diagram below gives an affine homeomorphism $\Theta:K\to T(A)$, where
$$
 K=\{(\nu,u):\nu\in\operatorname{Prob}(T),\
 u\in B_{\ell^1(T_d;\mathbb R)},\ |u_t|\le\nu(\{t\})\text{ for every }t\in T\}.
 \tag{1}
$$
The two weak-star topologies are tested by $C(T;\mathbb R)$ and $c_0(T_d;\mathbb R)$. Probabilities on compact spaces are Radon. In these coordinates the left action on traces, $g\tau=\tau\circ\beta_{g^{-1}}$, is
$$
 g(\nu,u)=(g_*\nu,(u_{g^{-1}t})_{t\in T}).
 \tag{2}
$$

A vertex consists of a finite clopen partition $P$, a finite set $D\subset T$ meeting each cell at most once, and a level $n\ge1$. A common upper bound is obtained by refining two partitions, separating all distinct points in the union of their marks, and taking the larger level. Such a refinement exists because clopen sets separate points of $T$. An unmarked cell $U$ gives one matrix summand, and a cell marked at $t\in D$ gives two, $U^\pm$. Current signs and each level's history are indexed by sign functions on $D$. Under $D\subset D'$, a sign matrix unit $e_{\sigma,\tau}$ maps to the sum of $e_{\sigma\cup\gamma,\tau\cup\gamma}$ over assignments on $D'\setminus D$. With a fixed cofinal chain of finite quotients $G_j$, the Haar tags are tuples of actual quotient elements. Refinement appends the same extra tuple to both indices of a tag matrix unit and sums over the tuple. At level $n\ge2$ the new tag keeps the cell with weight $1-n^{-2}$ and otherwise draws one Haar cell, moving its current signs into a fresh history. The one-cell empty-support chain starts with $\mathbb C\to M_2$. That $M_2$ is unital and pointwise fixed.

An element $g$ sends $t$ to $gt$, a sign at $t$ to the same sign at $gt$, and each tag entry to its left translate in the corresponding quotient. The one-step read of a child over $\omega$ is $r_j(v,\omega)=v\,d_j(\rho_j(v)^{-1}\omega)$, for a set section $d_j$ of $\rho_j:G_j\to G_{j-1}$. It reads a child over $\omega$. Given this child $w$ and a parent value $q=\rho_j(v)$, the unique admissible input is $v=w\,d_j(q^{-1}\omega)^{-1}$. A uniform $v$ therefore reads the children over $\omega$ uniformly. Also $r_j(g_jv,g_{j-1}\omega)=g_jr_j(v,\omega)$, where $g_j$ is the image of $g$ in $G_j$. Thus translation commutes with the two completion sums, the cell read and the move into history, including on off-diagonal matrix units. Left translation preserves the quotient level of the partition and its Haar masses. It maps each set of predecessor stages bijectively onto the translated set and preserves every denominator in the size recursion below. Thus corresponding matrix sizes agree, and translation fixes the remaining copy indices. For the stage maps $\theta_{g,i}$ and embeddings $\Phi_{ji}$ this gives $\theta_{g,j}\Phi_{ji}=\Phi_{gj,gi}\theta_{g,i}$ and $\theta_{g,hi}\theta_{h,i}=\theta_{gh,i}$. These equations give $\beta_g\iota_i=\iota_{gi}\theta_{g,i}$ on the directed limit, with inverse $\beta_{g^{-1}}$.

If $s_n=n/(n+1)$ and $\nu_n=s_n\nu+(1-s_n)m$, the weights on the normalized matrix traces at level $n$ are $\nu_n(U)$ on ordinary rows and $(\nu_n(U)\pm s_nu_t)/2$ on marked rows. The adjacent retention ratios are $s_{n-1}/s_n=1-n^{-2}$. For a compatible family of weights $\lambda_{i,n}$ at a fixed spatial vertex $i=(P,D)$, subtracting $(1-s_n)h_i$ and dividing by $s_n$ gives a probability vector independent of $n$. Here $h_i$ assigns $m(U)$ to ordinary rows and $m(U)/2$ to each marked row. Writing $p_i$ for this vector gives $\|p_i-\lambda_{i,n}\|_1=\|\lambda_{i,n}-h_i\|_1/n\le 2/n$. Thus $p_i$ is positive and has mass one. The empty supports recover $\nu$ on all clopens, and the two-row differences recover $u_t$. Contributions from children missing the old mark divide equally between the two old rows, so these differences survive refinement. Positivity on every clopen neighbourhood of $t$ gives (1). Conversely the displayed weights are compatible and continuous in $(\nu,u)$. Compatible normalized traces extend uniquely from the directed union. The set $K$ is compact because its atomic bound at $t$ is equivalent to the closed conditions $|u_t|\le\nu(U)$ for all clopen $U\ni t$. The row formulas give a continuous affine bijection $\Theta$ from $K$ onto the Hausdorff trace space, hence a homeomorphism. Translation takes every row to the translated row with the same sign, so $\Theta(g(\nu,u))=\Theta(\nu,u)\circ\beta_{g^{-1}}$, as claimed in (2).

The same weights verify simplicity of $A$. At the next level with $P,D$ fixed, every target row reads every source row with positive weight, since every nonempty clopen has positive Haar mass and the redraw weight is positive. If a proper quotient killed any source summand, its kernel at the next stage would meet every full matrix summand and would contain the unit. A proper quotient is therefore injective, hence isometric, on every finite stage. Density makes its kernel zero.

## Reiter tests on the extreme traces

The extreme points of $K$ are $p_t^\pm=(\delta_t,\pm e_t)$. Indeed, a base measure admitting a Borel set of intermediate mass splits the pair into two normalized restrictions, and above an extreme base measure $\delta_t$ every convex decomposition stays in its interval fibre. The interval has precisely these two endpoints. The weak-star coordinate $u_t$ isolates each endpoint inside $E$. Thus $E$ is uncountable and discrete. A compact metrizable simplex is second countable, as are all of its subspaces. Hence $K$ is nonmetrizable. Since the state space of a separable unital algebra is weak-star metrizable, $A$ is nonseparable. Free-group residual finiteness makes the left action free on each set of tips.

For a finite $L\subset\Gamma$ and a compact $C\subset E$, the set $D_0=C\cup LC$ is finite. In each orbit meeting $D_0$ choose a representative $y$. At $x=hy\in D_0$ put $f(x)=\delta_h$, and put $f(x)=\delta_1$ elsewhere. Freeness makes $h$ unique. This map is continuous into probabilities on one finite subset of $\Gamma$, and $f(gx)=g_*f(x)$ on $L\times C$. There are also uniformly good finite-support kernels on all of $E$ if a positive error is allowed. Choose orbit representatives in $E$ and send each representative to an end of the free group's usual Cayley tree (edges $w\leftrightarrow ws$), extending equivariantly by freeness. This map from the discrete space $E$ is continuous. At an end take the uniform measure on the first $N$ vertices of its ray from the identity. The support is in the ball of radius $N-1$. After translation by $g$, the two rays start at $g$ and at the identity and have the same end. They meet within $|g|$ steps of each starting point, so their first $N$ vertices overlap in at least $N-|g|$ vertices for $N>|g|$. The defect on all of $E$ is at most $2|g|/N$.

One can even match these finite test values by a continuous affine probability map on all of $K$. Choose disjoint clopen neighbourhoods $U_t$ of the finitely many base points involved. The nonnegative affine functions $(\nu(U_t)\pm u_t)/2$, together with $1-\sum_t\nu(U_t)$, sum to one. Use them as the weights of the prescribed values at $p_t^\pm$, taking $\delta_1$ for the unused signs and the last weight. At each prescribed tip its own weight is one. These extensions solve each finite test on the boundary. The obstruction arises when the defect must be small on the whole simplex.

Put $p_t^0=(\delta_t,0)$. The weak-star closure of $E$ is $E\cup B$, where $B=\{p_t^0:t\in T\}$ is an invariant compact copy of $T$ under the continuous equivariant map $b(t)=p_t^0$. Dirac measures form a closed subset of $\operatorname{Prob}(T)$, and each sign coordinate of a tip is in $\{-1,0,1\}$, which proves the inclusion into this union. Conversely, $\Gamma$ has a countable cofinal sequence of finite quotients because it is finitely generated. Its profinite completion $T$ is an infinite metrizable compact group without isolated points. Take pairwise distinct $t_j\to t$. Every $c_0(T_d)$ test vanishes in the limit along these indices, so $p_{t_j}^+\to p_t^0$.

Let $z=(m,0)$. For any Radon probability $\Lambda$ on $K$ representing $z$, testing its barycentre on $(\nu,u)\mapsto \nu(f)$ for $f\in C(T)_+$ gives
$m\ge \Lambda(\{p_t^\pm\})\,\delta_t$. Haar probability is atomless, hence each such singleton is null. The set $E=\overline E\setminus B$ is Borel and its compact subsets are finite. Inner regularity gives $\Lambda(E)=0$, even for the maximal representing measure of $z$. Thus no compact subset of $E$ carries positive mass for a representing measure of $z$. The Baire and $F_\sigma$ hypotheses in Phelps's Corollary 10.9 would give each point a representing probability of full mass on the extreme boundary. The example shows exactly where that concentration fails here. [Phelps (2001), *Lectures on Choquet's Theorem*, 2nd ed., §10, Corollary 10.9, p. 60](https://doi.org/10.1007/b76887)

## The fixed-trace test and the test on the closure

Let $S_0=\{a,a^{-1},b,b^{-1}\}$ and let $\lambda$ be any probability in $\ell^1(\Gamma)$. For a finite nonempty set $V$ in the four-regular tree with edges $x\leftrightarrow sx$, $s\in S_0$, its undirected edge boundary has size at least $2|V|+2$, by counting the internal edges of a forest. The set $V_r=\{x:\lambda(x)>r\}$ is finite for every $r>0$. Integration of the level sets gives
$$
 \sum_{s\in S_0}\|s_*\lambda-\lambda\|_1
     =2\int_0^\infty|\partial V_r|\,dr
     \ \ge\ 4\int_0^\infty |V_r|\,dr=4 .                              \tag{3}
$$
Thus at least one direction has defect $\ge1$. These constants use the full $\ell^1$ norm.

**The full simplex and the state space.** The Haar trace $z=(m,0)$ is fixed by (2). At $z$ the defect of any probability kernel $f$ in the direction $s$ is exactly $\|s_*f(z)-f(z)\|_1$. Applying (3) gives a maximum of at least $1$ over $S_0$, both on $T(A)$ and on $S(A)$.

**The closure of the extreme traces.** Every point of $\overline E=E\cup B$ has Dirac first coordinate. Since $m$ is atomless, $z\notin\overline E$. The compact set $B=b(T)$ supports the invariant Radon probability $b_*m$. For a continuous probability kernel $f$ on $\overline E$ with common finite support, integrate it over $B$ to obtain $\lambda=\int_T f(b(t))\,dm(t)$. Left invariance of $m$ gives
$$
 \|s_*\lambda-\lambda\|_1
 \le \int_T\|s_*f(b(t))-f(b(st))\|_1\,dm(t)
 \le \sup_{x\in B}\|s_*f(x)-f(sx)\|_1 .
$$
Equation (3) now gives the lower bound $1$ on $S_0\times B$. The barycentre of $b_*m$ is $z$, as one sees on the two weak-star coordinates. The integration uses the continuous midpoint map $b$.

The failure of tracial amenability already follows from Gardella et al., Lemma 2.9, since $F_2$ is nonamenable and $z$ is an invariant trace. The estimate behind this consequence can be seen directly from Definition 2.2. If $\xi\in C_c(\Gamma,A)$ were a tracial Reiter vector of module norm at most one, set $q(h)=z(\xi(h)^*\xi(h))$. Along approximate solutions the mass tends to one. Invariance of $z$ and Cauchy–Schwarz give
$$
 \|g_*q-q\|_1\le 2\|\widetilde\beta_g\xi-\xi\|_{2,z},\qquad
 (\widetilde\beta_g\xi)(h)=\beta_g(\xi(g^{-1}h)).
$$
Indeed the left side sums the absolute differences of squares of two families of $L^2(A,z)$ norms. After mass normalization this contradicts (3). [Gardella, Geffen, Kranz, Naryshkin and Vaccaro (2024), Definition 2.2 and Lemma 2.9](https://doi.org/10.1007/s00208-024-02833-9)

## Invariant traces, stationary traces and states

The unique invariant trace is $z$. Invariance forces each finite-quotient marginal of $\nu$ to be uniform, hence $\nu=m$. The atomic bound in (1) then forces $u=0$. In particular $A$ has many traces, exactly one of which is invariant.

For a specified probability $\mu$ on $\Gamma$, a stationary trace is a point $\tau=\sum_g\mu(g)\,g\tau$. The trace $z$ is the unique stationary trace **if and only if** the closed subgroup generated by $\operatorname{supp}\mu$ in $T$ is $T$. To prove sufficiency, on each finite quotient a stationary mass function $p$ satisfies $p(x)=\sum_g\mu(g)p(g^{-1}x)$. Its maximum propagates under all support predecessors. Their semigroup is the entire finite quotient, so $p$ is constant. The quotient marginals again give $\nu=m$ and $u=0$. This includes the simple symmetric walk and requires no aperiodicity. Conversely, for a proper closed generated subgroup $H$, Haar probability on $H$ and its right translate on $Ht$ for $t\notin H$ both give stationary traces with sign vector zero.

Uniqueness here concerns a tracial state that is stationary as a point of $T(A)$. There are at least two invariant Radon probabilities **on** $T(A)$, namely $\delta_z$ and $(t\mapsto p_t^0)_*m$. They have the same barycentre. The full state space also contains distinct invariant states. In the pointwise fixed unital $M_2$, take complementary rank-one projections $e,1-e$. The states $x\mapsto2z(exe)$ and $x\mapsto2z((1-e)x(1-e))$ are invariant, distinct and nontracial. For any tracial state $\tau$, the corresponding two compressions with $\tau$ likewise average to $\tau$ and take different values at $e$. This decomposes even the extreme traces into distinct states of $A$. A counterexample formulated with the pure-state space $\operatorname{ex}S(A)$ would additionally require a boundary test there, which remains unverified.

## Matrix sizes and connecting maps

For $i=(P,D)$ write $J_{ji}$ for horizontal trace restriction, in the convention that its rows give distributions on the old rows. An old mark is kept with its sign on the child containing it, and its two signs are averaged on every other child of that parent. An unmarked parent is read in full. With $a=(i,k)\le b=(j,n)$, put $B_{ba}=(s_k/s_n)J_{ji}+(1-s_k/s_n)\mathbf1 h_i$ and $Q_a=s_k I+(1-s_k)\mathbf1 h_i$. Write $\operatorname{den}$ for a common least denominator of matrix entries. The underlying integers are
$$
 N_a=\operatorname{lcm}\bigl(\{k!\operatorname{den}(Q_a^{-1})\}
                \cup\{N_d\operatorname{den}(B_{ad}):d<a\}\bigr).
$$
Each predecessor set is finite. For $D\ne\varnothing$, write $b_{i,l}=N_{(i,l)}$ and $a_{i,n}=2^{n-1}b_{i,1}$. For $D=\varnothing$, put $a_{i,n}=b_{i,l}=e_P$, the least common denominator of the cell masses. Set $c_{i,l}=l^2$, with $c_{i,l}=l$ for the one-cell empty-support vertex. Fix a cofinal finite quotient chain of $T$. If $k(P)$ is the least level whose cosets refine $P$, put $S(P)=G_{k(P)}\times\cdots\times G_1$. The ambient matrix algebra on each cell is
$$
 Z_D\otimes\bigotimes_{l=n,\ldots,2}
 (M_{c_{i,l}}\otimes B(\ell^2 S(P))\otimes\Sigma_{D,l})
 \otimes M_{a_{i,n}}\otimes\bigotimes_{l=2}^n M_{b_{i,l}} .
$$
Here $Z_D,\Sigma_{D,l}$ are copies of the full matrix algebra on the sign functions on $D$, including the scalar case $D=\varnothing$. At a marked cell only the current sign of its mark is diagonal. At an unmarked cell of a nonempty support only the data factor is restricted, to $I_2\otimes M_{a_{i,n}/2}$. Take the direct sum over the cells.

On a refinement use the parent cell, the two completion sums described above, and $x\mapsto I_{v/w}\otimes x$ for each remaining increase of a matrix size $w\mid v$. From a marked parent to an ordinary child the half-weight in $J_{ji}$ gives $2b_{i,1}\mid b_{j,1}$. The empty-to-marked inclusion has sufficient multiplicity as well. Indeed $e_P$ divides the level-one size at support $\{t\}$ by the empty predecessor. Enlarge the cell of $t$ in a coarsening, if needed, by a cell whose mass has odd numerator over $e_P$, to obtain an odd numerator for the enlarged cell. Such an odd numerator exists by minimality of $e_P$. The marked weight on either sign has that numerator over $2e_P$, and occurs up to sign in an off-diagonal entry of $Q^{-1}=2I-\mathbf1h$ at level one. The recursion therefore supplies the full power of two in $2e_P$ as well. At larger supports the size is a multiple of the singleton size.

In a vertical step the new tag is block diagonal. For the usual tag of degree $n^2$, its last value redraws one cell via $u_P(\eta)$ while the other values keep the output cell. To read $\eta=(v_k,\ldots,v_1)$ for $k=k(P)$, start with $\omega_0=e$ in the trivial quotient and set $\omega_j=r_j(v_j,\omega_{j-1})$. Then $u_P(\eta)$ is the cell containing the preimage of $\omega_k$ in $T$. Dropping the added tags takes the read cell to its parent, and the child count gives $|u_P^{-1}(U)|=|S(P)|m(U)$. A held current sign stays current and has identity in the new history. A redrawn current sign moves in its entirety to the new history and has identity in the current factor. Double the data factor for nonempty support and append the new identity padding. At the one-cell empty-support vertex the vertical map is $x\mapsto I_n\otimes x$. Distinct new tag tuples concatenate and sign assignments on distinct added point sets unite uniquely. Both completions use identical added indices on the two ends of each matrix unit. The redraw cell projects to the earlier redraw cell, and moving the current sign to history commutes with adding point coordinates. These identities give strict compatibility on all matrix units and account for the normalized weights used above. All choices depend on the actual finite support and partition, so taking the union over supports uses the same arrows on overlaps.

## Relation to earlier results

For a metrizable Choquet simplex, Blackadar's dimension-group realization uses a countable torsion-free abelian group mapping with uniformly dense range into the continuous real affine functions. With an element mapping to the constant one and the strict positive cone, it gives the normalized trace simplex of a simple unital AF algebra. The historical references are Effros, Handelman and Shen (1980), *Dimension groups and their affine representations*, and Blackadar (1980), *Traces on simple AF $C^*$-algebras*. For the nonmetrizable $K$ in (1), the matrix construction provides both the algebra and the stage translations inducing (2). [Blackadar (1998), *K-Theory for Operator Algebras*, 2nd ed., Theorem 7.4.3, p. 52](https://bruceblackadar.com/Mathematics/book6.pdf#page=66)

Moodie and Robert distinguish the normalized metrizable result in their introduction from their Theorem 1.1 on cones of lower semicontinuous extended-valued traces. They use sequential AF algebras. Their converse to AF realization in Theorem 1.1 has a metrizability hypothesis. The cone theorem supplies no stage translations for the present nonmetrizable normalized simplex. [Moodie and Robert (2023), pp. 1279–1280](https://ems.press/journals/dm/articles/13447360)

Gardella, Geffen, Kranz, Naryshkin and Vaccaro (2024), Theorem 2.5(6)–(7), prove that topological amenability on $T(A)$ is equivalent to topological amenability on $\overline{\operatorname{ex}T(A)}$ for an action of a discrete group on a **separable**, unital $C^*$-algebra with a nonempty trace space. These two conditions do not require countability or exactness of the group. Those extra hypotheses enter the equivalence of all eight conditions. Their Example 2.11 realizes an amenable free-group action on Cantor space as the action on the compact extreme trace boundary of a simple unital AF algebra. Here $A$ is nonseparable, the successful tests are on $E$ itself, and the midpoint calculation makes the closure premise fail. [Gardella et al. (2024), *Tracially amenable actions and purely infinite crossed products*, Theorem 2.5 and Example 2.11](https://doi.org/10.1007/s00208-024-02833-9)

The split-point boundary and its measure-theoretic pathology have classical antecedents in Bishop and de Leeuw's examples. The construction above specifies an action by automorphisms of a directed AF limit and calculates its Reiter defects on the indicated trace spaces. [Bishop and de Leeuw (1959), *The representations of linear functionals by measures on sets of extreme points*, §VII](https://aif.centre-mersenne.org/item/10.5802/aif.95.pdf#page=24)
