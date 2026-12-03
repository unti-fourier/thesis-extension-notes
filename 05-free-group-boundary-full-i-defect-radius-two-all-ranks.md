# 自由群境界の閉二球における full $I$-defect と最適場の一意性

未査読の研究ノート（work in progress）。全階数の証明を独立に書面検算し、有限の語の数え上げを整数計算でも照合した。Lean による形式検証と、結果の初出の確定には至っていない。

## 定理

階数 $k\ge2$ の自由群 $F_k$ が、無限簡約語の境界 $X=\partial F_k$ に左から作用するとする。標準対称生成集合について、共通許容台 $K$ と試験集合 $T$ をともに閉語球 $B(e,2)$ とする。連続な非負確率場 $p:X\to\operatorname{Prob}(K)$ を群全体へ零延長する。$\lambda_g f(h)=f(g^{-1}h)$ と書く。矢 $(h,\omega)$ は $\omega$ から $h\omega$ に向かうので、始点を固定した source 列は $\phi_\omega(h)=p_{h\omega}(h)$ である。range の各行だけを質量一に規格化し、source 列はそのまま用いる。欠損は絶対値の和で測る。

$$
\begin{aligned}
 D_r(p)&=\max_{g\in T}\sup_{\xi\in X}\|p_\xi-\lambda_g p_{g^{-1}\xi}\|_1,\\
 D_s(p)&=\max_{g\in T}\sup_{\omega\in X}\|\phi_\omega-\lambda_g\phi_\omega\|_1,\qquad
 D_I(p)=\max\{D_r(p),D_s(p)\}.
\end{aligned}
$$

$q=2k-1$、$d=q+1$、$n=1+dq$、$Z=q+2dn=(2q+1)n+d^2$ と置く。このとき

$$
\boxed{\displaystyle \min_p D_I(p)=\delta_k
=2\left(1-\frac{2d^2}{Z}\right)
=\frac{2q(2q^2+2q+1)}{2q^3+4q^2+5q+2}.}
$$

**最適場は、対称性を仮定しない全連続確率場の中で一意である。** すべての境界点で同じ分布 $f_{\ast}$ を取り、$K$ 内の偶数長の各語に $(2q+1)/Z$、奇数長の各語に $d/Z$ を置く。例えば $k=2$ では $\delta_2=150/107$、$k=3$ では $\delta_3=610/377$ となる。

## 達成場と二つの下界

二つの非負列の共通質量を $\sum_h\min(f(h),f'(h))$ と呼ぶ。両列の質量が $m$ であれば $\ell^1$ 距離は $2(m-\text{共通質量})$ である。$K$ には偶数語が $n$ 個、奇数語が $d$ 個ある。偶数・奇数の一点当たりの質量を $c\ge b$ とする定数場では、長さ一の移動の共通部分に偶奇の異なる $2d$ 対があり、共通質量は $2db$。長さ二の移動では共通部分は中点とその $d$ 個の隣接点であり、共通質量は $b+dc$ である。$2db=b+dc$ と $nc+db=1$ の解が $f_{\ast}$ である。どの非自明な試験でも両側の共通質量は $2d^2/Z$ になる。

以下、$\nu$ は初字の $d$ 通りと以降の各 $q$ 通りを一様に選ぶ境界測度とし、$m(\omega)=\|\phi_\omega\|_1$、$\bar m=\int_X m\,d\nu$ と置く。任意の許容場に対して用いるのは次の二式である。

$$
 D_s(p)\ \ge\ \delta_k\sup_\omega m(\omega),\qquad
 D_r(p)\ \ge\ \delta_k+\frac{4d}{Z}(1-\bar m). \tag{1}
$$

### 各 source 列での不等式と等号

$K$ に台を持つ任意の非負列 $f$ の質量を $m$、最大並進欠損を $D(f)=\max_{g\in T}\|f-\lambda_g f\|_1$ とする。$H_j$ を長さ $j$ の全移動との共通質量の平均とする。$L=2dn,\ C=2d^2$ と置けば、$Z=q+L$ である。$qH_1+LH_2$ の中で、$|uv^{-1}|=1,2$ の無向対 $\{u,v\}$ に掛かる重みはそれぞれ $w_1=2q/d,\ w_2=4n/q$ になる。各対の最小値を両端の値の加重平均で抑え、重みを次のように配る。

- 距離一の対は全量を奇数端に、異なる一文字語の対は半分ずつ両端に配る。各奇数頂点の係数は $dw_1+qw_2/2=C$。
- 根と二文字語の対では $\gamma=d/(2n)$ を根へ、残りを二文字語へ配る。末字が同じ異なる二文字語の対は半分ずつにする。根の係数は $dq\gamma w_2=C$、各外側頂点の係数は $(1-\gamma+(q-1)/2)w_2=C$。移動が左から作用するので、距離二の外側の対を決めるのは末字である。

従って $Z(m-D(f)/2)\le qH_1+LH_2\le Cm$。これを各 $\phi_\omega$ に適用すると (1) の第一式が出る。$m>0$ で $D(f)=\delta_k m$ なら、両側に正の割合を配った対の両座標はすべて等しい。根はすべての二文字語と結ばれ、一文字語は互いにすべて結ばれる。従ってこの列自体が偶数側で一定値 $c$、奇数側で一定値 $b$ を取る。距離一の等号で $b\le c$、$q,L>0$ と前側の不等式の等号で $H_1=H_2$ となる。よって $2db=b+dc$、$nc+db=m$ から $f=mf_{\ast}$ が従う。

### range の平均が source の不足を補う

$i$ を $h$ と $\xi$ の共通接頭辞長、$j=|h|-i$ とする。長さ $N>|h|$ の円筒の $h^{-1}$ による逆像は長さ $N-i+j$ の円筒である。従って $h_\#\nu$ の $\nu$ に対する密度は $q^{i-j}$ になる。各 $\xi$ で型 $(i,j)$ の中から座標 $h$ を一様に選び、$p_\xi(h)$ を $\nu$ でも平均した値を、型 $00,10,01,20,11,02$ の順に $(a,x,y,u,v,z)$ とする。各型の個数とその個数に上の密度を掛けた値より

$$
 M=1=a+x+qy+u+(q-1)v+q^2z,\qquad
 \bar m=a+qx+y+q^2u+(q-1)v+z .
$$

$\xi=g\eta$ を消去のない分解とし、$g$ は先頭 $\ell=1,2$ 文字を表す。$\eta$ も $\nu$ に従い、$\eta$ を固定すると許される $g$ は $q^\ell$ 通りで等確率である。共通部分の両端での型と多重度は次表の通り。最終列は $\eta$ と第二端の一座標を指定したとき、その座標を生じる $g$ の個数である。

| $\ell$ | $h\to g^{-1}h$ の型 | $\xi$ 固定での対の数 | 第二端の一座標当たりの $g$ 数 |
|---|---|---|---|
| $1$ | $00\to01,\ 10\to00,\ 20\to10,\ 01\to02,\ 11\to01$ | $1,1,1,q,q-1$ | $1,q,q,1,q-1$ |
| $2$ | $00\to02,\ 10\to01,\ 20\to00,\ 11\to02$ | $1,1,1,q-1$ | $1,q,q^2,q-1$ |

一歩では経路の両端と、そこから経路外へ一歩の各 $q$ 点が共通部分になる。二歩 $g=st$ では $e,s,st$ と $sw$（$w\ne s^{-1},t$）が共通部分である。例えば後者の $11\to02$ で指定した二文字語 $t^{-1}w$ を得るには、$t$ が決まり、$s^{-1}$ は $w,t$ を避ける $q-1$ 通りである。

$[b,c]=\min(b,c)$ と書く。平均した最小値を両端の平均の小さい方で抑えると、$1-D_r(p)/2$ は次の $A,B$ の両方以下である。

$$
 A=[a,y]+[x,a]+[u,x]+q[y,z]+(q-1)[v,y],\qquad
 B=[a,z]+[x,y]+[a,u]+(q-1)[v,z].
$$

一歩では奇数側を取ると $qA\le 2qx+2q^2y$。二歩では、各項をその二座標の線形結合で次のように上から抑える。各行で二係数は非負で、その和は左欄の係数に等しい。

| 項 | 左の座標の係数 | 右の座標の係数 |
|---|---:|---:|
| $L[a,z]$ | $2dq$ | $2d(q^2+1)$ |
| $L[x,y]$ | $2q(2q+1)$ | $2(q^3+q+1)$ |
| $L[a,u]$ | $2d$ | $2d^2q$ |
| $L(q-1)[v,z]$ | $2d^2(q-1)$ | $2dq^2(q-1)$ |

六座標の係数を集めると $Z(1-D_r(p)/2)\le qA+LB\le 2d(qM+\bar m)$。$M=1$ を代入すると (1) の第二式を得る。

### 境界に依存する最適場の一意性

$\bar m\ge1$ なら (1) の source 側、$\bar m\le1$ なら range 側から $D_I(p)\ge\delta_k$ が従う。達成時には range 側から $\bar m\ge1$、source 側からすべての $\omega$ で $m(\omega)\le1$。有限和 $m$ は連続で、$\nu$ はすべての空でない円筒に正の測度を与える。従って $m(\omega)=1$ が全点で成立する。各 $\phi_\omega$ が列の評価で等号を取り、$\phi_\omega=f_{\ast}$ となる。$p_\xi(h)=\phi_{h^{-1}\xi}(h)$ が元の場の全座標を決める。この段階で六つの平均値から個々の境界点の値を推定する必要はない。

## 公開ノート・一次資料との対応

- **同じ台・同じ試験での range の値。** unti-fourier の境界ノート（2026）の「Radius two for the two-letter test on $F_2$」では $D_r$ の最小値は $6/5$、最適場は ray の先頭三点に $(2/5,1/5,2/5)$ を置く。今回と同じ許容場で $D_I$ を取ると $150/107$ に上がり、最適場は境界に依存しない。同ノートの全階数の $2/(R+1)$ は生成元だけを試す range の値である。[公開ノートの閉二球の命題](https://github.com/unti-fourier/thesis-extension-notes/blob/d3a9dc176cc41eede1c43e4d559b3f83f2ad5095/05-free-group-boundary-radius-profile.md#L70-L78)
- **同じ両側の規約での別の半径。** unti-fourier の半径三ノート（2026）は $F_2$、$K=T=B(e,3)$、未正規化 source、全連続確率場で $8/5$ を証明し、三文字接頭辞で決まる達成例を与える。本稿で追加するのは閉二球での全階数の値と、すべての最適場の分類である。群上の一分布についての先の書面計算（左正則移動の偶数閉球試験）を支持・試験半径ともに二に特殊化すると、最小値も最適分布 $f_{\ast}$ も同じになる。ここで必要な追加の結論は、境界依存を許しても各点の source 列で質量一とスカラー評価の等号が同時に成立することである。[半径三の公開定理](https://github.com/unti-fourier/thesis-extension-notes/blob/d3a9dc176cc41eede1c43e4d559b3f83f2ad5095/05-f2-boundary-full-i-defect-radius-three-wip.md#L3-L13)
- **他の raw $I$ 評価。** unti-fourier の étale groupoid ノート（2026）は、range ファイバーの球の体積が一様 doubling であるとき、規格化した tent 関数の両側欠損に $O(1/R)$ の上界を与える。標準語長を持つ今回の変換 groupoid のファイバーでは球の濃度は $1+d(q^R-1)/(q-1)$ で、この仮定を満たさない。[一様 doubling の仮定と上界](https://github.com/unti-fourier/thesis-extension-notes/blob/d3a9dc176cc41eede1c43e4d559b3f83f2ad5095/06-etale-counting-i-doubling-propagation.md#L5-L23)
- **二つの既知の入力。** Bardadyn・Kwaśniewski・McKee（2023年初稿）§4.1、式 (4.5)–(4.6) は étale groupoid の $I$-norm を source と range の絶対値和の上限の最大として定義する。Boyer・Pinochet Lobos（2017）§1.1 は標準自由群境界で $d(h_\#\nu)/d\nu=q^{\beta_\xi(e,h)}$ を与える。木上で $\beta_\xi(e,h)=2i-|h|$ なので、これは上で用いた密度そのものである。[両側ノルムの定義](https://arxiv.org/html/2303.09997v4#S4.SS1)・[境界測度の変換則](https://arxiv.org/html/1601.00668#S1.SS1)
- **Reiter 場と Property A。** Nowak（2008）Definitions 3.1–3.2 は生成元誤差 $1/n$ を指定して共通台の濃度を最小化し、Theorem 3.15 は体積成長による下界を与える。Bell・Nagórko（2021年初稿、2025年オンライン刊行）Theorem 3.2 は有限グラフの Property A の行変動問題とその双対を結ぶ。Ozawa（2026）Definition 27 は群上の確率場について、有限試験集合の各行変動の上限を足し、uniform exactness の modulus を定める。これらの命題で最適化する量には本稿の未正規化 source 列の欠損が入らない。[Nowak](https://doi.org/10.1016/j.aim.2008.04.012)・[Bell–Nagórko](https://arxiv.org/html/2109.04891#S3)・[Ozawa](https://arxiv.org/html/2604.22412v4#S9)

**公開目録での照合範囲（2026年12月2日）。** GitHub では上記リポジトリの固定版の公開 Markdown を照合した。Hexagon では Reiter、free group、amenability、groupoid の公開検索結果を調べた。近い掲載例である Konstantin Slutsky 寄稿（2026）の要旨の主命題は、可算 Borel 同値関係の Borel amenability と、各確率測度に関する conull 集合での hyperfiniteness の同値である。Zenodo では free group と amenability などの公開書誌を調べた。Martino Lupini（2026）の登録要旨が述べるのは、第二可算・局所コンパクト Hausdorff étale groupoid の被約代数の exactness と strong amenability at infinity などの同値である。後者は登録要旨までの照合で、本文の定理番号は未確認である。[Hexagon の掲載要旨](https://hexagonmath.org/2612.00062v1)・[Zenodo の登録要旨](https://zenodo.org/records/23362599)

照合した公開ノートと上記の命題・要旨では、この閉二球の全階数公式と全連続場での一意性を併せた結果は確認できなかった。GitHub 全体のコード検索、両目録の全登録本文、検索に現れない資料の照合は完了しておらず、優先性は未確認である。

**検算範囲。** 全 $k\ge2$ に対する値と一意性は上の書面証明による。補助の整数検算では、例えば $q=5,9$ で、尾の先頭二文字と付加語の組をそれぞれ 900、8,100 通り、長さ三の円筒と台座標の組を 5,550、81,810 通り調べ、上記の多重度と逆像長を照合した。
