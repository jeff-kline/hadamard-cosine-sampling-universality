# A reused projection mask with finitely many channels

Supplement for real normalized Hadamard bases. This is the fixed-channel lemma used in the two scalar separation constructions. Section numbers and notation are local to this supplement. The main recovery and computation theorems do not depend on it.

## 1. Statement

Let $m\to\infty$, $B=B_m$ orthogonal with $|B_{ai}|=m^{-1/2}$. Indices $i$ denote sites and $a$ base frequencies. Fix a normalized Walsh matrix $W$ of order $q$ (including $q=1$), a fixed positive diagonal $D$ of size $q$ and a rate $0<b<1$. At each frequency independently sample a mark consisting of $q$ independent Bernoulli $b$ bits. Regard the selected Walsh rows as column vectors. Let $P_a$ project orthogonally onto their span after applying $D$ to the vectors, with empty span allowed. Write
$$
 J=\mathbb E P_a,\qquad L_a=P_a-J,\qquad
 M=(B^\top\otimes I_q)\operatorname{diag}_a(L_a)(B\otimes I_q).
$$
The entire family of marks is used at every time. In particular $\|M\|\le 1$ since $0\le P_a,J\le I$. Multiplication by a diagonal of Walsh character signs commutes with $D$ and permutes the Walsh rows. Conjugating $P_a$ by that diagonal therefore preserves its law. Distinct columns are separated by some character, so $J$ is diagonal and
$$
 \mathbb E L_{a,jk} L_{a,jl}=\mathbf1_{k=l}T_{jk},
 \qquad T_{jk}=\mathbb E L_{a,jk}^2 .
 \tag{1}
$$
Write $J_j=J_{jj}$, $\theta_j=1-J_j$. The empty and single-row events give $0<J_j<1$ and $T_{jk}>0$ even off diagonal since every scaled Walsh row has full support. From $P_a^2=P_a$, $\sum_k T_{jk}=J_j\theta_j$. Only the fixed bounded finite mark, centering, (1) and the uniform operator bound are used in the iteration estimates.

Fix a finite horizon $H$. Each coordinate $(i,j)$ has a deterministic type $\lambda_{ij}$ from a fixed finite set, with channel proportions converging to $\pi_j$. A type can collect all local data for all times. The first input $f^1_j(\lambda)$ is a fixed scalar per type. At $2\le h\le H$ let $f^h_j(x,\lambda)$ be fixed Lipschitz functions in $x$. Set
$$
 X^h=M F^h,\qquad F^h_{ij}=f^h_j(X^{h-1}_{ij},\lambda_{ij})
$$
with the first argument omitted at time one. Define a centered Gaussian trajectory $Z_j$ for each channel, independent of $\Lambda_j\sim\pi_j$, by
$$
 C_j^{hu}=\mathbb E Z_j^h Z_j^u
 =\sum_k T_{jk}\,\mathbb E V_k^h V_k^u,\qquad
 V_k^h=f_k^h(Z_k^{h-1},\Lambda_k). \tag{2}
$$
Use a common type and the joint earlier trajectory in each expectation. The formula extends the old covariances by sums of positive semidefinite Grams. Assume $\sigma_{jh}=\sqrt{C_j^{hh}}>0$. Singular joint covariances are allowed.

For each $h,j$ let $\mu_i,d_i$ be the expectations of $f_j^h(\sigma_{j,h-1}N,\lambda_{ij})$ and $N f_j^h(\sigma_{j,h-1}N,\lambda_{ij})$ for $N$ standard normal. At time one take the input itself and zero, respectively. Require for the **actual arrays**
$$
 \max_a |(B\mu)_a|=o(\sqrt m),\qquad
 \max_{a,c}|(B\operatorname{diag}(d)B^\top)_{ac}|=o(1).
 \tag{3}
$$
The diagonal in the second test is exactly $m^{-1}\sum_i d_i$. Thus the average derivative in the standardized variable is $o(1)$ in every channel, by Gaussian integration by parts for Lipschitz functions. The average expected derivative in the original variable is this number divided by its fixed positive scale.

**Conclusion.** In each channel the empirical law of $(\lambda_{ij},X^1_{ij},\ldots,X^H_{ij})$ converges in probability in Wasserstein distance of order two to the law of $(\Lambda_j,Z_j^1,\ldots,Z_j^H)$. Encode finite types by distinct unit vectors. This gives simultaneous convergence of the finitely many empirical laws. It imposes no joint law on different channels at a common site.

For the scalar mixed application we also verify the following precise allowance. In (3) one may omit the derivative entries in $E_m\times E_m$ for a bounded number of designated frequencies $E_m$. The mean test still includes all frequencies. The diagonal identity still holds by taking any $a$ outside $E_m$. Section 5 gives the entire extra estimate. Taking $E_m=\varnothing$ proves the requested statement.

The horizon, mark law, types and functions are fixed first. For each polynomial approximation fix all degrees before taking $m\to\infty$. Every moment estimate fixes its moment order too. Constants may depend on these fixed data. Only after the dimension limit do we improve the approximation.

## 2. Tensors and evaluation

Choose an orthonormal basis $\phi_1,\ldots,\phi_s$ of the real centered functions on one mark with its probability law. These functions are bounded since the support is finite and fixed. Put $\phi_\alpha(a)=\phi_\alpha(\text{mark at }a)$ and
$$
 L_{a,jk}=\sum_\alpha c_{jk\alpha}\phi_\alpha(a),\qquad
 \sum_\alpha c_{jk\alpha}c_{jl\alpha}=\mathbf1_{k=l}T_{jk}.
$$
A label $v=(a,\alpha)$ has unit vector $e_v$ in $\mathcal H=\mathbb R^{ms}$. A tensor $A=(A_p)_{0\le p\le d}$ has symmetric components in $\mathcal H^{\otimes p}$ with scalar degree zero. Write
$$
 \langle A,B'\rangle_*=\sum_p p!\langle A_p,B'_p\rangle_{\rm HS},
 \qquad \|A\|_*^2=\langle A,A\rangle_*.
$$
Here HS is the Euclidean norm on all ordered entries. The product $\odot$ adds degrees and averages the ordinary tensor products over permutations, summing over degree choices. It has identity 1 and $\|A\odot C\|_*\le C_d\|A\|_*\|C\|_*$ for bounded total degree by the triangle inequality and the fixed factorials.

A proper cut flattens a homogeneous tensor into a map from the legs on a nonempty proper subset to the remaining legs, with Euclidean operator norm. A slice fixes a single leg to $e_v$. Write $D_v A$ for formal differentiation, giving $p$ times this slice in degree $p-1$ from degree $p$. It obeys the product rule, is adjoint to $e_v\odot$ in the star metric, and
$$
 \sum_v\|D_v A\|_*^2=\sum_p p\,p!\|A_p\|_{\rm HS}^2.
 \tag{4}
$$
These identities follow by counting the positions of the selected leg. Use $s_a(A)^2=\sum_\alpha\|D_{a\alpha} A\|_*^2$ for the squared frequency slice size. For a family $A_i$ its synthesis norm is the operator norm of $x\mapsto\sum_i x_i A_i$ from Euclidean site space to the indicated tensor space. For several degrees use the star direct sum.

Let $\Pi$ be coordinate projection keeping only tuples with pairwise distinct **frequencies**, irrespective of their basis indices. It commutes with permutations and symmetrization. Define
$$
 I(A)=\sum_p\sum_{v_1,\ldots,v_p}(\Pi A_p)_{v_1\ldots v_p}
                 \prod_{\nu=1}^p \phi_{\alpha_\nu}(a_\nu).
$$
Independence across frequencies and centering kill unmatched frequencies. Orthonormality at a matched frequency forces the two indices to coincide. There are $p!$ orderings, hence
$$
 \mathbb E I(A)I(C)=\langle\Pi A,\Pi C\rangle_* . \tag{5}
$$
For two unsymmetrized factors the squared norm lost when one specified leg in each factor has equal frequency is the sum over $a$ of the products of their squared leg-slice norms summed over basis indices. It is bounded by $C_d\max_a s_a(A)^2\sum_a s_a(C)^2$. Further factors cost their squared norms. Summing over possible leg pairs before symmetrizing controls every collision between factors.

## 3. Probability calculation for bounded degrees

Consider a fixed list of tensors $A^v$ of bounded degree with zero scalar, bounded star norm, converging star Grams $K_{vw}$, vanishing proper cuts of every component, $\max_a s_a(A^v)=o(1)$ and $\|(1-\Pi)A^v\|_*=o(1)$. We prove joint moment convergence of their evaluations to $N(0,K)$, and, when $K_{vv}=1$,
$$
 \left\|I((A^v)^{\odot l})-\mathrm{He}_l(I(A^v))\right\|_{L^2}=o(1)
 \quad(l\text{ fixed}). \tag{6}
$$
The probabilists' Hermites have generating function $\exp(tx-t^2/2)=\sum_l\mathrm{He}_l(x)t^l/l!$.

**Moment bound.** At one frequency use either the basis vector of functions $\Phi=(\phi_\alpha)_\alpha$ or an independent standard Gaussian vector in $\mathbb R^s$. For even $p\ge2$ and deterministic $x,v$,
$$
 \|x+\Phi\cdot v\|_{L^p}^2\le x^2+C_p\|v\|^2 .
$$
Indeed all unit-direction moments up to $p$ are uniformly bounded, the first-order term vanishes, and each odd mixed power of order $3,\ldots,p-1$ is bounded by half the sum of its two neighboring even powers in absolute magnitudes. Choose $C_p$ so the binomial expansion of $(x^2+C_p\|v\|^2)^{p/2}$ dominates all coefficients. Conditional application followed by the $L^{p/2}$ triangle inequality bounds the squared norm of $A+\Phi\cdot V$ by $\|A\|_p^2+C_p\sum_\alpha\|V_\alpha\|_p^2$ for coefficients depending only on the other frequencies. Induction over frequencies weights the squared coefficient of each multilinear monomial of degree $l$ by at most $C_p^l$ with $C_p\ge1$. By (5) this gives $\|I(A)\|_p\le C_p^{d/2}\|\Pi A\|_*$ for all mixtures of the two laws.

**Replacement.** Include in the list any fixed products of copies grouped with $\odot$. Their norms are bounded and their maximum slices vanish by the product rule and (4). Their deletion errors vanish by the collision bound and telescoping the internal deletions. In a joint polynomial moment replace one entire frequency vector at a time. For a tensor $A$ the coefficient of $\phi_\alpha(a)$ in its evaluation is the evaluation of $D_{a\alpha}\Pi A$ using the remaining frequencies. Its norm in each fixed $L^p$ is at most a constant times the star norm of that derivative. Deletion only restricts the entries of each slice. Write $u_a^2$ for the sum of $s_a(A)^2$ over the enlarged list. In expanding the moment, orders zero through two in this frequency agree by independence from the coefficients and matching mean and covariance. For an ordinary product of $p$ evaluations write each as $A_g+\sum_\alpha\Phi_\alpha(a)V_{g\alpha}$, where the coefficients depend only on other frequencies. In a term selecting $k\ge3$ changed factors, first integrate their product of $k$ coordinates of $\Phi(a)$. Its expectation has modulus at most a fixed constant by Hölder with exponent $k$ for each coordinate, under either law. For the remaining product of $k$ coefficients $V_{g\alpha}$ and $p-k$ terms $A_g$, use Hölder with exponent $p$ for each factor. Their $L^p$ norms are at most $C u_a$ and $C$ respectively by the moment bound (round $p$ up to an even integer if needed). Thus the cost is at most $C u_a^k$, including the fixed number of coordinate and factor choices. Thus total error is at most $C\max_a u_a\sum_a u_a^2=o(1)$. This calculation allows dependence of all the components at a frequency.

**Gaussian calculation.** Treat each evaluated product as one group. For the projected group tensors Wick's formula leaves only pairings between distinct groups since an internal pair forces repeated frequency. In each surviving contraction we may now remove the projections at cost $o(1)$. Indeed a complete pairing without internal edges has absolute value at most the product of the Hilbert norms. Merge two adjacent tensors contracting all mutual edges, using the Hilbert matrix product bound, and repeat in each connected component. In detail, for a surviving contraction $\mathcal C$ and homogeneous group tensors $B_1,\ldots,B_r$, the projected minus unprojected value is
$$
 \sum_{g=1}^r\mathcal C(\Pi B_1,\ldots,\Pi B_{g-1},(\Pi-I)B_g,B_{g+1},\ldots,B_r).
$$
Its modulus is at most $\sum_g\|(I-\Pi)B_g\|_{\rm HS}\prod_{j\ne g}\|B_j\|_{\rm HS}=o(1)$ by the merger bound. The group deletion estimate applies before expanding a group into copies, and the number of allowed pairings stays bounded. This removal is done after excluding internal pairings. The sum over allowed pairings is invariant under permutations within a group, so averaging the tensor there may be undone without a multiplicity factor.

Expand the groups into individual copies, fixing a degree for each. The resulting graph pairs slots on different copies in different groups. In a connected component with at least three copies, some adjacent pair uses a nonempty proper subset of the legs of at least one member for their mutual edges. Contract that pair first. Its Hilbert norm is bounded by the proper-cut operator norm on that member times the Hilbert norm of the other, hence is $o(1)$. All remaining mergers have bounded cost. For two-copy components the degrees must match, and summing all matchings and degrees gives the star Gram. No isolated copy is possible since all degrees are positive. Thus limiting moments sum pairings of copies across groups weighted by $K$.

Singleton groups give Gaussian moments. For groups of $l_g$ copies of $A^{v_g}$, the limiting moments are the coefficients of $\prod_g t_g^{l_g}/l_g!$ in
$$
 \exp\!\left(\sum_{g<h} K_{v_g v_h}t_g t_h\right).
$$
This follows by expanding each edge exponential and counting labeled pairings. It is also the expectation of the product of $\exp(t_g Z_{v_g}-K_{v_gv_g}t_g^2/2)$ for $Z\sim N(0,K)$. Taking two groups, one group with singleton factors, and only singletons evaluates all three terms of the squared difference in (6), giving zero in the limit. This proof permits singular $K$ and requires small cuts only for the individual copies.

## 4. Polynomial construction and norm induction

First use polynomial functions with the prescribed positive output scales and tests (3). We construct polynomial surrogates. We will compare the Lipschitz iteration directly to these surrogates, so we require no stability assertion for unbounded polynomial dynamics.

Use script letters for tensors. Expand $f_j^h(\sigma_{j,h-1}z,\lambda_{ij})=\sum_l p_{ijl}^h\mathrm{He}_l(z)$, so the first two coefficients are $\mu_i,d_i$. Begin with scalar $\mathcal F^1_{ij}=f_j^1(\lambda_{ij})$. Put
$$
 \begin{aligned}
 \mathcal F^h_{ij}&=\sum_l p_{ijl}^h
     (\mathcal U^{h-1}_{ij}/\sigma_{j,h-1})^{\odot l} \quad(h>1),\\
 Y^h_{ak}&=\sum_i B_{ai}\mathcal F^h_{ik},&
 G^h_{aj\alpha}&=\sum_k c_{jk\alpha}Y^h_{ak},\\
 \mathcal U^h_{ij}&=\sum_{a,\alpha} B_{ai}e_{a\alpha}\odot G^h_{aj\alpha},&
 \widetilde X^h_{ij}&=I(\mathcal U^h_{ij}).
 \end{aligned} \tag{7}
$$
Use the power zero equal to 1. No projection $\Pi$ enters the tensor recursion. Degrees are bounded inductively by one plus the input polynomial degree times the preceding output degree, starting at one.

In the estimates $C$ denotes a finite constant that can change between displays. At each time the four claims below concern a fixed channel, uniformly over the finite channel set. Induct on time, using all four at the preceding time. We give the product estimates explicitly because symmetrizing two large factors alone would give no small operator bound.

**Claim 1. Bounded site norms and frequency energy.** The inputs and outputs have uniformly bounded star norms, and $\sum_{a,k}\|Y_{ak}\|_*^2+\sum_{a,j,\alpha}\|G_{aj\alpha}\|_*^2=O(m)$. The bounded product inequality gives the input bound from preceding outputs, including all powers and finite coefficients. At time one the finite types give it directly. Orthogonality of $B$ preserves total squared norm and the fixed coefficient map $c$ costs a constant. Place $e_{a\alpha}$ first before the final symmetrization. Its orthogonality across labels bounds the squared output norm by $C m^{-1}\sum_{a,\alpha}\|G_{aj\alpha}\|_*^2$. Every output has zero scalar part.

**Claim 2. Small synthesis.** Positive-degree inputs and all outputs have synthesis norm $o(\sqrt m)$. To synthesize a positive-degree product, expand into homogeneous factors before symmetrizing. Select one positive factor $A_i$ and collect the others, including bounded coefficients, into $C_i$. The map $x\mapsto\sum_i x_i A_i\otimes C_i$ factors through $\sum_i x_i e_i^{\rm site}\otimes C_i$ of norm at most $\sup_i\|C_i\|$ times $\|x\|$, followed by synthesis of $A$ on the site leg with identity on the other legs. The first positive factor comes from the preceding outputs. The assertion holds for any ordering, finite sum and averaged permutation. At time one there are no positive-degree inputs.

Multiplying the synthesis map by $B^\top$ on the right preserves its norm. Each positive-degree Fourier component therefore has norm $o(\sqrt m)$ uniformly, by testing a unit vector. Its scalar counterpart has that bound from (3) since the scalar of $\mathcal F$ is precisely $\mu$. Consequently
$$
 \max_{a,k}\|Y_{ak}\|_*+\max_{a,j,\alpha}\|G_{aj\alpha}\|_*=o(\sqrt m).
 \tag{8}
$$
For the output at site weights $x_i$, orthogonality in the first leg gives squared norm at most $C\sum_a|(Bx)_a|^2\sum_\alpha\|G_{aj\alpha}\|_*^2=o(m)\|x\|^2$. Symmetrization is contractive. The proof for positive products also applies to formal derivatives of the input polynomial with respect to its preceding tensor argument.

**Claim 3. Small proper cuts of every output.** In each homogeneous term put the new leg first and test the nonempty side $S$ away from it against an arbitrary unit tensor $x$. Either side of a cut yields the same operator norm by transposition. For a fixed site the squared contraction norm before symmetrizing is bounded by
$$
 \frac1m\sum_{a,\alpha}\|\langle G_{aj\alpha},x\rangle_S\|^2
 \le \frac C m\sum_{i,k}\|\langle\mathcal F_{ik},x\rangle_S\|^2.
 \tag{9}
$$
Here take the required degree in each tensor. The new leg gives orthogonality and exact flatness gives $1/m$. The inequality uses the fixed map $c$ and orthogonality of $B$ after contraction.

For each ordered product in the input, if $S$ splits a factor, the map from the tested legs to the remaining legs is, up to permutations, a tensor product of the individual flattenings. Its operator norm is the product of their operator norms, by singular value decomposition, even for a test tensor entangled across factors. A split factor has norm $o(1)$ by the preceding cut bound. Fully tested or untouched factors have bounded Hilbert norms. If $S$ consists only of whole positive factors, collect them in $A_i$ and the rest in $C_i$. The sum over $i$ is bounded by $\sup_i\|C_i\|^2\sum_i|\langle A_i,x\rangle|^2=o(m)$ by the product synthesis estimate and duality. These bounds survive the finite sums and permutations by the triangle inequality in the direct sum over sites. Thus (9) is $o(1)$ uniformly. The first output has only degree one and no proper cuts. Individual input products can have large proper cuts, which is why (9) uses the averaged estimate.

**Claim 4. Small slices.** The degree-one coefficient of the output at $(a,\alpha)$ is $B_{ai}(G_{aj\alpha})_0=o(1)$ uniformly by (8). For degrees at least two use the one-leg cut on a basis vector. Equation (4) and fixed $s$ give $\max_{i,j,a}s_a(\mathcal U_{ij})=o(1)$. Products inherit this estimate by the product rule and Claim 1, hence so do input Hermite powers. No small absolute slice bound on each unnormalized Fourier tensor is needed. The estimate for those tensors is next.

## 5. Differentiating through a reused frequency

We need more than a bound on the diagonal. We claim
$$
 \sum_{b',\beta}\max_{a,k}\|D_{b'\beta}Y^h_{ak}\|_*^2=o(m).
 \tag{10}
$$
This implies the corresponding bound for $G$ with maximum over $a,j,\alpha$ by its fixed linear definition. Use $b'$ for a frequency to distinguish it from the rate $b$. The first derivatives at time one vanish. At later times let $\partial\mathcal F^h_{ik}$ be the formal derivative of the first line of (7) with respect to $\mathcal U^{h-1}_{ik}$, including the scale divisor. Set
$$
 A^k_{ac}=\sum_i B_{ai}B_{ci}\partial\mathcal F^h_{ik}.
$$
The scalar part is $(B\operatorname{diag}(d)B^\top)_{ac}/\sigma_{k,h-1}$. Each positive part is $o(1)$ by Claim 2 times the weight norm $1/\sqrt m$. Thus $\eta_m=\max_{a\notin E_m,c,k}\|A^k_{ac}\|_*=o(1)$. Differentiate (7) before deletion to obtain exactly
$$
 D_{b'\beta}Y^h_{ak}
 =A^k_{ab'}\odot G^{h-1}_{b'k\beta}
 +\sum_{c,\alpha} A^k_{ac}\odot e_{c\alpha}
                   \odot D_{b'\beta}G^{h-1}_{ck\alpha}.
$$
For $a\notin E_m$ put the displayed new leg first in the sum. The squared norm of the right side is at most
$$
 C\eta_m^2\left(\|G^{h-1}_{b'k\beta}\|_*^2+
    \sum_{c,\alpha}\|D_{b'\beta}G^{h-1}_{ck\alpha}\|_*^2\right).
$$
Indeed the ordered terms are orthogonal in that leg before symmetrization, and each remaining product has the bounded product estimate. Replace the maximum over channels by a sum. The parenthesis summed over $b',\beta,k$ is $O(m)$ by Claim 1 and (4). For the omitted output frequencies use directly
$$
 \sum_{b',\beta}\max_{a\in E_m,k}\|D_{b'\beta}Y^h_{ak}\|_*^2
 \le C\sum_{a\in E_m,k}\|Y^h_{ak}\|_*^2=o(m)
$$
by (8) and bounded cardinality, with zero contribution for the empty set. In particular this direct bound never propagates a large exceptional derivative through the recursion. The estimate for ordinary output frequencies already summed over every old frequency, including the exceptional ones. This proves (10) including the finite exceptional square.

**Deletion.** For each $\mathcal F^h,\mathcal U^h$ the sum over sites and channels of squared star deletion errors is $o(m)$. Start with scalar inputs. In each subsequent product internal collisions cost at most a constant times the preceding deletion errors in squared norm, by a telescoping expansion and bounded factors. Between distinct factors the collision bound in §2 and Claim 4 give $o(1)$ per site. Projection commutes with the frequency transform and coefficient map, so inherited squared errors for $Y,G$ total $o(m)$. In the output, before symmetrization, inherited errors are bounded at each site by $C m^{-1}\sum_{a,\alpha}\|(1-\Pi)G_{aj\alpha}\|_*^2$. Collisions with the new leg cost at most
$$
 \frac C m\sum_{a,\alpha,\beta}\|D_{a\beta}G_{aj\alpha}\|_*^2=o(1)
$$
by (10), since that leg fixes the frequency $a$. Both estimates use orthogonality in the new leg. Projection commutes with symmetrization, completing the induction.

## 6. Multiplying by the actual mark

Fix $a,j,h$ and abbreviate $G_\alpha=G^h_{aj\alpha}$. Split $\Pi G_\alpha$ into its part $G_\alpha^0$ avoiding $a$ and the part containing $a$ exactly once. With $H_{\alpha\beta}=D_{a\beta}\Pi G_\alpha$ the latter is exactly $\sum_\beta e_{a\beta}\odot H_{\alpha\beta}$, by counting the unique occurrence. The derivative factor counting the possible positions cancels the averaging in this insertion. Each $H_{\alpha\beta}$ avoids $a$ and is already projected. Hence
$$
 \begin{aligned}
 I(G_\alpha)&=I(G_\alpha^0)+\sum_\beta\phi_\beta(a) I(H_{\alpha\beta}),\\
 I(e_{a\alpha}\odot G_\alpha)&=\phi_\alpha(a)I(G_\alpha^0).
 \end{aligned}
$$
The second equality holds because insertion cannot rescue an internally repeated frequency. Subtract the summed second line from $\sum_\alpha\phi_\alpha(a)I(G_\alpha)$, which is exactly $\sum_k L_{a,jk} I(Y^h_{ak})$. The discrepancy is
$$
 \mathcal E_{aj}=\sum_{\alpha,\beta}\phi_\alpha(a)\phi_\beta(a) I(H_{\alpha\beta}).
$$
Condition on the mark at $a$. Independence across frequencies leaves every $I(H_{\alpha\beta})$ with its original second moment. Bounded basis functions and finite Cauchy–Schwarz give
$$
 \mathbb E|\mathcal E_{aj}|^2\le C\sum_{\alpha,\beta}\mathbb E|I(H_{\alpha\beta})|^2
 =C\sum_{\alpha,\beta}\|H_{\alpha\beta}\|_*^2
 \le C\sum_{\alpha,\beta}\|D_{a\beta}G_\alpha\|_*^2 .
$$
The equality uses orthonormality and independence in (5) on the *other* frequencies. The final inequality uses entrywise deletion before slicing. No centering, factorization or orthogonality of the products $\phi_\alpha(a)\phi_\beta(a)$ is used. By (10) and orthogonality of the inverse transform,
$$
 m^{-1}\mathbb E\|\widetilde X^h-M I(\mathcal F^h)\|_2^2=o(1).
 \tag{11}
$$
Here and below $I$ acts entrywise and the vector norm sums over all $mq$ coordinates.

## 7. Grams and empirical convergence

For the same channel $j$ and any times $h,u$, adjointness and the product rule give
$$
 \begin{aligned}
 \langle\mathcal U^h_{ij},\mathcal U^u_{ij}\rangle_*
 &= m^{-1}\sum_{a,\alpha}\langle G^h_{aj\alpha},G^u_{aj\alpha}\rangle_*+
      (B^\top R B)_{ii},\\
 R_{ac}&=\sum_{\alpha,\beta}
 \langle D_{c\beta}G^h_{aj\alpha},D_{a\alpha}G^u_{cj\beta}\rangle_* .
 \end{aligned} \tag{12}
$$
Here $R$ denotes a deterministic crossed Gram matrix. Differentiating the new leg gives the first term by $B_{ai}^2=1/m$. Differentiating the old tensor gives the second term after moving the other new leg across the inner product. By (1) and orthogonality the first term is exactly
$$
 \sum_k T_{jk}\,m^{-1}\sum_i\langle\mathcal F^h_{ik},\mathcal F^u_{ik}\rangle_* .
 \tag{13}
$$
This step avoids any need for within-site cross-channel covariances.

The absolute values of the crossed terms must be controlled before site averaging. By the triangle inequality in $a$, Cauchy–Schwarz in $i$, and orthogonality,
$$
 m^{-1}\sum_i|(B^\top R B)_{ii}|
 \le m^{-1}\sum_a\left(\sum_c R_{ac}^2\right)^{1/2}.
$$
Put $P_{ac}^2=\sum_{\alpha,\beta}\|D_{c\beta}G^h_{aj\alpha}\|_*^2$ and $Q_{ca}^2=\sum_{\alpha,\beta}\|D_{a\alpha}G^u_{cj\beta}\|_*^2$. Then $|R_{ac}|\le P_{ac} Q_{ca}$, and the last bound is at most
$$
 m^{-1}\left(\sum_{a,c}P_{ac}^2\right)^{1/2}
          \left(\sum_a\max_c Q_{ca}^2\right)^{1/2}=o(1)
$$
by (4), Claim 1 and (10). In particular control of the slices with $a=c$ alone would be insufficient.

Induct on the largest time to prove that the left side of (12) differs from $C_j^{hu}$ by $o(1)$ in average absolute value. For the first time (13) converges by type frequencies and $R=0$. Suppose the assertion holds through time $h-1$. Along any sequence of sites where earlier Gram and deletion errors vanish, §3 gives joint moment convergence for the earlier evaluations, and (6) applies to each divided by its prescribed scale. Thus
$$
 \frac1m\sum_{i,j}\mathbb E\big|I(\mathcal F^h_{ij})
     - f_j^h(\widetilde X^{h-1}_{ij},\lambda_{ij})\big|^2=o(1).
 \tag{14}
$$
Indeed the polynomial is a finite Hermite sum, types may be fixed on subsequences, and the errors are bounded uniformly by the moment bound and Claim 1. Specifically let $a_{mi}$ sum the earlier absolute Gram discrepancies and earlier output deletion norms at site $i$ in this channel. Its site average $b_m$ tends to zero, using Cauchy–Schwarz for the deletion norms. Remove sites with $a_{mi}>\sqrt{b_m}+1/m$. Their fraction is at most $\sqrt{b_m}$. On the rest the local squared error in (14) tends uniformly to zero. Otherwise a subsequence $m_l$ and sites $i_{m_l}$ with that error bounded below would have $a_{m_l i_{m_l}}\to0$ and, on a further subsequence, constant type. Applying (6) there contradicts the lower bound. The uniform moment estimate controls the removed contribution. At time one (14) is exact.

By (5) and the deletion bound, substituting the expectation of the product of the two input evaluations into (13) changes it by $o(1)$, by Cauchy–Schwarz. Equation (14) at both times and the earlier joint moment limits now give $\mathbb E V_k^h V_k^u$ for the limiting channel average, using the common type in each product. This proves the induction by (2). Equations (11) and (14) and bounded $\|M\|$ also give
$$
 m^{-1}\mathbb E\|\widetilde X^h-
 M f^h(\widetilde X^{h-1},\lambda)\|_2^2=o(1).
 \tag{15}
$$

For empirical concentration let $S_h$ synthesize the output tensors over sites in channel $j$. The cross-site Gram has
$\|S_h^*S_u\|_{\rm HS}^2\le\|S_h\|^2\|S_u\|_{\rm HS}^2=o(m^2)$
by Claims 1–2. Apply the preceding selection rule on $m^2$ ordered pairs, taking as error the two marginal sums of Gram discrepancies and deletion norms through the current time plus the sum of absolute cross-site Grams. Its average tends to zero by the one-site result and the displayed Frobenius bound divided in norm by $m$. Section 3 applied jointly yields two independent Gaussian trajectories along such pairs. The expectation of any empirical polynomial moment weighted by a type indicator converges by the one-site result. Its variance tends to zero since the averaged covariance over pairs vanishes, using uniform higher moments on the exceptional pairs. This proves convergence in probability of all the marked moments for the surrogate. The target is determined by these moments since the finite type and Gaussian joint law has a finite moment generating function near zero. Along any subsequence take a further subsequence with almost sure convergence of all countably many monomial moments. Bounded second moments give tightness and higher moments allow passage of every moment to weak limit points. Uniqueness gives weak convergence, and second moment convergence gives Wasserstein-2 convergence.

## 8. Lipschitz comparison, types and conditioning

Use the complete orthogonal Hermite basis of $L^2$ of a standard normal. At each time after the first and each channel truncate the standardized functions by type at degree $d\ge1$, using the original $\sigma$ to convert back to physical arguments. For positive $v_{jh}=\mathbb E(V_j^h)^2$ multiply the whole truncated input in that channel and time by
$\sqrt{v_{jh}/v_{jh,d}}$, where $v_{jh,d}$ is its unscaled second moment with the prescribed normal marginal and limiting types. For sufficiently large $d$ this is defined and tends to one. The two arrays in (3) are multiplied by that common factor. If $v_{jh}=0$, every positive-mass type has the zero function by continuity and full Gaussian support, or zero first input. Use its zero polynomial and retain ordinary truncations on zero-mass types. No division by a zero input moment occurs. The truncations preserve the two tested coefficients there too. Keep time one unchanged. A zero output scale lies outside the positive-scale hypothesis.

By induction (2) has exactly the original marginal variances for every such approximation. Its temporal covariances converge to the original ones. In each product replace the approximants by the true functions at the approximating Gaussian pair, using Cauchy–Schwarz and the fixed marginal approximation errors. For the true functions, converging covariance matrices give $L^2$ convergence of coupled Gaussian inputs via their positive square roots, including at singular limits. Lipschitz continuity and Cauchy–Schwarz give convergence of the product means. This proves the induction.

Run the true iteration and the degree-$d$ surrogates on common marks. Write $e_h=m^{-1/2}\|X^h-\widetilde X^h_d\|_2$. With $L$ the largest true Lipschitz constant and $p_d^h$ the rescaled polynomials, (15) gives at each fixed $d$
$$
 e_h\le L e_{h-1}
 +m^{-1/2}\|(f^h-p_d^h)(\widetilde X_d^{h-1},\lambda)\|_2+o_{\Pr}(1).
$$
The first input gives equality of the first outputs. The middle term squared tends in probability to the sum over channels of Gaussian-type squared approximation errors by empirical convergence and uniform integrability in probability from higher empirical moments. The sum tends to zero as $d\to\infty$. Finite iteration gives $\lim_{d\to\infty}\limsup_{m\to\infty}\Pr(\max_h e_h>\epsilon)=0$ for each $\epsilon>0$. Coupling trajectories by site and using the convergence of the Gaussian covariances proves §1.

Zero-mass types contribute nothing to limiting averages, by bounded moments at fixed truncation and the final comparison. Random types independent of the frequency marks may be conditioned on when the frequencies of the types and the tests converge in probability. From any subsequence extract one with almost sure convergence of these data and integrate the resulting conditional error probabilities by bounded convergence. A prescribed pattern of the bits at the constant frequency, when present, has fixed probability $b^{|A|}(1-b)^{q-|A|}>0$. Run with the functions for that pattern fixed throughout the unconditioned analysis. Divide the unconditional error probability by the pattern probability. This works for any fixed number of prescribed frequencies and avoids changing the centering $J$.

## 9. Interfaces to the two scalar uses

Here the local input denoted by $Y$ in the applications is the function $f$ of §1, distinct from the Fourier tensors of (7). These checks concern the iteration with independent base marks at its candidate rate. Padding, thinning and reserve repair in the threshold arguments are separate. In both uses take a fixed positive solution of the scalar equations for a specified pattern, including any fixed support weight perturbation. This checks the iteration conditional on those scalar data, without assuming convergence at growing depth.

Write $s$ for support membership, $\epsilon$ for the prescribed sign, $a_*$ for support weight (normally one). In channel $j$ suppress subscripts and put
$$
 \sigma=\theta D t,\quad w=\theta D^2/J,\quad c=u+v/w,\quad
 C=a_*s\epsilon+(1-s)\operatorname{clip}_1(tN+c),\quad
 g=C-u,\qquad Y=(Dg-X)/J,\quad X=\sigma N .
$$
Clipping projects onto $[-1,1]$. The input function is $Y$ of the preceding $X$, with $N=X/\sigma$. All local parameters take finitely many fixed values, $J,\theta,D,t$ are positive, and the functions are Lipschitz. Their first standardized coefficient is $\sigma$ times the expected physical derivative
$$
 \partial_X Y=J^{-1}\left(\mathbf1_{\{s=0,\ |tN+c|<1\}}/\theta-1\right).
$$
The derivative equation $(1-\rho)\mathbb E_{s=0}\Pr_N\{|tN+c|<1\}=\theta$ makes its limiting average zero. The conditional expectation here averages the shifts on the off-support types. Start with a fair independent auxiliary sign times $\sqrt{\mathbb E Y_j^2}$ in each channel. The variance equation $\sigma_j^2=\sum_kT_{jk}\mathbb E Y_k^2$ supplies the first and all subsequent scales. The initial signs can be included in the finite types, independently of the mask. Their mean test and limiting proportions follow by bounded concentration, and the tests for later functions ignore the auxiliary sign. In the checks below a normalized average of bounded independent terms, or of bounded values sampled without replacement at fixed positive density, has deviation probability at most $2\exp(-c m x^2)$ at tolerance $x$ by Hoeffding's inequalities. One may take $x=C\sqrt{\log m/m}$ for sufficiently large $C$ and union bound over $O(m^2)$ tests. Channel restriction in a uniform support on $mq$ slots is handled by weights zero off that channel, with $q$ fixed.

**Split, channels §3.** The base has a constant row, after column modulation by the first distinguished row where necessary. This preserves orthogonality and entry magnitudes. In each channel $u,v$ are constants. The mean of $Y$ over the normal is a linear combination of $1,s,s\epsilon$ with limiting average zero by $\mathbb E g=0$. The channels hypotheses give the nonconstant normalized coefficients of $s\epsilon$ tending uniformly to zero. They also give
$\max_{a,c}|(B\operatorname{diag}(s)B^\top)_{ac}-\rho\mathbf1_{a=c}|=o(1)$.
Testing against the constant row gives the required nonconstant coefficients of $s$. The derivative array is a linear combination of $1,s$ with limiting mean zero, so the displayed bound gives the full derivative test. For the split pair the modulated prescriptions have channel means $(\alpha\pm\beta)/\rho$ and the other coefficients vanish after normalization by orthogonality and concentration. The support and signed means determine proportions of the three relevant types (off support, positive, negative).

**Mixed, scalar specialization of unified §3.** Use the sign patterns of the bounded list $E_m$ of exceptional base rows to refine the types. The mean equation $g\perp E$ gives the normalized mean test on those rows since $X$ has mean zero. The other mean coefficients and the first coefficients outside the exceptional square are exactly the mean and Jacobian tests there, the latter multiplied by $\sigma$. There are no distinct slots in a scalar block. Section 5 covers the square itself. It would be unjustified to infer the unrestricted derivative test merely from zero average derivative. For example a term proportional to $fg$ in the derivative array can survive at the $(f,g)$ entry. This use needs the explicit finite-square estimate.

For the Paley example take the constant row and the two distinct finite sign rows $f,g$ of the normalized Paley base. This covers the single channel experiment and the two physical channels of the common matrix. Before the mask, fix typical signs with given conditional mean $(\alpha f+\beta g)/\rho$ in each channel. The pattern proportions are fixed by balance and orthogonality. Concentration for sign choices and then uniform support gives, for each type indicator, the required weighted averages up to $o(1)$ uniformly over the one-row and two-row tests. The deterministic expectations are functions of $(f,g)$, hence linear combinations of $1,f,g,fg$. A normalized average of any such monomial times a tested row outside the three, or times two distinct tested rows with at least one outside, is $O(m^{-1/2})$. Indeed cancel duplicate sign rows. At least one nonconstant factor survives. On the finite field of odd prime order $p=m-1$, outside at most four diagonal exceptions and the extra column the product is, up to a sign, the quadratic character of a product of $d$ distinct linear factors, $1\le d\le4$. We use the classical **Weil bound for multiplicative character sums** as an external input here. For a nontrivial quadratic character on this odd prime field extended by zero, and a squarefree polynomial $P$ of degree $d\ge1$, it gives $|\sum_x\chi(P(x))|\le(d-1)\sqrt p$. All roots here are distinct, so the polynomial cannot be a constant times a square. The exceptional entries change the sum by $O(1)$. Equal tested rows give the average derivative exactly. This checks all required tests, including all statuses of the finitely many exceptional rows by §8. The construction can fix both coupled prescriptions at once by summable sign-choice bounds. Uniform support tests then hold in probability. No assertion about general vector blocks is used.
