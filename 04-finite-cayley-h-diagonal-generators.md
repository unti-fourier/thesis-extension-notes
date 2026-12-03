# A sharp variation bound on the diagonal Cayley graph of a finite group

*Unreviewed work in progress. The proof has been checked on paper. It has not been checked in Lean. Priority remains undetermined.*

Let $G$ be a finite group of order $n\ge 2$, with identity $e$. In $K=G\times G$ take the identity $o=(e,e)$ and the symmetric generating set

$$
S=\big((G\times\{e\})\cup(\{e\}\times G)\cup\{(g,g)\mid g\in G\}\big)\setminus\{o\}.
$$

We use the undirected Cayley graph with left steps $x\longmapsto sx$. In the right-step convention, inversion fixes $o$ and sends the edge $(x,sx)$ to $(x^{-1},x^{-1}s^{-1})$. It therefore identifies the two rooted graphs and relabels every individual direction by $s\longmapsto s^{-1}$, also when $G$ is nonabelian.

Write $\ell(x)$ for word length from $o$. For a real function $y$ on $K$, use counting measure to define

$$
V_s(y)=\sum_{x\in K}|y(x)-y(s^{-1}x)|,\qquad J(y)=-\sum_{x\in K}\ell(x)y(x).
$$

Let $H(K,S)$ be the maximum of $J(y)$ over $\sum_x y(x)=0$ subject to $V_s(y)\le 2-V_s(\ell)/n^2$ for **each** $s\in S$.

**Theorem.** The optimal value and the unique maximizer are

$$
H(K,S)=\frac{(n-1)(2n-1)(n^2-2n+3)}{n^4},\qquad
y_*=\frac{n^2-2n+3}{n^2}
       \left(\mathbf 1_{\{o\}}-\frac{1}{n^2}\mathbf 1\right),
$$

where $\mathbf 1$ is the constant function of value one. For the trivial group, the only zero-sum function is zero and $H=0$.

## The distance partition

Identify $(u,v)$ with the cell in the multiplication table of $G$ whose row is $u$, column is $u^{-1}v$, and entry is $v$. Left multiplication by $(g,e)$ fixes the entry, by $(e,g)$ the row, and by $(g,g)$ the column. In each case varying $g$ reaches every other cell on the corresponding line. Lines of different kinds meet in exactly one cell. This is the diagonal graph $\Gamma_D(G,2)$ of Bailey and Cameron (2021, §3). Their Theorem 5.1 gives its adjacency spectrum. Bailey, Cameron, Gavrilyuk and Goryainov (2019, §3 and §7, Example 5) record the common-neighbor counts and the distance partition for Latin-square graphs. The group table also assigns a label to each left step. The calculation below uses those labels to obtain the budget for each direction. [The diagonal graph](https://arxiv.org/html/2101.02451v1) · [Equitable partitions of Latin-square graphs](https://research-repository.st-andrews.ac.uk/handle/10023/19043)

Let $X_i=\{x\mid \ell(x)=i\}$. Each cell lies on three lines of size $n$, and two coordinate steps reach every cell. Thus $X_0=\{o\}$, $X_1=S$ has size $d=3(n-1)$, and $X_2$ consists of the $(n-1)(n-2)$ pairs of distinct nonidentity elements. In particular,

$$
\mu=\frac{1}{n^2}\sum_x\ell(x)=\frac{d+2|X_2|}{n^2}
=\frac{(n-1)(2n-1)}{n^2}.
$$

A neighbor of $o$ has $n$ common neighbors with $o$. There are $n-2$ on their shared line and two more where their other lines of different kinds cross. It therefore has $2(n-2)$ neighbors in $X_2$. For a vertex in $X_2$, each of its three lines meets two lines through $o$ in distinct neighbors, giving six neighbors in $X_1$. At $n=2$ the second shell is empty.

## The budget for each generator

Set $R=\{o\}\cup S$. With left steps the closed neighborhood of $x$ is $Rx$. Since $R^{-1}=R$, inversion gives, for each $s\in S$,

$$
|R\cap sR|=|R\cap Rs^{-1}|=n+2.
$$

The last intersection consists of the adjacent vertices $o,s^{-1}$ and their $n$ common neighbors. Hence $V_s(\mathbf 1_R)=|R\mathbin{\triangle}sR|=2(|R|-n-2)=4(n-2)$. The identity $\ell=2-\mathbf 1_R-\mathbf 1_{\{o\}}$ separates steps between $X_1$ and $X_2$ from those incident to $o$. The two indicators change on disjoint edges, and $V_s(\mathbf 1_{\{o\}})=2$. Every generator therefore has the same budget

$$
B=2-\frac{4n-6}{n^2}.
$$

## The weighted edge proof

Let $E$ be the set of undirected edges. Orient edges between distinct shells away from $o$. Put weight $\alpha$ on each edge from $X_0$ to $X_1$ and $\beta$ on each edge from $X_1$ to $X_2$, with

$$
\alpha=\frac{\mu}{d}=\frac{2n-1}{3n^2},\qquad
\beta=\frac{2-\mu}{6}=\frac{3n-1}{6n^2}.
$$

Give edges within a shell weight zero and orient them arbitrarily. For the resulting flow $\phi$, outgoing weight minus incoming weight equals $\mu-\ell$ at every vertex. Indeed the three shell values are $d\alpha=\mu$, $2(n-2)\beta-\alpha=\mu-1$, and $-6\beta=\mu-2$ whenever $X_2$ is nonempty.

Since $\alpha-\beta=(n-1)/(6n^2)>0$, summing the divergence against any feasible $y$ gives

$$
\begin{aligned}
J(y)&=\sum_x(\mu-\ell(x))y(x)
     =\sum_{u\to v}\phi_{uv}\big(y(u)-y(v)\big)\\
&\le \alpha\sum_{\{u,v\}\in E}|y(u)-y(v)|
 =\frac{\alpha}{2}\sum_{s\in S}V_s(y)
 \le \frac{\mu B}{2}.
\end{aligned}
$$

Each undirected edge contributes twice to the sum of variations, including edges labelled by involutions. The final inequality uses the [budget for each generator](#the-budget-for-each-generator). The displayed $y_*$ has coefficient $B/2$ on the centered indicator of $o$, so $V_s(y_*)=B$ simultaneously for all $s$ and $J(y_*)=\mu B/2$.

For equality, $y$ must agree across every edge whose weight is strictly less than $\alpha$. Every edge with both endpoints different from $o$ has such a weight. Deleting $o$ leaves the graph connected even using only coordinate edges. To see this, fix $h\ne e$. From any $(u,v)\ne o$, keep a nonidentity coordinate fixed while setting the other to $h$, then set the previously fixed coordinate to $h$ as well. Thus $y$ is constant off $o$. The zero-sum condition makes it a multiple of $\mathbf 1_{\{o\}}-n^{-2}\mathbf 1$, and the value $\mu B/2$ forces that multiple to be $B/2$.

For $n=2$ the graph is $K_4$. An earlier public note already gives $H=9/16$ and the attaining array $(9,-3,-3,-3)/16$, with the identity first. Here the equality argument also gives uniqueness and applies at every order. For example, both $C_6$ and the nonabelian group $S_3$ give $H=55/48$. [Earlier order-four calculation (in Japanese)](https://github.com/unti-fourier/thesis-extension-notes/blob/d3a9dc176cc41eede1c43e4d559b3f83f2ad5095/04-finite-cayley-h-products-and-generators.md)
