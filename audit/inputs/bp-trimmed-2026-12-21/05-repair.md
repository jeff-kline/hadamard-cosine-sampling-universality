# 5. Repairing a dual certificate with an independent reserve

This chapter develops the independent row batches and clipping idea of [Chen, Zhang, Ji, Dong and Liu, pp. 6–9](https://arxiv.org/pdf/2612.01557#page=6). We additionally impose exact interpolation on a support whose density can be arbitrarily close to the initial sampling fraction.

## 1. Setup and conclusion

Let $H$ be a deterministic real orthogonal matrix of order $n$ with $|H_{ij}|\le K/\sqrt n$ for fixed $K$. Take independent diagonal Bernoulli masks $R,S$ with respective fixed probabilities $b,\rho$, where $0<\rho<b<1$. Put $P=H^\top R H$, $Q=I-P$. Optionally replace $H$ by $HD$ throughout, where $D$ is a diagonal sign matrix. All good events below hold simultaneously over such sign choices by diagonal conjugation. We keep writing $H$ for the matrix in use.

There is a fixed $c\in(0,1)$ such that with high probability
$$
 \|SQS\|\le 1-c. \tag{1}
$$
Indeed $\|SQS\|=\|(I-R)HS\|^2$. Apply [Chapter 4](04-gap.md) at $p=1-b,q=\rho$ with $\epsilon=(1-r_+)/2$ and take $c=(1-r_+)/2$. The previously examined proof instead invokes the diagonal model of Kline's strong-freeness Corollary 3 with independent Bernoulli coordinates in each i.i.d. bounded pair. The corollary allows the two members of a pair to be dependent. Here they are independent.

Let $T$ interpolate data on the support into the row space and $L$ subtract the interpolant:
$$
 T=P S (SPS|_{\operatorname{ran}S})^{-1} S,\qquad L=I-T .
$$
The inverse is understood on the support. On (1), $ST=S$, $SL=0$, $Lr=r$ whenever $Sr=0$, and $T,L$ have bounded norms depending only on $c$. We use the Euclidean operator norm unless specified.

**Repair lemma.** Make available extra rows by an independent Bernoulli mask of any fixed probability $\beta>0$. Fix $t>0$ and $\epsilon>0$. There is a $v_0>0$ independent of n such that, on events of probability tending to one over $R,S$, the following holds. For any fixed $r$ with $Sr=0$ and $\|r\|_2^2\le nv_0$, with conditional probability at least $1-\epsilon$ over the reserve, there is a vector $u$ in the enlarged row space satisfying
$$
 Su=0,\qquad \|r-u\|_\infty\le t .
$$
The bound on failure probability is uniform in the chosen vector. The vector must be chosen without the reserve. We do not claim a single good reserve works for every vector. The lemma therefore applies to arbitrary errors depending on the initial rows, support, signs and any independent auxiliary data.

## 2. A fourth moment bound for the interpolation map

For $d\ge1$ put
$$
 L_d=I-P\sum_{\ell=0}^{d-1} S(QS)^\ell .
$$
On (1), $\|L-L_d\|\le c^{-1}(1-c)^d$. We claim that, simultaneously for all $1\le d\le D_n=O((\log n)^{2/3})$ and all $j$, with high probability
$$
 \sum_i |(L_d H^\top)_{ij}|^4\le \frac{(C(d+1))^{C(d+1)}}{n}. \tag{2}
$$
Here and below constants can increase from line to line. The claim needs the independent Bernoulli selectors and the entry bound $K/\sqrt n$. In fact conjugation by $D$ left-multiplies $L_d H^\top$ by $D$, so remove $D$ for the proof.

### Entry moments for short products

Consider one word of length $O(d+1)$ mapping a row-basis vector to the coordinate basis, alternating transforms $H,H^\top$ with diagonal selectors $R,I-R,S,I-S$ in the appropriate bases. This includes each summand of $L_d H^\top$. Transforms are used only to change bases, so they alternate. For any fixed positive integer $p$ and any entry $Y$ of such a word,
$$
 \mathbb E|Y|^{2p}\le n^{-p}(C p(d+1))^{C p(d+1)}. \tag{3}
$$
Expand each selector in its mean and centered part. Whenever adjacent inverse transforms cancel, combine consecutive diagonals in the same basis using the two-dimensional algebra of a Bernoulli variable. Equivalently reduce the word from one end, keeping the basis $1,x-\mathbb Ex$ in each diagonal algebra. Each multiplication by one selector or transform creates a bounded number of terms with bounded coefficients per term, using $(x-a)^2=a(1-a)+(1-2a)(x-a)$. This costs at most $C^{O(d+1)}$ in total absolute coefficients. A reduced word has $h\ge1$ transforms, with one centered diagonal at every internal visit and optional bounded endpoint factors. Remove the endpoint factors in absolute value *before* expanding the moment, since both endpoints are fixed. For the $2p$ paths every internal random index must occur at least twice in its own basis or the expectation vanishes. Even a visit to the fixed numerical endpoint is governed by this rule after removal. There are at most $p(h-1)$ free internal labels. The partition count is at most $(2ph)^{2ph}$, and the transforms supply $(K/\sqrt n)^{2ph}$. This gives (3) by the triangle inequality in $L^{2p}$.

For $y=L_dH^\top e_j$, summing over its $d+1$ terms gives $\mathbb E\sum y_i^4\le (C(d+1))^{C(d+1)}/n$. To make this simultaneous over columns we next control fluctuations.

### Concentration of a column's fourth powers

Fix $d,j$ and condition on either value of $R_{jj}$. For an input bit $s$ among the **other** $2n-1$ independent bits let $y^{(s)}$ be the output with this bit flipped and $w_s=y^{(s)}-y$. Write $W=[w_s]_s$ over these bits only. For any small fixed $\zeta>0$, outside a set of conditional probability $O(n^{-20})$,
$$
 \|y\|_\infty\le n^{-1/2+\zeta},\qquad
 \|W\|\le n^{-1/2+\zeta}. \tag{4}
$$
For the first estimate use (3) with fixed sufficiently large $p$ and absorb factors $(C p(d+1))^{O(p(d+1))}=n^{o(1)}$. For the second, telescope the difference of each word at every occurrence of the changed selector. Use original factors to its left and flipped factors to its right. For a given occurrence and mask type the matrix of all such changes has columns $\pm B e_s z_s$ with a common original left product $B$ of norm at most one, indexing here within that mask type. The scalar $z_s$ is the input at the changed location, computed on the flipped mask by the right product applied to $e_j$.

For an $S$ occurrence that product maps row to coordinate basis, so (3) applies. For an $R$ occurrence the right product maps row to row. It may have a large diagonal entry when $s=j$, which explains the conditioning. At $s\ne j$ the same proof of (3) works, since a term with no surviving transform is diagonal and vanishes there. Flipping a fixed bit and conditioning on $R_{jj}$ increase probabilities by at most a constant factor because the probabilities are interior constants. In particular one first applies (3) unconditionally and then bounds the conditional moment by dividing by the probability of the conditioning event. A union bound over $s$ and all word positions with tolerance $\zeta/2$ proves the claimed operator bound for $W$ by summing the norms of $O((d+1)^2)$ products. The same bounded ratio gives the conditional mean estimate for $\sum y_i^4$. No concentration across the exceptional bit is needed.

Set $F=\sum_i y_i^4$ and write $\mu$ for its conditional mean. On the good event (4), $\|y\|_2\le d+1$, $\max_s\|w_s\|_2\le n^{-1/2+\zeta}$. Taylor expansion gives
$$
 \sum_s (F^{(s)}-F)^2
 \le C\|W\|^2\|y^{\circ3}\|_2^2+
 C\sum_s(\|y\|_\infty^2+\|w_s\|_2^2)^2\|w_s\|_2^4
 \le n^{-3+9\zeta}
$$
for large $n$. In detail the first term is bounded by $C n^{-1+2\zeta} n^{-2+4\zeta}(d+1)^2$ using $\|y^{\circ3}\|_2^2\le\|y\|_\infty^4\|y\|_2^2$. The second is at most $Cn(n^{-1+2\zeta})^4$. Thus the $9\zeta$ allowance absorbs constants and the power of $d+1$. Off the good event, $F,F^{(s)}\le(d+1)^4$ deterministically. Conditional Efron–Stein gives $\mathbb E(F-\mu)^2\le C n^{-3+9\zeta}$. Apply it again to $(F-\mu)^2$, using
$$
 \sum_s\big[(F^{(s)}-\mu)^2-(F-\mu)^2\big]^2
 \le 8(F-\mu)^2\sum_s(F^{(s)}-F)^2+2\Big(\sum_s(F^{(s)}-F)^2\Big)^2 .
$$
For clarity, the conditional variance bound follows by exposing the free independent bits in sequence and summing squared martingale increments. Jensen bounds each squared increment in expectation by the corresponding mean squared change on replacing the bit by an independent copy, itself bounded by the flip estimate. Applied to the centered square, the first term uses the good-event bound times the variance just proved, and the second uses its square. On the bad event a deterministic polynomial in d times $O(n^2)$ is harmless at probability $O(n^{-20})$. This yields $\mathbb E(F-\mu)^4\le Cn^{-6+18\zeta}$, including the square of the variance. These expectations are conditional on either value of the exceptional bit. With $\zeta=1/100$, the probability of a deviation above $1/n$ is $O(n^{-2+18\zeta})$. Union over $j,d$ proves (2).

## 3. Geometrically smaller reserve batches

Work on (1),(2). Take independent fresh row masks $R_j$ of rates $\alpha_j=\beta 2^{-j}$, $1\le j\le J=\lceil(3\log n)^{1/3}\rceil$. Their union can be included in the independent reserve by coupling since its coordinate probability is at most $\sum\alpha_j\le\beta$. Batches may overlap and are independent of the initial masks. Set $P_j=H^\top R_j H$. Starting at $r_0=r$, for each round use
$$
 u_j=L\alpha_j^{-1}P_j r_{j-1},\quad
 e_j=r_{j-1}-u_j=L(I-\alpha_j^{-1}P_j)r_{j-1},\quad
 r_j=e_j-\operatorname{clip}_{t_j}(e_j),\qquad t_j=t2^{-j-1}.
$$
Clipping truncates each coordinate to $[-t_j,t_j]$. Each $u_j$ is in the enlarged row space and zero on the support by the definition of $L$. Hence $Sr_j=0$ inductively. At the end $u=\sum u_j$ has error bounded by $t/2+\|r_J\|_2$ in maximum norm.

Here is the conditional estimate, with $x=r_{j-1}$ fixed given the past and $v=\|x\|_2^2/n$. Let $e'_j=L_d(I-\alpha_j^{-1}P_j)x$. The omitted tail satisfies
$$
 \|e_j-e'_j\|_2^2/n\le c^{-2}(1-c)^{2d}\alpha_j^{-2}v .
$$
Write $U=L_dH^\top$, $z=Hx$. Entry $i$ of $e'_j$ is a sum of independent centered multiples of $U_{i\ell} z_\ell$, with multipliers bounded by $\alpha_j^{-1}$. Expanding its fourth moment leaves only pairs and fourth powers. Thus
$$
 \mathbb E_{j-1}\|e'_j\|_4^4
 \le C\alpha_j^{-4}\sum_i\Big(\sum_\ell U_{i\ell}^2 z_\ell^2\Big)^2
 \le C\alpha_j^{-4}\|z\|_2^4\max_\ell\sum_i U_{i\ell}^4 .
$$
The last step is Jensen with weights proportional to $z_\ell^2$. There is **no** assumption that $Hx$ is spread out. The soft threshold map is 1-Lipschitz, and $(|y|-t_j)_+^2\le |y|^4/t_j^2$. We get
$$
 \mathbb E_{j-1}\|r_j\|_2^2/n
 \le 2 c^{-2}(1-c)^{2d}\alpha_j^{-2}v
 + C \alpha_j^{-4}t_j^{-2}(C(d+1))^{C(d+1)}v^2 . \tag{5}
$$

Take $v_j=v_0\exp(-j^3)$ and $d_j=\lceil A(j+1)^2\rceil$. Choose $A$ fixed sufficiently large that the linear term at $v=v_{j-1}$ divided by $v_j$ is at most $\epsilon 2^{-j-1}$ for every $j\ge1$. This uses $j^3-(j-1)^3\le3j^2$. Choose the cutoff in (2) as $D_n=d_J$. The quadratic term at $v=v_{j-1}$ divided by $v_j$ is at most
$$
 v_0\exp\{-j^3+O_{A,c,K,\beta,t}((j+1)^2\log(j+2))\}.
$$
Choose $v_0$ fixed small enough to make this at most $\epsilon 2^{-j-1}$ for every $j$. All choices precede the limit in $n$. Conditional Markov at the first failed round and summation show $\|r_j\|_2^2\le nv_j$ through $J$ except with probability at most $\epsilon$. On success $\|r_J\|_2\le\sqrt{v_0}/n$, proving the lemma for large $n$.

## 4. Conversion to exact interpolation

Suppose a vector $w$ in the initial row space is within $\eta\sqrt n$ in Euclidean norm of some $g$ that equals a prescribed sign vector on $S$ and obeys $|g_i|\le1-2t$ elsewhere. Put $w'=w+T(g-w)$, so $Sw'=Sg$ and $\|g-w'\|_2\le(1+c^{-1})\eta\sqrt n$. Apply the lemma to $r=g-w'$ with $\eta\le\sqrt{v_0}/(1+c^{-1})$. Then $w'+u$ belongs to the enlarged row space, agrees exactly on $S$, and has absolute entries at most $1-t$ elsewhere. The same argument before rescaling applies to arbitrary prescribed values on S and a fixed absolute error tolerance off S. The initial error and tolerance determine applicability. There is no restriction on the comparison's absolute size. There is no estimate uniform in all initial errors after seeing the reserve. Taking arbitrary fixed $\epsilon$ and then a sufficiently accurate initial approximation before letting $n$ grow suffices for a high-probability existence statement.

## 5. Counts, an empty support and the quantifier order

For exact support count k one may take the Bernoulli rate $k/n\to\rho$ and condition on that count. The fourth centered moment estimate in §2 gives total failure $O(D_n n^{-1+18/100})=o(n^{-1/2})$, absorbing constants uniformly on compact interior rates. Stirling therefore suffices. The independent reserve remains independent. We use a Bernoulli base and pad the union with the reserve for fixed final measurement counts. The spectral gap also admits both counts fixed, by Chapter 4. A prescribed base row bit costs a bounded factor. Requiring a particular reserve bit to be absent costs at most $1/(1-\beta)$ on its failure bound. These transfers do not condition on the reserve's entire count.

If no interpolation is required take $S=0,T=0,L=I$. There is no spectral input. The proof uses $\max_j\sum_i |H_{ji}|^4\le K^2/n$ directly, with zero tail in (5). This variant applies to errors of kernel witnesses when the reserve is drawn from the pool used to build the unmeasured subspace.

**Why the order matters.** The following obstruction is due to the Gate 1 examiner's independent reconstruction. It concerns the strictly stronger assertion that, with high probability over the reserve, every such residual can be repaired at once. Take Walsh matrices on $\mathbb F_2^d$, and let N be the frequencies absent from both base and reserve. For fixed $v_0,t>0$ choose a fixed power of two $l>(1-\rho)t^2/v_0$. For large d partition frequencies into cosets of a fixed subspace of size l. Each coset lies entirely in N independently with probability $[(1-b)(1-\beta)]^l>0$. With high probability at least one survives. Select the first such coset without seeing S. The sum x of its rows is supported on the annihilator of the subspace, of size $n/l$, with constant nonzero magnitude there by character orthogonality. Thus for $y=(I-S)x$,
$$
 \|y\|_1/(\sqrt n\|y\|_2)\ \longrightarrow\ \sqrt{(1-\rho)/l}<\sqrt{v_0}/t
$$
in probability. This also follows for fixed support count by sampling without replacement. The adaptive residual $r=\sqrt{n v_0}\,y/\|y\|_2$ cannot be repaired: if u is in the enlarged row space and $Su=0$, then $\langle u,y\rangle=\langle u,x\rangle=0$. The proposed maximum error would imply $\sqrt{n v_0}\|y\|_2\le t\|y\|_1$, a contradiction. Choosing r after inspecting the reserve is essential to this example.
