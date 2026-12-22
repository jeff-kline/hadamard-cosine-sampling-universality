# 4. A direct spectral estimate for the two-mask problem

This is a specialized proof of a known input. Credit Jiang for the exactly flat restriction theorem, Jiang and Xu for the chain decomposition and matching method, and Kline's strong-freeness paper for related unrestricted contractions. Here a cumulant expansion for two **independent** selectors makes all vertex labels unrestricted. We prove only the needed upper bound. No convergence in a free product is invoked.

## Statement

Let H be real orthogonal with $|H_{ai}|\le K/\sqrt n$ for fixed K. Take independent diagonal selectors E and F with independent Bernoulli entries of respective means $p,q$ in $(0,1)$, $p+q<1$. Then, for each $\epsilon>0$ and $L>0$,
$$
 \Pr\{\|EHF\|^2>r_++\epsilon\}=O_{\epsilon,L}(n^{-L}),\qquad
 r_+=\big(\sqrt{p(1-q)}+\sqrt{q(1-p)}\big)^2<1.
 \tag{4.1}
$$
The estimate is uniform over rates in compact subsets of the indicated domain. Constants can depend on K. For the repair argument use $E=I-R,F=S,p=1-b,q=\rho$. In particular $1-r_+=(\sqrt{b(1-\rho)}-\sqrt{(1-b)\rho})^2$.

## Reduction to one trace

Write $G=HFH^\top$,
$$
 A=(E-pI)/\sqrt{p(1-p)},\qquad B=(G-qI)/\sqrt{q(1-q)}.
$$
For even $k=O(\log n)$ tending to infinity we show
$$
 |\mathbb E\operatorname{Tr}((AB)^k)|\le (Ck)^C. \tag{4.2}
$$
Here and throughout this chapter the trace is unnormalized and applied to the matrix power.

To see the implication, diagonalize EGE on the range of E. For a unit eigenvector x with eigenvalue $0<\lambda<1$, pair it with $(Gx-\lambda x)/\sqrt{\lambda(1-\lambda)}$. These pairs are orthonormal and span invariant planes on which E is diagonal $(1,0)$ and G has diagonal $(\lambda,1-\lambda)$ and positive off-diagonal $\sqrt{\lambda(1-\lambda)}$. The remaining space splits into common eigenspaces by the zero and unit eigenvalues and the orthogonal complement. On each plane AB has determinant one and trace
$$
 (\lambda-p-q+2pq)/\sqrt{p(1-p)q(1-q)} .
$$
This is 2 at $r_+$. Real eigenvalues give nonnegative trace of an even power. A complex pair contributes at least −2. On a common range AB has eigenvalue $\sqrt{(1-p)(1-q)/(pq)}>1$. Thus $n+\operatorname{Tr}((AB)^k)\ge0$ always, and on the bad event it is at least $(1+c)^k$ for fixed $c>0$, uniformly on compact rate sets. The good event concerns only the upper tail. Taking a sufficiently large fixed multiple of $\log n$ rounded to an even integer in (4.2) gives (4.1) by Markov. If the target exceeds one the bad event is empty.

## Unrestricted walks

Expand the trace in the two bases. A term is a closed alternating walk
$$
 a_1,i_1,a_2,i_2,\ldots,a_k,i_k,a_1 ,
$$
with a factor H for each step and one standardized selector for each of the $2k$ visits. For each color separately expand the expected selector product by cumulants. A partition block forces equality of its labels internally. **Different blocks can have equal labels.** This follows by taking the coefficient of the product of distinct formal variables in the exponential of the log moment generating function. The log is additive over independent input coordinates, so a mixed cumulant is zero unless all labels in its block coincide. A singleton vanishes and a pair costs exactly one. For order $d\ge3$ the absolute cumulant is at most $(Cd)^{Cd}$ by expanding $\log(1+z)$ through order d, using the bounded moments of standardized Bernoulli entries on compact rate sets. This also follows from the partition formula with coefficients $(j-1)!$ for j blocks.

Each pair of color partitions specifies one connected bipartite walk up to naming its vertices. There are v blocks, each a vertex of degree twice its number of visits, counting edge multiplicities. Thus the minimum degree is four. Put $s=k-v\ge0$. The sum of degrees minus four per vertex is $4s$. Vertices of degree above four have total degree at most $12s$, as their degrees are even and at least six. The total cumulant cost is at most $(Ck)^{Cs}$. Write $h_{ai}=\sqrt n H_{ai}$. The sum over labels for this partition, before cumulants, equals
$$
 n^{-s}\,\mathbb E_{\rm labels}\prod_{\rm steps} h_{ai}
 \tag{4.3}
$$
for independent uniform labels on the vertices. This normalization uses $2k$ steps, including both traversals of every doubled edge.

## Counting and estimating the walks

Let t count edges of multiplicity exactly one in the underlying simple graph. Mark the high-degree vertices and both endpoints of each edge of multiplicity different from two. The total degree of all marked vertices is $O(s+t+1)$. Indeed a degree-four vertex incident to a triple is incident to a single, and a degree-four vertex incident to a quadruple is adjacent to a high-degree vertex unless the whole graph consists of this one edge. If nothing was marked, mark the initial vertex. Every unmarked vertex now has two distinct neighbors, each joined by a doubled edge. Collapse maximal paths through unmarked vertices to chains between marked vertices, allowing return to the same marked vertex. Retain single, triple and higher edges individually with their multiplicities. The number of chains and total multiplicity of the retained edges are $O(s+t+1)$.

Here are two details of the count.

* There are at most $(Ck)^{C(s+t+1)}$ descriptions of the marked graph with chain lengths and multiplicities. Label the marked vertices canonically, specify colors, list endpoints of every chain and retained edge, and specify lengths or multiplicities. Internal vertices are named by their chain and position, and their colors are forced. These are lists of $O(s+t+1)$ integers of size $O(k)$.
* A walk at an internal vertex of a chain either passes through on both visits or reverses on both visits, since each neighboring edge is used twice in total. There cannot be two reversal vertices on one chain, since all traversals strictly between the cuts would then form a separate closed tour, including when the cuts are adjacent. The part outside contains a marked vertex. Thus one optional cut index specifies all interior movement. Rotate the starting time to a marked visit. List the departing edge or chain port at each marked visit in cyclic order, then record the original starting offset. Port choices distinguish the ends of a returning chain. These additional $O(s+t+1)$ integers determine the sequence of visited vertices and hence its two partitions. There is no extra factor for permuting identical parallel steps. This includes a doubled cycle with one artificial mark.

It remains to bound (4.3) without a factor exponential in k. First average the internal labels of each chain. A doubled step contributes $h_{ai}^2$ and the matrix of these values divided by n is doubly stochastic with entries at most $K^2/n$. A chain of any positive length gives n times an entry of a product of such stochastic matrices or their transposes. This is at most $K^2$, also when its endpoints coincide. Hence only $C_K^{C(s+t+1)}$ bounded factors remain.

Among the t single edges discard those touching a high-degree vertex, at most $12s$. Select an induced matching among the remaining candidates in the **compressed graph**, including adjacency via the chains. Every candidate endpoint still has at most four incident ports. After choosing one single edge, delete candidates meeting either endpoint or any neighbor of the endpoints. At most ten vertices are involved, each incident to at most four candidates, including when a neighbor has high degree (then it has no candidates). This gives at least $(t-12s)_+/40$ selected edges. There is a minor point about parallel compressed edges: a chain joining the two endpoints of a selected single edge would couple their labels. To cover this possibility, **split every chain of length at least two at one internal vertex**, keeping that vertex as a mark, before selecting the matching. No new candidate is created. The degree bound still holds and a single edge had multiplicity exactly one in the original graph. Equivalently average the two shorter chains separately while holding this extra label fixed.

Condition on all labels except the matched endpoints. The factors at a pair now have the form $f(a)h_{ai}g(i)$, all other interactions being unary or constant, and pairs decouple. With uniform labels the operator norm of the kernel h is $1/\sqrt n$ because the matrix acting on functions is $H/\sqrt n$. Thus
$$
 \left|n^{-2}\sum_{a,i} f(a)h_{ai}g(i)\right|
 \le n^{-1/2}\|f\|_\infty\|g\|_\infty .
$$
Products of all the sup bounds cost at most $C_K^{C(s+t+1)}$. This step would generally fail if distinct vertex labels were required.

Combining the estimates gives
$$
 |\mathbb E\operatorname{Tr}((AB)^k)|
 \le \sum_{s,t\ge0,\ s\le k,\ t\le2k}
 (Ck)^{C(s+t+1)} n^{-s-(t-12s)_+/80}.
$$
The exponent saved is at least $(s+t)/100$, by considering $t\le12s$ and its complement. At $k=O(\log n)$ a geometric sum proves (4.2).

## Transfers

For independent uniform fixed sizes use the Bernoulli laws at the exact size ratios and condition on both counts. Stirling costs $O(n)$ in probability, absorbed by choosing L larger. Prescribing the inclusion or omission of one row costs a bounded factor for an interior rate. No conditional independence between the prescribed row and the spectrum is required. More generally the same proof gives (4.1) for independent selectors with one mask of fixed size.

This argument uses independence between the two original selectors. It supplies no estimate for a support chosen after inspecting the sampled rows.
