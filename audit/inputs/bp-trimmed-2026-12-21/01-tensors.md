# 1. Tensor evaluation with a single family of row variables

This chapter and the next prove the probabilistic engine. We first fix **all** site marks. This removes the need to treat a support bit as both a tensor label and the local nonlinear input. We pay for this change by a uniform estimate on the first coefficients, proved in Chapter 3. Only the row variables are random here.

## Tensors and evaluation

For $0\le d\le D$ use symmetric real tensors on $(\mathbb R^n)^{\otimes d}$ with Hilbert norm on ordered slots. Degree zero is scalar. Write
$$
 \langle A,B\rangle_*=\sum_d d!\langle A_d,B_d\rangle,\quad
 A\odot B=\operatorname{Sym}(A\otimes B)
$$
with convolution in degrees and symmetrization by averaging. D is always fixed and may increase between operations. All product norm bounds lose only constants depending on the finitely many degrees. Let $\mathcal P$ erase entries with repeated labels within a tensor. For independent centered variance-one variables $\xi_a$ of a fixed bounded law set
$$
 I(A)=\sum_d\sum_{a_1,\ldots,a_d\ \mathrm{distinct}}
             A_d(a_1,\ldots,a_d)\prod_j\xi_{a_j}.
$$
Then $\mathbb E I(A)I(B)=\langle\mathcal P A,\mathcal P B\rangle_*$. Indeed each ordered tuple matches all $d!$ orders of precisely the same set. The derivative $D_a$ of a degree d tensor takes d times the slice fixing one slot to a, in degree $d-1$. It is a derivation for $\odot$, is adjoint to $e_a\odot$, and satisfies $\sum_a\|D_a A\|_*^2=\sum_d d\,d!\|A_d\|^2$.

A proper cut of a homogeneous tensor uses two nonempty complementary groups of slots as the two indices of a matrix. For a bounded finite list of tensors $T^j$ assume:

* star norms bounded, no degree zero, and $\|(1-\mathcal P)T^j\|_*=o(1)$;
* degree-one coefficients and all proper cut operator norms tend uniformly to zero;
* $\langle T^j,T^k\rangle_*\to\delta_{jk}$.

The list and the degrees stay bounded as n grows. These conditions imply that all individual one-slot slices have norm $o(1)$. In particular they continue to hold after diagonal deletion, since changing a tensor by o(1) in Hilbert norm changes any cut by o(1).

**Evaluation lemma.** The $I(T^j)$ tend jointly in moments to independent standard normals. For every fixed multi-index p,
$$
 \left\| I\left(\bigodot_j(T^j)^{\odot p_j}\right)
       -\prod_j\mathrm{He}_{p_j}(I(T^j))\right\|_{L^2}=o(1). \tag{1.1}
$$
Here $\exp(tx-t^2/2)=\sum_{d\ge0}\mathrm{He}_d(x)t^d/d!$. More generally no orthogonality assumption is needed for the first conclusion with the limiting Gram in place of identity.

## Proof, including the product comparison

**Deletion.** Consider a fixed group of copies in one evaluation. Replace each copy by its own projection, which changes the product by o(1) in star norm. The entries erased for a collision between a specified slot in A and a specified slot in B have squared norm in their unsymmetrized product bounded by
$$
 \sum_a\|\operatorname{slice}_a A\|^2\|\operatorname{slice}_a B\|^2
 \le \max_a\|\operatorname{slice}_a A\|^2\,\|B\|^2.
$$
Multiply by bounded squared norms for the other factors. For an ordered product $C=\bigotimes_{u=1}^r A^u$ of homogeneous components, partition the bad entries by the first colliding slot pair in lexicographic order. Pairs internal to factor $u$ cost at most $\|(1-\mathcal P)A^u\|^2\prod_{v\ne u}\|A^v\|^2$ altogether. For a pair across $u,v$, the displayed estimate costs at most the largest squared one-slot slice of $A^u$ times $\prod_{w\ne u}\|A^w\|^2$. There are at most $\binom D2$ pairs at total degree $D$. Deletion commutes with every slot permutation. Averaging the permutations cannot increase the discarded Hilbert norm. Summing over the finitely many degree choices and restoring factorial weights therefore costs at most a fixed multiple of the sum of individual deletion norms and maximum slice sizes in norm.

In an ordered product, slicing a specified leg slices just its containing factor. The norm is that slice norm times the remaining norms. This bound survives permuting the legs and averaging. Equivalently $D_a(\bigodot_u A^u)=\sum_u D_aA^u\odot\bigodot_{v\ne u}A^v$. Thus each group has small maximum slice and bounded total squared slice mass by the derivative identity. Projecting the group only erases entries in each slice. No small-cut estimate for an entire product is needed.

**Replacement.** For any multilinear polynomial F of degree at most D in independent variables each having the bounded input law or the standard normal law, $\|F\|_{L^u}\le C_{D,u}\|F\|_{L^2}$ for fixed finite u. For even $u\ge2$ choose $C_u\ge1$ so that
$\mathbb E|a+Xb|^u\le(a^2+C_u b^2)^{u/2}$ for either law. Scaling to $a=1$, the ratio $(\|1+Xb\|_u^2-1)/b^2$ is bounded near zero by centering and the binomial formula and at infinity by the triangle inequality. The case $a=0$ is immediate. Condition on all but one input and take the $L^{u/2}$ triangle inequality. Induction bounds the squared norm by the sum of squared multilinear coefficients with weights $C_u^{\rm degree}$. This proves the claim, also for smaller exponents.

Take any fixed linear combination of evaluations of groups and single copies. At the label a write it as $F_a+\xi_a G_a$. The squared $L^2$ norm of $G_a$ counts the squared multilinear coefficients using a, independently of which variables have already been replaced. It is bounded by a fixed constant times the sum of the squared slices at a. Its maximum tends to zero, and the sum over a is bounded by D times the squared norm of the original polynomial. In each ordinary moment, replacing one input by an independent normal cancels the terms of order zero, one and two in that input. For an integer moment $p\ge3$ and $k\ge3$ copies of the changed variable, independence factors out the bounded $k$th moment of that variable. Hölder with exponents $p/(p-k)$ and $p/k$ bounds the remaining expectation in absolute value by $\|F_a\|_p^{p-k}\|G_a\|_p^k\le C_p\|G_a\|_2^k$, omitting the first factor if $k=p$. This is at most $C'_p\|G_a\|_2^3$ by uniform boundedness. Summing costs o(1). Mixed moments follow by taking coefficients of the polynomial in the combination parameters, equivalently interpolating at finitely many fixed points.

**Pairing.** With Gaussian labels a product of evaluations has one group per evaluation. Wick's formula follows by differentiating the Gaussian exponential moment. Internal pairs within a group vanish because that group's labels are distinct. First discard these pairings, then remove the coefficient projections in each surviving contraction. This costs o(1) by the deletion estimate. Indeed a contraction without self-edges is bounded by the product of Hilbert norms: merge two adjacent tensors by contracting all their shared legs at once, apply matrix Cauchy–Schwarz in Hilbert norm and repeat. More explicitly, at fixed degrees denote the allowed contraction by $K$ and the ordered group tensors by $C_1,\dots,C_r$. The difference of its projected and unprojected values is the sum over $j$ of
$$
 K(\mathcal PC_1,\ldots,\mathcal PC_{j-1},(\mathcal P-I)C_j,C_{j+1},\ldots,C_r).
$$
Its absolute value is at most $\sum_j\|(\mathcal P-I)C_j\|\prod_{l\ne j}\|C_l\|$. There are boundedly many contractions. This order of operations never restores an internal pairing.

Expand each group into its individual copies. Permuting slots within a group permutes the full set of allowed pairings, so the symmetrization average introduces no multiplier. In the resulting pairing graph on copies, a component with at least three vertices has adjacent copies with their shared slots exhausting at most one copy. Merge on those slots first. The proper cut of the partially used copy has operator norm o(1), so the merged Hilbert norm is o(1). Finish with the preceding bound. A surviving two-copy component in degree d has $d!$ matchings. Summing over d gives the star inner product. There are no isolated positive-degree copies. Consequently joint moments are the Gaussian pairing moments with pairings internal to the same evaluation prohibited. This proves the first assertion by taking singleton groups.

For (1.1) the mixed moments of groups are precisely those of products of multivariate Hermites. To see the combinatorics, give each group g a vector of indeterminates $t_g$. For independent standard normals Z,
$$
 \mathbb E\prod_g \exp(t_g\cdot Z-\|t_g\|^2/2)
   =\exp\!\left(\sum_{g<h}t_g\cdot t_h\right).
$$
Taking the specified derivatives at zero counts exactly the allowed copy pairs, with the covariance of each pair given by its limiting Gram. Apply the resulting joint moment identity to the three terms of the squared difference in (1.1), using singleton groups for the ordinary polynomial on the right. Their combination tends to zero.

**Relation to the marked formula.** If a finite set of independent, bounded standardized labels is retained as genuine random inputs, delete terms using these labels in all copies first. This costs o(1) by the slice bound and the multilinear moment inequality. Adjoining distinct such labels to the group then multiplies its evaluation by the corresponding product, exactly. Restoring the removed terms in the ordinary polynomial costs o(1) by Hölder. This proves the marked variant as well. The proof below avoids even that replacement by conditioning on the sites.
