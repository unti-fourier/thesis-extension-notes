# 有限 Cayley 群の変分係数 \(H\) の直積公式と位数4の反例（WIP）

有限群 \(G\) と対称生成集合 \(S\) に対し、語長を \(\ell\)、\(V_s(y)=\sum_{x\in G}|y(x)-y(s^{-1}x)|\)、\(\gamma_s=V_s(\ell)/|G|\) と置く。標準自由群 \(F_m\)（\(m\ge2\)）と \((G,S)\) の座標生成元を用いた積作用 \(F_m\times G\curvearrowright\partial F_m\times G\) で、有限半径プロファイルの三次項に次の有限 LP の値が現れる。
\[
H(G,S)=\max\left\{-\sum_x\ell(x)y(x)\ \middle|\
 y\in\mathbb R^G,\quad \sum_x y(x)=0,\quad V_s(y)\le2-\gamma_s\quad(s\in S)\right\}.
\]
変分と目的関数には数え上げ和を使う。座標生成集合で \(H\) は加法的であり、\(C_2\times C_2\) に対角生成元を一つ加えると \(1/2\) から \(9/16\) に変わる。

## 座標直積

有限群 \((K,S),(L,T)\) に対し \(p=|K|,\ q=|L|\)、\(U=(S\times\{e\})\cup(\{e\}\times T)\) とする。積の語長は \(\ell_K(x)+\ell_L(z)\)。したがって \(V_{(s,e)}(\ell)=qV_s(\ell_K)\) で、\(pq\) で割れば \(\gamma_{(s,e)}=\gamma_s^K\) となる。もう一方も \(\gamma_{(e,t)}=\gamma_t^L\) である。

実行可能な \(Y(x,z)\) の周辺和 \(f(x)=\sum_zY(x,z),\ g(z)=\sum_xY(x,z)\) は、ともに総和ゼロで、三角不等式により各因子で実行可能である。目的値は \(f,g\) の二つの目的値の和に等しい。逆に各因子の最適解から \(Y(x,z)=f(x)/q+g(z)/p\) と置くと、周辺和は \(f,g\) であり、各座標方向の変分も因子の変分に等しい。従って
\[
 H(K\times L,U)=H(K,S)+H(L,T).
\]

## 立方体と語球

標準生成元の \((\mathbb Z/2)^d\)（\(d\ge1\)）では \(\ell(x)=|x|\) は Hamming 重みで、各 \(\gamma_i=1\)。座標置換平均は目的値を保ち、すべての方向の制約を満たす。距離 \(j\) の層の値を \(v_j\)、\(t_j=v_j-v_{j+1}\) とする。固定した座標を反転する辺で層 \(j\) と \(j+1\) を結ぶものは \(\binom{d-1}{j}\) 本あり、変分では両向きを数える。\(B_j=\{x:|x|\le j\}\) とすれば、対応する目的係数は球内の \(d/2-|x|\) の和である。差分 LP の制約と目的値は
\[
 \sum_{j<d} w_j|t_j|\le1,\qquad \sum_{j<d}A_jt_j,\qquad
 w_j=2\binom{d-1}{j},\quad
 A_j=\sum_{h=0}^j(d/2-h)\binom dh=\frac d2\binom{d-1}{j}.
\]
最後の等式は \((d-2h)\binom dh=d(\binom{d-1}{h}-\binom{d-1}{h-1})\) の和である。全 \(0\le j<d\) で双対比 \(A_j/w_j=d/4\) がそろい、\((\mathbf1_{B_j}-|B_j|/2^d)/w_j\) がこの上界に達する。従って \(H=d/4\) で、原点を中心とする真の語球はどの半径も単独で最適解を与える。

## 対角生成元を一つ加えた最小例

\(G=C_2\times C_2=\{0,a,b,c\}\)、\(c=a+b\) とする。両座標因子の生成元はそれぞれ一つで、上の公式から因子の \(H\) の和は \(1/2\) である。座標生成集合では \(\ell(c)=2\)、各方向の予算は1。\(S'=\{a,b,c\}\) と拡大しても各座標への射影から単位元を除いた生成集合は同じである。一方、\(\ell'(c)=1\) となり、全非零元の語長が1にそろう。各 \(s\in S'\) について語長の差が出るのは \(0,s\) の二点だけなので \(\gamma'_s=2/4=1/2\)、予算は \(3/2\) になる。

総和ゼロの \(y\) の目的値は \(y(0)\) である。\(V_s(y)\ge2|y(0)-y(s)|\) より、三方向の不等式を足すと
\[
 4y(0)=\sum_{s\ne0}(y(0)-y(s))\le3\cdot\frac34 .
\]
順序 \((0,a,b,c)\) で \(y=(9,-3,-3,-3)/16\) とすると、各 \(V_s=3/2\) で等号になる。よって \(H(G,S')=9/16\)、加法式との差は \(1/16\) である。非自明な二因子の直積は少なくとも位数4を持つ。またこの群で異なる非零元二つを生成元に取ると必ず基底となり、標準の正方形に群自己同型で移る。

## 先行資料と検証範囲

Bell–Nagórko「Property A and duality in linear programming」（2021年著者版、§2 Proposition 2.5、Theorem 8.1 と §8.1）は、有限グラフで球に台を持つ確率行の最小の辺欠損を扱う。立方体で隣接二球の対称差に得た \(2\binom{d-1}{j}\) が、ここでの \(w_j\) と一致する。上の \(H\) は固定した語長との対を、方向別の変分制約の下で最大化する量である。[著者版 Theorem 8.1 とその証明](https://arxiv.org/pdf/2109.04891#page=34)

2026年12月2日に公開資料を照合した。GitHub の既存 WIP には有限半径の接頭辞 LP と巡回因子の大半径式がある。Hexagon と Zenodo の Tomar（2026）の立方体論文は、中心化した関数の \(L^1\) ノルムと離散勾配のユークリッド長の期待値を比較する Poincaré 定数を扱う。本稿の係数・直積公式・反例の先取性は未確認である。[GitHub の有限半径 LP](https://github.com/unti-fourier/thesis-extension-notes/blob/88de46da30dc17c3818eed5830229730b5a96e07/04-free-boundary-finite-cayley-profile.md)・[巡回因子の式](https://github.com/unti-fourier/thesis-extension-notes/blob/88de46da30dc17c3818eed5830229730b5a96e07/04-free-boundary-wrapped-cyclic-profile.md)・[Tomar の Hexagon 版](https://hexagonmath.org/2611.00385v2)・[Zenodo 第4版](https://doi.org/10.5281/zenodo.24644680)

関連する既存の Lean 4.27 検査では、有限半径の接頭辞 LP との等式と最小値の達成を検証済みである。固定した層質量での強双対性の検査は、Dvorak–Kolmogorov（2026）定理 1.3 の一般有限 LP 定理を明示的な引数に取る。本稿での \(H\) の三次項への同定、直積公式、立方体と位数4の計算は書面検証の段階である。[Dvorak–Kolmogorov 定理 1.3](https://afm.episciences.org/17678/pdf#page=2)
