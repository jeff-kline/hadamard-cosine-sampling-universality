# Fix recheck 1 · 21 December 2026

This is a read-only cold check of the changes listed in audit/reports/fix-log.md. Agent: Claude Opus 5.5, run as a subagent. I used no Python and no Git, and I did not open private/. I used the network only to look for Weil-bound sources; those searches are listed under (d).

- The target paper/main.tex has sha256 8a88b7c4c1253a453e481d77b36bd8419d8e8d41ff030ad553b4b2742523c23e, which matches the fix log.
- I spot-checked the fix-log diff against the target at every changed line. It matches.
- I did not rebuild the PDF. The build claims in the fix log are therefore not re-verified here.

## Per-change table

| ID | Change | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| 1 | Thm B(ii) model statement (l.90) | CONFIRMED, with IMPRECISE wording | The statement matches source 08 §1: $y=Ax+\sigma\varepsilon$, i.i.d. $x$ with finite second moment, proper closed strongly convex scalar $J$, fixed $\lambda>0$, and the LASSO list (value, $P\hat u$ / fitted values, prediction error, $\|\hat u\|_1/n$). (S) and $\delta\in(0,1)$ come from the Thm B preamble. The converse's ridge examples use signal $\one$, which is a degenerate i.i.d. law inside the model (08 §7). There are two wording points. (a) "for one fixed proper closed strongly convex scalar function $J$" can be read existentially. The source says "for **any** fixed". A safer phrasing is "for every fixed …, the same at every coordinate". (b) The source says "All random inputs are independent", but B(ii) states independence only for $\varepsilon$. The independence of $x$ from the mask is left implicit. "Limiting empirical law" shortens the source's "joint empirical law with $x,z$ in $W_2$", which is acceptable. | Should-fix (a). This is a quantifier in a theorem statement. |
| 1′ | §9.7 closing sentence and `sec:claims` (l.936, l.850) | CONFIRMED | Restates the §9.1 model correctly. | No |
| 3 | Dependencies paragraph (l.110) | CONFIRMED | **Thm A failure (§7.3 "Below $d$")**: exact kernel witness from §7.2 plus the Lipschitz derivative comparison. No repair and no Prop. 5. **Thm C failures (§8.3)**: the included and omitted cases for $0<r<1$ use the kernel witness only. Omission at $r=1$ uses the §8.3 constructions or $-w$ directly. **Inclusion at $r=1$ (§8.4, "Included failure, with or without disagreements")** uses "Empty-support repair from the unmeasured reserve", that is, §6.5 (`sec:counts`), which states "There is no spectral input". **Thm D failure (App. B.2, l.1356)**: the kernel vector comes from Lemma A (channel) plus B.1. The repair and support injectivity appear only on the success side. App. A contains no reference to `sec:gap` or `prop:gap`. This agrees with source 07 l.3 and README rows 57 and 59. | No |
| 4 | §9.5 "by Sections 9.2 and 9.3" | CONFIRMED | Source 08 §5 reads "by §§2–3". The new labels resolve to 9.2 and 9.3. | No |
| 5a | Lemma 3.1 "labels range over a common finite set" | CONFIRMED | The change is a harmless generalization. The pairing needs a common label set. | No |
| 5b | 𝖫 → Lip in §A.8 | CONFIRMED | `Lip` occurs at l.1288 and l.1290 and in table row l.1053. `\mathsf L` remains only at l.1444, 1446, 1448 and 1452 (§B.5) and in table row l.1063. I found no missed occurrence and no collision. | No |
| 5c | Table Θ, Θ₂, Ξ row | CONFIRMED | Matches l.1390 verbatim. | No |
| 5d | New table rows | CONFIRMED | I checked each row against its point of use: $\eta_m$ l.1207 (A.5); $\mathsf P,\mathsf Q$ l.1264 (A.7); $\sigma_{jh}$ l.1090; $\sigma=\theta Dt$ l.1301 (A.9); Lip (A.8); $\mathsf k$ l.1339 (B.1); $\mathcal P$ l.1347 (B.2); $\dot D_j,\dot t_j$ l.1396 and $\zeta_j$ l.1410 (B.4); $\mathsf L$ l.1444 and $\xi$ l.1448 (B.5); $\xi_a$ exists in §3 (l.151). One pre-existing ambiguity is outside the diff: l.1285 (A.8) says "using the original $\sigma$", and the new row assigns $\sigma$ only in A.9. | No |
| 5d′ | Table Π row | CONFIRMED | §3 l.151: $\cP$ "erase[s] entries with repeated labels". l.1125: Π keeps tuples with distinct frequencies. | No |
| 5e | §8.4 renames $J_n\to\mathcal A_n$, $L\to M$ | CONFIRMED | `\mathcal A` occurs exactly 10 times (l.799 ×1, 807 ×2, 809 ×2, 811, 815, 817 ×3) and nowhere else in the file. $M$ occurs 10 times, all on l.807. No $L$ remains in §8.4. The remaining $J_n$ are l.116, 120 and 122 ($\one\one^\top/n$), l.945–951 (DCT, same meaning) and l.840/842 ($J_n(\tau,c)$, which is open). $M$ also names local matrices in §§3–4 (l.223, 349, 363, 409) and App. A, but none of these is in scope in §8. | No |
| 6 | §6.5 "by the transfers of Section 5.4" | CONFIRMED | §5.4 (l.505) covers fixed sizes via Bernoulli conditioning. Source 05 says "by Chapter 4". | No |
| 7 | GJKP: intro description, quote referent, p.6, Thm 1.6, l.68, credit paragraph | CONFIRMED | In 2604.11729, Thm 1.6 covers symmetric orthogonal $H$ with $\max\lvert H_{ij}\rvert\le n^{-1/2+o(1)}$: the traffic distribution of $\Pi H\Pi$ equals that of the r-ROM. The motivating examples are Walsh–Hadamard, DST and DCT. "Puncturing" is conjugation by Π. The theorem "implies … effective dynamics of GFOM … same as … r-ROM, which itself is a punctured version of the ROM". The theorem straddles printed pp. 5–6. The quote is on **printed p.6** (PDF p.9) and is preceded by their citation of [Sch20]: "AMP often diverges with such structured matrices". "Noting that" is a fair rendering of that citation. In the credit paragraph, "proved that … the dynamics are those of the r-ROM [Thm 1.6]" compresses "traffic distribution, hence dynamics". The intro sentence states this precisely, so it is acceptable. | No |
| 7′ | Printed-page convention | CONFIRMED for the pinpoints I touched | DSL p.42 and DT p.20 are the same in the PDF and in print. GJKP printed p.6 corresponds to PDF p.9. | No |
| 8 | DSL §6, Figure 2, Thms 1 and 3, p.42 quote | CONFIRMED | In 2208.02753v3, Thm 1 (l.420) gives universality for $X=JS$ in $U(\mu)$, both proximal iterates and RLS. Thm 3 (l.1379) covers GFOMs with $M=S\Psi S$ strongly semi-random. In §6, $J_{\rm SpikeHWT}=\frac1{\sqrt2}[I_M\ H_M]$. $J_{\rm RandDCT}$ takes the first $M$ rows of $PQ_N$ with $P$ a random permutation, that is, a randomly row-subsampled DCT. The regularization is elastic net. "One possible explanation" appears verbatim (p.42). "Providing some evidence for our hypothesis" appears verbatim, for the centered prior (92) and Figure 2b. The p.42 quotation is verbatim. "Deviated from universality" matches their wording "deviations from universality … breakdown of universality observed in Figure 2a". | No |
| 9 | Jiang; Jiang–Xu (l.108, l.437), including the conditional-application claim | CONFIRMED | jx.tex §4 fixes $\tau=1/32768=2^{-15}$. (eq:flat) is $\max\lvert Q_{ij}-b\,1_{i=j}\rvert\le CN^{-1/2+\tau}$ with $b_N\to\gamma\in(0,1)$, for real projections. Thm 4.1 tail: $C_\varepsilon e^{-c_\varepsilon N^\kappa}$ ($\kappa=2^{-16}$), "uniformly over the projections in (flat)". JX l.110 says: "The proof extends the walk counting in [JF]" (Jiang). See the conditioning argument below. Two minor points. (i) At l.437, "$b\cdot I$" uses $b$, and l.447 then uses $b$ for the base row rate. In the conditional application, JX's $b$ is the row rate $p=1-b$. This is a small notational clash. (ii) The intro omits JX's requirement $b_N\to\gamma\in(0,1)$, which holds trivially here. "Proved before this work" relies on the repo dates (created 2026-12-12, commits 2026-12-14). I cannot verify the timeline of this work itself. | No. (i) is optional. |
| 10 | DT p.20 and §5.8 | CONFIRMED (content); IMPRECISE (pinpoint edition) | In 0906.2530, printed p.20 reads: "All noticeable elements of lack of fit are best accounted for as evidence of effects consistent with the weak universality hypothesis." §5.8.3 explains the Hadamard lack of fit with the displaced-LD50 model of the exceptional ensembles. §5.8.4 confirms "transient effects in exceptional ensembles at small N and δ" (p.45). However, the DT bibitem lists the Phil. Trans. version first (pp. 4273–4293, 21 pp.). The pinpoints p.20, §5.8 and §1.1 refer to the 47-page arXiv version. Unlike ALMT and DSL, the entry has no note saying so. | Should-fix: add "cited by its arXiv page and section numbers" to `DT`. |
| 11 | Bibliography: ALMT, DSL, Paley, Weil | CONFIRMED | Crossref: ALMT, Information and Inference 3(3):224–294, 2014, doi 10.1093/imaiai/iau005. DSL, "Spectral Universality **in** Regularized …", IEEE TIT 70(11):7923–7951, 2024, doi 10.1109/tit.2024.3458953. arXiv v3's title has "of" (PDF and abs page). Paley, J. Math. Phys. 12:311–320, 1933, doi 10.1002/sapm1933121311. Crossref gives issue "1-4", which the paper omits; that is acceptable. Weil, PNAS 34(5):204–207, 1948, doi 10.1073/pnas.34.5.204. | No |
| 11′ | \cite{Weil} at §A.9 and in the credit paragraph | UNVERIFIABLE (Weil 1948 text); bound CONFIRMED as mathematics | See (d). | Should-fix: add a textbook pinpoint |
| 12 | "Unsigned Hadamard" wording | CONFIRMED | Handled under items 7 and 8. | No |
| B | (S) moved to `equation*` with `\tag{S}\label{eq:S}` | CONFIRMED (source only) | Standard amsmath usage, and `\eqref{eq:S}` still renders (S). Not rebuilt. | No |

### (b) Conditioning argument for Jiang–Xu, worked out

Let $H$ be real orthogonal with $\lvert H_{ai}\rvert\le K/\sqrt n$, and let $E,F$ be independent Bernoulli selectors with means $p,q$ and $p+q<1$.

1. **Reduce to a projection.** $\|EHF\|^2=\lambda_{\max}(FQF)$ with $Q=H^\top EH$. $Q$ is an orthogonal projection because $E^2=E$, and it is a function of $E$ alone.
2. **Entries of $Q$.** $Q_{ij}-p\delta_{ij}=\sum_a(E_{aa}-p)H_{ai}H_{aj}$. This is a sum of independent centered terms with ranges $\lvert H_{ai}H_{aj}\rvert\le K^2/n$, using $H^\top H=I$.
3. **Hoeffding.** $\Pr(\lvert Q_{ij}-p\delta_{ij}\rvert>n^{-1/2+\tau})\le2\exp(-2n^{2\tau}/K^4)$. A union bound over the $n^2$ entries gives the event $\mathcal G=\{\max_{ij}\lvert Q_{ij}-p\delta_{ij}\rvert\le n^{-1/2+\tau}\}$ with $\Pr(\mathcal G^c)\le2n^2e^{-2n^{2\tau}/K^4}$. On $\mathcal G$, $Q$ satisfies (eq:flat) with $C=1$ and $b=p$ (so $\gamma=p$).
4. **Apply JX.** Conditional on $E\in\mathcal G$, $Q$ is deterministic and $F$ is independent Bernoulli($q$). This is exactly the JX setting with their $a=q$. Their $r_+=(\sqrt{q(1-p)}+\sqrt{p(1-q)})^2$ is our $r_+$. Since $q+p<1$, $r_{\rm top}=r_+$. Because the JX tail is uniform over projections in (eq:flat), $\Pr(\lambda_{\max}>r_++\varepsilon\mid E)\le C_\varepsilon e^{-c_\varepsilon n^\kappa}$ on $\mathcal G$ for all large $n$.
5. **Total and tail comparison.** $\Pr(\|EHF\|^2>r_++\varepsilon)\le2n^2e^{-2n^{2\tau}/K^4}+C_\varepsilon e^{-c_\varepsilon n^\kappa}$. This is superpolynomially small, so "with a stronger tail" than $O(n^{-L})$ is correct for large $n$.
6. **Uniformity over rates.** Uniformity over compact sets of rates follows by contradiction. JX allows "N increase through distinct integers" and arbitrary $a_N\to p$, $b_N\to\gamma$, so a violating sequence of rates has a convergent subsequence to which the theorem applies.

The claim at l.108 and l.437 is correct.

### (d) The Weil bound

**Statement used in §A.9.** For the quadratic character $\chi$ of $\mathbb F_p$ and squarefree $P$ of degree $d\ge1$, $\lvert\sum_x\chi(P(x))\rvert\le(d-1)\sqrt p$.

**Confirmed as mathematics.** I found an openly accessible derivation: S. Kopparty, "The Weil bounds", Rutgers *Topics in Finite Fields* (Fall 2013) lecture notes, §4.1 (https://sites.math.rutgers.edu/~sk1233/courses/finitefields-F13/weil.pdf). It proves $\lvert\sum_\alpha\chi(g(\alpha))\rvert\le(k-1)\sqrt q$, where $k$ is the number of distinct roots of $g$ and $\chi$ has order $e$, via the L-function of degree $\le k-1$. For squarefree $P$, $k=d$. These are lecture notes, not an authoritative reference.

**Textbook pinpoint: secondary evidence only.** I could not open either book.
- arXiv:1205.1069 (§4) cites "[30] Weil 1948, [23, Theorem 5.41]" (Lidl–Niederreiter, *Finite Fields*, 2nd ed., 1997). It uses them for "bounded by $3\sqrt q$ unless the polynomial $(x+a)^{m-1}(x+b)^{m-1}(x+c)(x+d)$ is an $m$th power". That polynomial has 4 distinct roots, which is consistent with $(d-1)\sqrt q$.
- Web-search snippets attribute to LN Thm 5.41 the statement: order $m>1$, monic $f$ not an $m$-th power, $d$ distinct roots, bound $(d-1)q^{1/2}$.
- One snippet cites "[LN97, Thm 5.41] or [IK04, Thm 11.23]".

**Not confirmed.**
- I could not read Weil (1948). PNAS and Europe PMC returned 403. I therefore cannot confirm that the PNAS note states the multiplicative-character form, let alone with the constant $d-1$. From memory, I believe the note's main result is the Kloosterman bound. This is unverified.
- I did not see the text of LN or IK directly.

**Load.** The argument needs only $O_d(\sqrt p)$, so the constant is not load-bearing. The attribution of the exact form to Weil (1948) is the part that remains unverified.

**Recommendation.** Cite LN, *Finite Fields*, Thm 5.41 (p.225 per a secondary source) alongside or instead of Weil (1948), after someone with the book confirms the pinpoint.

## Passages the fix log leaves open

**1. Abstract (l.54–60), unchanged.** These claims now contradict the body:
- "reported departures for Hadamard ensembles" (DT). The body says DT modelled the Hadamard discrepancies as transient effects, "consistent with the weak universality hypothesis".
- "Dudeja, Sen and Lu traced such departures to the action of the transform on the all-ones vector". The body says DSL offered it as "one possible explanation", with "some evidence".
- "This proves, for basis pursuit, the proposal of Gorini, Jones, Kunisky and Pesenti that alignment with the all-ones vector causes the departures". The body says their proposal concerns the divergence of first-order methods, and that this paper proves "the corresponding criterion" for row-sampled projections.
- "The proofs are self-contained". §A.9 uses the Weil bound "as an external input", and the Gaussian benchmark is ALMT's. The body's "self-contained" (l.437) refers only to §5.

**2. $J_n(\tau,c)$ in §8.5 (l.840, l.842).** It still shares a letter with $J_n=\one\one^\top/n$ of §2. It is consistent with $J(\tau,c)$ of §8.3. Open.

**3. Role of AI (l.1471).** It mentions "computer verification" and "certificates". Open; not judged here.

## Coverage

I checked all fix-log items: 1, 1′, 2→9, 3, 4, 5a, 5b, 5c, 5d (every new row), 5d′, 5e (every occurrence and collisions), 6, 7, 7′, 8, 9, 10, 11, 12, and the build fix. I checked nothing outside the changed passages, except the cross-references needed to verify them (§§5.4, 6.5, 7.2–7.3, 8.3–8.4, 9, B.2 and the definition sites of table symbols). I did not rebuild the PDF.

## Verdict

**FIXES-NEEDED.** No change is mathematically wrong, and nothing is blocking. Before release:

1. **Abstract.** Four claims contradict the body (listed above). The fix log already flags it as required.
2. **Thm B(ii) quantifier.** "for one fixed … $J$" should be "for every fixed … $J$, the same at every coordinate". Optionally also state that $x$ is independent of the mask.
3. **Weil pinpoint.** Add a textbook pinpoint (LN Thm 5.41, to be confirmed against the book). I could not verify that Weil (1948) states the exact form used in §A.9.
4. **DT bibitem.** Add a note that the pinpoints (p.20, §5.8, §1.1) refer to arXiv:0906.2530.

Optional: rename JX's $b$ at l.437 (for example to $\beta$) to avoid the clash with the base rate $b$ at l.447.
