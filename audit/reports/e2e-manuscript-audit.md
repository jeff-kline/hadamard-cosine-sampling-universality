# End-to-end manuscript audit: paper/main.tex · 21 December 2026

Target: paper/main.tex, sha256 d011c734aa7a113574a6c63065a90362577b7fa883eeaa875288b3c8bc6e301c. I checked the hash first and it matches. paper/main.pdf has sha256 6ff72dff…b157, which equals build/main.pdf and the value in AUDITED-DRAFT.sha256.
Source: audit/inputs/bp-trimmed-2026-12-21/, chapters 01–08, 11, 12 and 13, plus the README for the attribution paragraphs.

**Method.**
- This audit is read-only. It used no Python, no numerical experiments and no Git, and opened nothing under private/.
- I checked the priority-1 new text myself, line by line, and recomputed the arithmetic.
- Three parallel read-only passes compared statements and proofs with the source: §§3–6 against chapters 01–05, §§7–10 against 06, 07, 08 and 11, and §11 with Appendices A–B against 12 and 13. I re-verified every must-fix item from those passages by quoting both texts.
- Disclosure: the §§3–6 pass downloaded two cited preprints from GitHub (Jiang; Jiang–Xu) with curl, to check correction 7. That was its only network use.

## Per-claim table

Line numbers refer to main.tex. Printed numbers come from build/main.aux and the PDF. Equations are numbered globally (1)–(41), and (S) is tagged.

### Priority 1: new text

| ID | Claim (short) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| §A.9 (i) | $\max_{a,c}\lvert(B\diag(s)B^\top)_{ac}-\rho\one_{a=c}\rvert=o(1)$ w.h.p. | CONFIRMED | l.1304, 1307. The entry is $m^{-1}\sum_i(mB_{ai}B_{ci})s_i$ with $mB_{ai}B_{ci}=\pm1$ by exact flatness. Its mean is $\rho_m\one_{a=c}$ by orthogonality. The deviation is $2\exp(-cmx^2)$ for sampling without replacement (Hoeffding), with channel restriction by zero weights as in l.1300. At $x=C\sqrt{\log m/m}$ the union over $m^2$ pairs gives total failure $2m^{2-cC^2}\to0$, and $\rho_m\to\rho$. Modulation by $f$ leaves $B\diag(s)B^\top$ unchanged. The proof is complete. | no |
| §A.9 (ii) | $\max_{a\ne0}\lvert(B(s\epsilon))_a\rvert/\sqrt m=o(1)$ | CONFIRMED | l.1305, 1307. There are three steps. (1) The sign fluctuation $m^{-1}\sum\sqrt mB_{ai}(\epsilon_i-\E\epsilon_i)$ is $O(\sqrt{\log m/m})$ outside a probability $2m^{1-cC^2}$; this is summable, so it holds along the fixed prescription sequence of §11, l.995. (2) The mean term vanishes because $\E\epsilon_i$ is constant per channel in the modulated frame and $\sum_iB_{ai}=0$ for $a\ne0$. (3) The support fluctuation is a centered sampling-without-replacement average, and its centering is $\rho_m\cdot$(1)+(2). This also holds for the old constant row, which is non-constant after modulation. Deducing the $s$-coefficients from (i) at the constant row ($(B\diag(s)B^\top)_{a0}=(Bs)_a/\sqrt m$), and the full derivative test from (i) because $d=\alpha_0+\alpha_1s$, is correct. Only the §9 Hoeffding paragraph and the §11 construction are used. No flag is needed. | no |
| §A.9 notation | $c=u+v/w$ and $C=$ clipped value in the same subsection as the frequency index $c$ in (i) and the constant $C$ in $x=C\sqrt{\log m/m}$ | IMPRECISE | l.1293–1294 against l.1300 and l.1304. This is inherited from source 12 §9. | no |
| §A.9 mixed heading | "Mixed interface" replaces the source's "scalar specialization of unified §3" | CONFIRMED | l.1309. The mean and Jacobian tests outside $E_m\times E_m$ are verified in the Paley paragraph, l.1311 (Weil bound), and the square itself by §A.5. Nothing external is left. | no |
| Lem 3.1 (i) | Merging along all shared legs creates no self-edge; norm ≤ product | CONFIRMED | l.165, 171. Each surviving leg was paired with a third tensor. $\|X^\top Y\|_{HS}\le\|X\|_{op}\|Y\|_{HS}$. Iterating within a component ends in a leg-free scalar. | no |
| Lem 3.1 (ii) | A component with ≥3 vertices has a proper-cut merge | CONFIRMED | l.166, 173. The negation is correct: if every adjacent pair exhausted both members, a vertex and its neighbour would form a two-vertex component. | no |
| Lem 3.1, scope | Legs "indexed by $[n]$" | IMPRECISE | l.163. In §A.3 (l.1141, 1147) the labels lie in $[m]\times[\lvert\Phi\rvert]$. The proof does not depend on the index set. Suggest "indexed by a finite set". | no |
| §3.2 (a1),(a2) | Collisions in $F_i^j$ | CONFIRMED | l.281–290. These match source 02 "Collision and exchange errors". The (a2) bound uses (5) and the $O(\epsilon)$ slices of $T$ (l.263). | no |
| §3.2 (b) | Parseval for $\Delta Y$ | CONFIRMED | l.291. | no |
| §3.2 (c1),(c2) | Inherited collision; collision with new label, bound $(d+1)\|D_aY^j_{a,d}\|_*^2$ | CONFIRMED | l.292–297. The cases are disjoint and exhaustive. The factor is $(d+1)!\,d\,\|\mathrm{sl}\|^2=(d+1)\cdot(d-1)!\,d^2\|\mathrm{sl}\|^2$, so $d+1$ is right. | no |
| §3.2 (d) | Orthogonality in first leg closes (9) | CONFIRMED | l.298–302. This uses $\sum_iU_{ai}^2=1$, (b), (a) with the induction hypothesis, and the last line of (8). | no |
| Rem 3.4 | Worked case $j=2$ | CONFIRMED | l.306. I recomputed each step: $\Delta F_i^2=\sum_aB_{ai}(Y^1_a)^2e_a\otimes e_a$ with norm ≤ $K^2\epsilon^2\cdot CK^2$; the slice of $Y_b^2$ at $b$ is ∝ $Y_b^1\sum_c(\sum_iB_{bi}U_{ci})Y^1_ce_c$; and $\sum_c(\cdot)^2=\|B_{b\cdot}\|_2^2\le K^2/n$. | no |
| Thm 8.1 (corr. 4) | Omitted-row failures strict at $r=1$ for every $\rho$ | CONFIRMED | l.718. For ρ<1/2 the omitted-failure bullet (l.774) applies with the l.781 adaptation. For ρ=1/2 the continuity lemma and the inclusion coupling apply (l.789). For ρ>1/2, $D_S(-w)/n\to1-2\rho<0$ with $w$ in the kernel. All three match source 07 §4. | no |
| §8.4 l.789 | "In particular … strict for ρ<1/2, at ρ=1/2 and for ρ>1/2" | IMPRECISE | The ρ<1/2 case comes from the "Omission and saturation" paragraph (l.781), not from the continuity paragraph that this sentence closes. Suggest "By the preceding paragraphs". | no |
| Table 1 / renames (corr. 6) | No leftover old symbol; no new collision | IMPRECISE (see rows below) | I grepped l.1026–1460 for $D_v$, $A^k$, $H_{\alpha\beta}$, $h_1$, $A(t)$, $G(t)$, $B_2$, $F=$, $z_j$, $d_j$, $s_a$ and $\lvert A\rvert$; none remains in its old meaning. | — |
| rename $\mathsf L$ | Lipschitz constant (l.1280) and $\log(x_1/x_2)$ (l.1436) | IMPRECISE | Two different source $L$'s were mapped to one new symbol, so correction 6 has created an overload, and Table 1 lists neither. Suggest $\mathsf L$ for the Lipschitz constant and, for example, $\ell$ or $\Lambda_x$ for the log ratio. | should-fix |
| Table 1, Θ row | "the functions $A,B_2,G$ of the base branch" | IMPRECISE | l.1056 names source symbols that the paper never defines. Give the definitions from l.1382. | should-fix |
| Table 1, omissions | The caption says the table lists symbols that differ from the main text | IMPRECISE | Missing: $\mathsf L$ (both uses), $\xi$ (also $\xi_a$ in §3), $\zeta_j$ (also ζ in §6, $\zeta_a$ in §9.4), $\mathsf k$, $\dot D_j$/$\dot t_j$, $\mathsf P$/$\mathsf Q$, $\eta_m$, σ (a scale here, the sign vector in §2), and $\mathcal P$ reused for the scaled projection in §B.2 (l.1338). | no |
| Table 1, Π row | "Π (written $\mathcal P$ in Section 3)" | IMPRECISE | Π keeps tuples with distinct *frequencies*, while §3's $\mathcal P$ keeps distinct labels. They are analogues, not the same map. | no |
| rename $\omega_{1,2}$ | Marked rows | IMPRECISE | This collides with $\omega=(1-\lambda)/\lambda$ in §7.2 and §8.3. | no |
| §A.3 unlisted rename | Group tensors $A_1..A_r$ | IMPRECISE | l.1141–1145. $A_g$ in l.1139 means the frequency-free part of an evaluation. | no |
| Main-text collisions (inherited) | $J_n=\one\one^\top/n$ (§2) against disagreement set $J_n$ and $J_n(\tau,c)$ (§8.4–8.5); truncation level $L$ (l.807) against (S) and $L=I-T$ | IMPRECISE | These are inherited from source 07. The writing log says $L$ clashes were removed, but these two remain. | should-fix |

### §1, §2, §11, §12 summaries and the abstract

| ID | Claim (short) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| Thm A | (1)⇔(2)⇔(3), under (S), uniform or Bernoulli, all magnitudes | CONFIRMED | This matches §7 (l.616) and source 06. "Strictly smaller feasible vector" equals the source's "not a minimizer". | no |
| Remark after Thm A | No per-sparsity converse, no boundary claim | CONFIRMED | l.84. | no |
| Thm B(i) | Computation-class equivalence | CONFIRMED | l.89 against §4.3–4.4 (l.384, 403–407). The fixed-count coupling is at l.400. | no |
| Thm B(ii) | "any fixed strongly convex **separable** penalty"; regression model unspecified | OVERCLAIM (wording) | l.90. §9.1 (l.859) and source 08 §1 prove the result for one fixed proper closed strongly convex *scalar* $J$ applied to every coordinate, under i.i.d. finite-second-moment signal, independent Gaussian noise at fixed $\sigma_0\ge0$, and fixed $\lambda>0$ for the LASSO. "Separable" admits coordinate-dependent $J_i$, which the computation class excludes (no position indices, l.384). The README also says "separable", but the theorem must carry the chapter's hypotheses. The §9.7 closing sentence (l.936) claims to prove this wording. | **yes** |
| Para after Thm B | Coefficient risk open | CONFIRMED | l.94, 866, 958 and 1019. No text suggests a complete resolution. | no |
| Thm C | $d_\pm$, $\rho<d_+<\Delta<d_-\le1$ for $r>0$, middle interval → δ | CONFIRMED | Against Thm 8.1 and source 07 §1. Hadamard only. | no |
| Thm D | Order-$2(p+1)$ $B\otimes W$; matched correlations, pattern frequencies and signed masses; threshold gap of order $r^8$ | CONFIRMED | Against Thm 11.1 (l.1003–1009) and §11 (l.995). The leading coefficient is nonzero since κ>0 and αβ>0. | no |
| §1 "What is credited" (corr. 7), l.108 and l.437 | "Jiang and Xu … gave an earlier proof (of it) as well" | IMPRECISE (wrong priority) | After the Jiang sentence, "earlier" reads as earlier than Jiang. The Jiang–Xu preprint cites Jiang's paper as existing, so it is not earlier than Jiang. The brief meant earlier than this paper. Suggest: "Jiang … and Jiang and Xu … proved it earlier; our proof does not use these results." The non-use statement is present and correct. | **yes** |
| §1 Dependencies, l.110 | "The failure sides below the curves use only the tensor evaluation and the Haar comparison (§§3–4) and the fixed-time witness of §7" | IMPRECISE (misstated dependency) | This sentence follows a list of Theorems A, C and D. Theorem D's failure side uses the channel lemma of Appendix A (§B.2, l.1338, 1348), not §§3–4. Theorem C's failure on inclusion at $r=1$ uses empty-support repair from §6 (l.809). What the source supports is that the failure sides do not use the spectral bound of §5 (source 07 l.3; README rows 5, 7). Suggest: "The failure sides do not use the spectral bound; for Theorem A they use only …". | **yes** |
| §2 Scope | Fixed depth, no rates, no complex Fourier | CONFIRMED | l.140, from the README. | no |
| §11 Order of limits and Interpretation | | CONFIRMED | l.1011, 1013 against 13 §13.1 and §13.6. | no |
| §12 items 1–5 | Open problems | CONFIRMED | Items 1–4 follow the README, 08 §1 and 13. Item 5 is new prose, but WRITING-BRIEF, Structure item 12, asks for it, and it is consistent with the §A.1 allowance. | no |
| Abstract ¶1–2 | DT/DSL questions; iff criterion; strict failure below; (3)⇒(1) | CONFIRMED | Against Thm A. "This proves, for basis pursuit, the proposal of GJKP" is interpretive but matches the §1 credit sentence. | no |
| Abstract ¶3 | Computations; strongly convex regression; LASSO value, fit and prediction; coefficient error open | CONFIRMED | It omits the normalized ℓ1 norm. That is not a mismatch. | no |
| Abstract ¶4, "two sign patterns" | | IMPRECISE | The two objects are prescription *sequences* (§11, l.995), not fixed patterns. "Same measured rows" refers to the common mask, while the distinguished rows differ ($fz$ against $g$). | no (abstract unapproved) |
| Abstract ¶4, "The proofs are self-contained" | | IMPRECISE | Appendix A uses the Weil bound as an external input (l.1311), and Hoeffding's inequalities are used throughout. Suggest "self-contained apart from the Weil bound and standard concentration inequalities". | no (abstract unapproved) |

### Statements and proofs, §§3–10 (parallel pass, spot-verified)

| ID | Claim (short) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| Lem 3.2 and proof | Evaluation, (4) | CONFIRMED | Matches 01. The merge argument now cites Lem 3.1. | no |
| Lem 3.3, (6)–(8), selection lemma, (10)–(11) | Orthogonal queries | CONFIRMED | Matches 02, including $CL\epsilon$ in (11). | no |
| §4.1–4.3, (12)–(13) | Marks, Haar query lemma, symbolic calculation | CONFIRMED | Matches 03. The renames $\mathcal L$ and $\mathsf B$ are consistent. | no |
| §4.4, (14), Rem 4.1 | Converse and calibrated recursion; counterexample | CONFIRMED | Matches 03. The assembly sentence for Thm B(i) at l.407 is supported. | no |
| Prop 5.1 and §5.1–5.4 | Spectral edge | CONFIRMED | Matches 04, including all exponents. | no |
| §5 credit substance | Upper edge known in this generality | CONFIRMED | Checked by the §§3–6 pass against the downloaded Jiang Thm 1.1 and Jiang–Xu Thm 4.1. | no |
| (18), Lem 6.1, (19)–(22), §6.3–6.4 | Repair | CONFIRMED | Matches 05, including the quantifier order. | no |
| §6.5, l.604 | "The spectral gap also admits both counts fixed, by Proposition 5.1" | IMPRECISE (ref) | Prop 5.1 is Bernoulli only. Fixed counts are in §5.4 "Transfers", which has no label. The source says "by Chapter 4". | recommended |
| §6.5, l.604 | "The fourth centered moment estimate" | IMPRECISE | The source pointer "in §2" (now §6.2) was dropped. | no |
| §7.1–7.4 | Geometry, witness lemma, calibration, converse | CONFIRMED | Matches 06. The displays were re-derived. | no |
| §7.5 (corr. 8) | ALMT for the transition; strictness from the Haar witness | CONFIRMED | Matches 06 §6.5. ALMT theorem and page numbers match the source's links (p.8, p.17). The primary source was not reopened. | no |
| (23), (24), §8.2–8.3, §8.4 rest, §8.5 | One row | CONFIRMED | Matches 07. | no |
| §9.1–9.4, 9.6, 9.7 | Regression | CONFIRMED | Matches 08. | no |
| §9.5, l.914 | "The input has normalized norm at most $C\alpha$ … by the two preceding subsections" | IMPRECISE (wrong ref) | Source 08 §5 says "by §§2–3", which are paper §9.2 and §9.3. From §9.5, "the two preceding subsections" are §9.3 and §9.4. | **yes** |
| §10.1, Cor 10.1 | DCT-II entry bounds; corollary | CONFIRMED | Matches 11. | no |
| §10.2 table (corr. 3) | Constants depend on K and L | CONFIRMED | l.961. | no |
| Inherited local overloads in §§5–6 | $B$, $L$, $F$, $D$ reused | IMPRECISE | These match the source and are locally unambiguous. | no |

### §11, Appendix A, Appendix B (parallel pass, spot-verified)

| ID | Claim (short) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| §11 setup | Paley matrix, experiments | CONFIRMED | Matches 13 §13.1. | no |
| Thm 11.1 | Gap formula, limits δ² and 0, one and zero given all three rows | CONFIRMED | $\varsigma_0\psi^3e_1$ with the §B.5 leading terms gives $-\kappa^3(b_0+\kappa/2)\Omega^4/(128\varsigma_0^2t_0^8)$. | no |
| Lem A.1, (26)–(28) | Channel lemma | CONFIRMED | Matches 12 §1. | no |
| $E_m$ allowance | Sits outside the lemma environment but is needed by Thm 11.1 | IMPRECISE | l.1096. Same structure in the source. Consider folding it into Lem A.1. | no |
| §A.2–A.8, (29)–(40) | Proof of Lem A.1 | CONFIRMED | Matches 12 §§2–8. | no |
| §B.1–B.5, (41) | Separation computations | CONFIRMED | Matches 13 §§13.2–13.6. Every $O(r^k)$ order is identical. | no |

### Cross-references and citations

| ID | Claim (short) | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| All \ref/\eqref | Resolve and point to the intended object | CONFIRMED except §9.5 and §6.5 above | No "??" in the PDF text. The aux file lists 112 labels, all used targets exist, and the three passes checked each target at its point of use. No hard-coded section, chapter or equation numbers remain. "Exam", "Codex", "examiner" and "unified" do not occur. | — |
| External theorem citations | DSL Thm 1, Thm 3, pp.40–42, p.9; GJKP p.9; ALMT Thm II and Prop 4.5; CZJDL pp.6–9; Ji Thm 1.1; JX Thm 4.1, §5; Kl Cor 3 | CONFIRMED against the source's own citations | These match the source and README links. DT §1.1/p.45, DSL p.42 and survey p.30 quotations come from the related-work draft and were not checked against the primary sources here. | no |

## Coverage

- **Numbered statements:** 17 (Thms A–D, Lem 3.1–3.3, Rem 3.4, Rem 4.1, Prop 5.1, Lem 6.1, Thm 8.1, Cor 10.1, Thm 11.1, Lem A.1, Table 1). All 17 were checked against the source or, for new text, in full.
- **Unnumbered claims:** about 40 claim blocks with proofs, such as (8), (9), the selection lemma, the Haar query lemma, the §4.3 symbolic theorem, the §7.4 converses, the §9 claims and the §B.4 branch. All were checked.
- **Proof passages:** all proof passages in §§3–11 and Appendices A–B were compared.
- **Not reached:**
  - the quotations from Donoho–Tanner, Dudeja–Sen–Lu p.42, GJKP and the survey against the primary sources (outside the source);
  - the ALMT theorem and page numbers in the primary source;
  - bibliographic data of the entries;
  - the "Role of AI" paragraph. The writing log already flags that it mentions computer verification and certificates, which this paper does not have; that is the owner's decision.

## Verdict

- WRONG: 0
- OVERCLAIM: 1 (Thm B(ii) wording)
- GAP: 0
- IMPRECISE: 24, of which 3 are must-fix (corr. 7 "earlier" wording; §1 Dependencies sentence; §9.5 reference) and 4 should-fix ($\mathsf L$ overload; Table 1 Θ row; $J_n$/truncation $L$ collisions; §6.5 Prop 5.1 reference)
- CONFIRMED: about 60 rows, covering all eight corrections' mathematics
- Must-fix total: 4, all wording or reference fixes. None changes a theorem's mathematics.
- Coverage: 17/17 numbered statements and all proof passages; external quotations not checked.

**FIXES-NEEDED**
