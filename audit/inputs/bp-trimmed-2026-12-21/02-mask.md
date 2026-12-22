# 2. Reusing one mask

Let $U$ be real orthogonal, $B_{ai}=U_{ai}^2$, $J_n=\mathbf1\mathbf1^\top/n$, and assume for fixed $K,L$
$$
 \max_{ai}|U_{ai}|\le K/\sqrt n,\qquad
 \|B-J_n\|_{\rm op}\le L/\sqrt n . \tag{S}
$$
Column sign changes preserve both bounds. Real normalized Hadamard matrices have $K=1,L=0$. The orthonormal DCT-II has $K=\sqrt2,L=1$ by [Chapter 11](11-variance.md). The second bound enters only the leading Gram below. Let
$M=U^\top\operatorname{diag}(\xi_a)U$ for independent standardized copies of a bounded random variable. Fix a finite set of site types with deterministic placements $m_i$ whose proportions converge to a probability law μ. All randomness in the following lemma is in **one** vector ξ.

## Orthogonal query lemma

Let $Z_1,\ldots,Z_k$ be independent standard normals independent of $m\sim\mu$. Let $q_j=q_j(Z_{<j},m)$ be fixed polynomials per type, orthonormal in joint $L^2$, and orthogonal to every $Z_l$. Products and expectations of symbols use one shared type variable and the same independent Gaussian sequence. The variables $\xi_a$ are independent, centered, of variance one and of a fixed bounded law. Put
$$
 a_i^j=E_Z q_j(Z_{<j},m_i),\qquad d_i^{jl}=E_Z[Z_l q_j(Z_{<j},m_i)]\quad(l<j).
$$
Assume
$$
 \epsilon_n=n^{-1/2}
 +\max_j\|Ua^j\|_\infty/\sqrt n
 +\max_{l<j}\|U\operatorname{diag}(d^{jl})U^\top\|_{\max}\longrightarrow0. \tag{2.1}
$$
Here max on a matrix is its largest absolute entry. Empty maxima are zero. Then there exist surrogate vectors $z^j$ whose joint empirical law with the types converges in probability in moments to $(Z_1,\ldots,Z_k,m)$, and
$$
 E\|z^j-M q_j(z^{<j},m)\|^2/n\to0. \tag{2.2}
$$
In particular the polynomial is evaluated **on the surrogates**. No iteration of unbounded polynomials on small uncontrolled errors is claimed.

## Formal construction and quantitative bounds

Use the factorial norm, evaluation I, deletion $\mathcal P$ and symmetric products of Chapter 1. Expand each $q_j$ in multivariate probabilists' Hermites per type. Form $F_i^j$ by replacing each product $\prod_l\mathrm{He}_{p_l}$ by $\bigodot_l(T_i^l)^{\odot p_l}$. Set
$$
 Y_a^j=\sum_i U_{ai}F_i^j,\qquad
 T_i^j=\sum_a U_{ai} e_a\odot Y_a^j,\qquad z_i^j=I(T_i^j).
$$
Keep **all** slots until evaluation. The operations are finite, all degrees bounded for the fixed list. Constants below may depend on the fixed list, its type coefficients, the row law and $K,L$. Write $\epsilon=\epsilon_n$. The following are deterministic estimates:
$$
\begin{aligned}
 &\sup_i(\|T_i^j\|_*+\|F_i^j\|_*)\le C,\quad
 \sum_a\|Y_a^j\|_*^2\le C n,\quad
 \max_a\|Y_a^j\|_*\le C\sqrt n\,\epsilon,\\
 &\sup_{\|x\|=1}\|\sum_i x_i T_i^j\|_*\le C\sqrt n\,\epsilon,\\
 &\text{all proper cuts and degree-one coefficients of }T_i^j
       \text{ have size at most }C\epsilon,\\
 &\sum_b\max_a\|D_bY_a^j\|_*^2\le C n\epsilon^2. \tag{2.3}
\end{aligned}
$$
Only the deterministic bounds are quantitative here. No uniform rate for the Lipschitz class is claimed.

For the first three lines argue by induction. The synthesis norm of a family $C_i$ is the norm of $x\mapsto\sum_i x_i C_i$. A product at site i of previously constructed homogeneous components with at least one positive degree has synthesis norm $O(\sqrt n\,\epsilon)$. Before symmetrization factor the map through $\sum_i x_i e_i^{\rm site}\otimes G_i$ for the bounded remaining factors and apply the synthesis operator of the selected positive factor to the site leg. Bounded type-dependent multipliers do not affect the estimate. Thus the positive degrees of F have this bound, and the scalar component is exactly $a_i^j$. Applying U proves the maximum bound on Y, using (2.1) for the scalar component. Orthogonality gives the total energy. In T, place $e_a$ in a designated first slot before symmetrizing. Before symmetrization the squared norm in each degree is at most $C\sum_a U_{ai}^2\|Y_a^j\|_*^2\le CK^2 n^{-1}\sum_a\|Y_a^j\|_*^2$. To synthesize, first apply U to x and then adjoin the mutually orthogonal labels. This gives the claimed synthesis bound. Each degree-one coefficient is bounded by $K\max_a\|Y_a^j\|_*/\sqrt n\le CK\epsilon$.

For any proper cut test the nonempty group J away from the new slot against a unit tensor y. Before symmetrization, the squared output norm in the corresponding homogeneous degree is
$$
 \sum_a U_{ai}^2\|\langle Y_a^j,y\rangle_J\|^2
 \le (K^2/n)\sum_{i'}\|\langle F_{i'}^j,y\rangle_J\|^2.
$$
If J splits a factor, its proper cut bound times the other bounded norms gives $O(\epsilon)$ in norm, since the product cut before permutations is a tensor product of operators. Otherwise J comprises whole factors, whose synthesis bound by duality gives a sum of squares $O(n\epsilon^2)$, with remaining factors bounded. Finitely many terms and permutations suffice. This includes the start with $F_i^1$ scalar, so $T_i^1$ is linear. All individual slices of T are therefore $O(\epsilon)$.

## The reused-label estimate

For each earlier l let $G_i^{jl}$ be the formal derivative of $F_i^j$ in the tensor argument $T_i^l$. Its scalar component is exactly $d_i^{jl}$, and its positive degrees satisfy the synthesis estimate. Therefore
$$
 B_{ac}^{jl}=\sum_i U_{ai}U_{ci}G_i^{jl},\qquad
 \|B_{ac}^{jl}\|_*\le C\epsilon
$$
by (2.1) on the scalar part and synthesis on the positive degrees, since $\sum_i U_{ai}^2U_{ci}^2\le K^2/n$. The formal chain rule gives
$$
 D_bY_a^j=\sum_{l<j}\left(
 B_{ab}^{jl}\odot Y_b^l+
 \sum_c B_{ac}^{jl}\odot e_c\odot D_bY_c^l\right).
$$
In the sum over c, place $e_c$ first, even if the other factors already contain c. The unsymmetrized terms are orthogonal in that slot. The squared norm after symmetrizing is at most $C\epsilon^2\sum_c\|D_bY_c^l\|_*^2$. The first term costs $C\epsilon^2\|Y_b^l\|_*^2$. The bounds are uniform in a **before** summing over b. The derivative energy identity of Chapter 1 and total energy prove the last line of (2.3), without recursively taking maxima or treating any occurrence of ξ as fresh.

## Collision and exchange errors

For each j,
$$
 n^{-1}\sum_i\{\|(1-\mathcal P)F_i^j\|_*^2+
                     \|(1-\mathcal P)T_i^j\|_*^2\}\le C\epsilon^2. \tag{2.4}
$$
Start with scalar $F^1$. Write $\Delta A=(1-\mathcal P)A$. In a term of $F_i^j$ first choose homogeneous degrees. Internal collisions within any old copy cost at most its squared deletion error times a bounded product of the other squared norms. Each specified cross-copy slot pair costs $O(\epsilon^2)$ by the one-slot bound and the Chapter 1 collision inequality. Summing over pairs, symmetrizing and summing the finitely many terms gives
$$
 \|\Delta F_i^j\|_*^2\le C\left(\epsilon^2+\sum_{l<j}\|\Delta T_i^l\|_*^2\right).
$$
Averaging uses the induction hypothesis. Deletion acts on tensor indices, so Parseval gives $\sum_a\|\Delta Y_a^j\|_*^2=\sum_i\|\Delta F_i^j\|_*^2$. In $e_a\otimes Y_a^j$ the bad entries either inherit an internal collision or have an old leg equal to $a$. Their total squared norm is bounded, with fixed degree factors, by $C(\|\Delta Y_a^j\|_*^2+\|D_aY_a^j\|_*^2)$. These pieces for different $a$ are orthogonal in the first leg before symmetrization. Consequently
$$
 \frac1n\sum_i\|\Delta T_i^j\|_*^2\le
 \frac Cn\sum_a\left(\|\Delta Y_a^j\|_*^2+\|D_aY_a^j\|_*^2\right)
$$
since $\sum_i U_{ai}^2=1$. The inherited bound and the last line of (2.3) finish the induction.

For any times j,l, the adjoint identity gives exactly
$$
 \langle T_i^j,T_i^l\rangle_*=
 \sum_a B_{ai}\langle Y_a^j,Y_a^l\rangle_*+
 \sum_{a,b} U_{ai} U_{bi} E_{ab},\qquad
 E_{ab}=\langle D_bY_a^j,D_aY_b^l\rangle_* . \tag{2.5}
$$
**Leading term.** Write $y_a=\langle Y_a^j,Y_a^l\rangle_*$. Its average equals $\bar y=n^{-1}\sum_k\langle F_k^j,F_k^l\rangle_*$ by orthogonality. The deterministic energy and maximum in (2.3) give
$$
 \|y\|_2\le\max_a\|Y_a^j\|_* \left(\sum_a\|Y_a^l\|_*^2\right)^{1/2}
 \le C n\epsilon.
$$
Thus for $\|x\|_{p,n}=n^{-1/p}\|x\|_p$,
$$
 \|B^\top y-\bar y\mathbf1\|_{1,n}
 \le \|B^\top y-\bar y\mathbf1\|_{2,n}
 \le \frac{L}{n}\|y\|_2\le CL\epsilon. \tag{2.5a}
$$
This bound includes fixed type placements satisfying (2.1). For $L=0$ the leading term is constant exactly.

**Crossed term.** Its average **absolute** value is at most
$$
 n^{-1}\sum_a(\sum_b E_{ab}^2)^{1/2}
 \le n^{-1}
 (\sum_{ab}\|D_bY_a^j\|_*^2)^{1/2}
 (\sum_a\max_b\|D_aY_b^l\|_*^2)^{1/2}\le C\epsilon .
$$
The first inequality uses Cauchy–Schwarz over sites separately for each a and row orthogonality. This is where estimating only $D_aY_a$ would be insufficient. For two different sites the cross Gram has squared Frobenius norm at most $C n^2\epsilon^2$ even with its diagonal included, by one synthesis norm and one Hilbert–Schmidt norm. Thus a typical pair has negligible cross Grams.

## Identifying the law

**Selection lemma.** On finite sets $I_n$ with uniform measure let $e_{n,i}\ge0$ have average $a_n\to0$. If $|h_{n,i}|\le C$ and $h_{n,i_n}\to0$ along every subsequence of indices with $e_{n,i_n}\to0$, then $\operatorname{avg}_i|h_{n,i}|\to0$. Indeed outside $e_{n,i}\le\sqrt{a_n}+1/n$ the fraction is at most $\sqrt{a_n}$, and inside, any failure of uniform convergence would furnish a violating subsequence. Use sums of finitely many nonnegative errors, and pass to a constant type on a further subsequence if needed. The statement also applies to ordered pairs of sites, with both marginal errors and the absolute cross Grams added.

Induct on j. In the preceding list the same-site star Grams converge in average absolute error to identity. By (2.4) and Chapter 1 at a typical site, jointly in the old list,
$$
 n^{-1}\sum_i E| I(F_i^j)- q_j(z_i^{<j},m_i)|^2=o(1).
$$
For the first step this is exact. Apply the selection lemma to the sum of all previous absolute same-site Gram discrepancies and deletion norms. Its average vanishes by induction and (2.4). The local error is uniformly bounded by the Chapter 1 moment bound. Further, for $l\le j$, along every good sequence the isometry, deletion of the input tensors, (1.1) and joint moments give
$$
 \langle F_i^j,F_i^l\rangle_*=
 E_Z[q_j(Z,m_i)q_l(Z,m_i)]+o(1).
$$
Include the two input deletion norms in the selection errors. The discrepancy vanishes in average absolute value even for a list containing types of vanishing frequency. Taking the type average and using (2.5a) identifies the leading term with $E q_j q_l$ in average absolute error. Thus the enlarged Grams converge to identity in average absolute error. Chapter 1 now applies to the enlarged list and also to two typical sites jointly, whose limiting Gaussian coordinates are independent by the cross Gram bound. Testing by type and a polynomial then gives convergence of the expectation and vanishing variance of its empirical average. This closes the induction. In particular moment determinacy of a Gaussian with finite types gives weak convergence in probability (pass to almost sure subsequences of all moments), and higher moments permit continuous tests of polynomial growth.

Finally $\xi_a I(Y_a^j)-I(e_a\odot Y_a^j)$ is exactly $\xi_a$ times the terms of $I(Y_a^j)$ already using a. By the isometry and bounded multiplier its squared expectation is at most $C\|D_aY_a^j\|_*^2$. Apply orthogonality, (2.3) and the local input comparison above to obtain (2.2). In particular no high-moment bound on the **actual** iterates of an unbounded polynomial is used.
