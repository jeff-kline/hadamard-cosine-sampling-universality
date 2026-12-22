# Citation audit: paper/main.tex

Target sha256 d011c734aa7a113574a6c63065a90362577b7fa883eeaa875288b3c8bc6e301c (matched). Sources fetched 2026-12-21
(arXiv PDFs and abstract pages, Crossref, Zenodo/DataCite, raw GitHub at the pinned commits).
Page numbers below are PDF pages unless said otherwise. Line numbers (L) are main.tex lines.
No Python, no Git, private/ not opened.

## Quotations

| ID | Claim | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| Q1 | DT §1.1: "Characterize the universality class containing the standard Gaussian" (L64) | CONFIRMED | p.3, §1.1: "Open problem. Characterize the universality class containing the standard Gaussian: i.e. the class of matrix ensembles leading to phase transitions matching those for Gaussian polytopes." The quotation is cut at a colon. | No |
| Q2 | DT p.45: "lack of fit at the Hadamard ensembles" (L64) | IMPRECISE | Words are at p.45, but as the heading of §5.8.3, "Lack of fit at the Hadamard ensembles." It refers to finite-size Z-score lack of fit (N=256). Same page: "the displaced LD50 model indeed adequately describes the structure"; §5.8.4 calls these "transient effects in exceptional ensembles at small N and δ". The abstract of DT says the results are "consistent with an asymptotic large-n universality". The paper gives neither qualification (abstract L54 "reported departures"; L64). | **Yes**: say DT reported finite-size departures and attributed them to transients |
| Q3 | DSL p.42: "An important direction ... would also be interesting" (L66) | CONFIRMED | p.42, verbatim, both sentences. | No |
| Q4 | GJKP p.9: "We propose, and our results corroborate, that it is precisely alignment with the all-ones vector that causes this behavior" (L66) | IMPRECISE (page) | Verbatim on PDF page 9, whose **printed** page number is 6. The other page cites in the paper agree with printed numbers. | Yes (minor): cite p. 6 |
| Q5 | Survey p.30: "Existing results are restricted to strongly convex M-estimators, which precludes the popular LASSO estimator" and "Can we analyze convex M-estimators that are not strongly convex?" (L66) | CONFIRMED | p.30 of 2605.05076v2, §4.5.3 "Semi-Random Designs", verbatim. The context is semi-random designs. | No |

## Attributed claims and pinpoints

| ID | Claim | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| C1 | Abstract L56: "This proves, for basis pursuit, the proposal of GJKP that alignment with the all-ones vector causes the departures." | **WRONG** | GJKP's "this behavior" is the preceding sentence: "in practice, AMP often diverges with such structured matrices", together with non-existence of the traffic distribution. It is not the DT departures or basis-pursuit phase transitions. | **Yes**: e.g. "gives a basis-pursuit counterpart of the alignment mechanism that GJKP proposed for the divergence of AMP" |
| C2 | L54 "DSL traced such departures to the action of the transform on the all-ones vector"; L66 "identify ... as the source of the observed deviations" | **WRONG** (overstated) | DSL p.42: "One possible explanation for the breakdown ... is that the action of the matrices J ... on the all ones vector ... is very different"; "can be one possible explanation"; "providing some evidence for our hypothesis". The deviations are also not DT's: they are elastic-net NMSE curves (λ1=0.01) at M=2^20. | **Yes**: "suggested, as one possible explanation, ..." and drop "such" |
| C3 | L66 "for unsigned Hadamard and DCT designs" | IMPRECISE | DSL (89): J_SpikeHWT = [I H]/√2 (spikes plus Hadamard) and a row-subsampled permuted DCT. The first is not a Hadamard design in this paper's sense. | Yes (minor): "spike–Hadamard and subsampled DCT" |
| C4 | L66 DSL Theorem 3 "proved universality for designs made sign-invariant by random signs" | IMPRECISE | The theorem about designs X=JS is **Theorem 1** (p.8). Theorem 3 (p.24) is universality of general first-order methods driven by strongly semi-random matrices M_i = SΨ_iS. | Yes (minor): cite [Theorems 1 and 3] |
| C5 | L66 GJKP "proved that deterministic Walsh–Hadamard, DCT and DST matrices, after the all-ones direction is projected out, give the dynamics of first-order methods of the random orthogonal model" | IMPRECISE | Theorem 1.6 (printed p.5): for symmetric delocalized orthogonal H, ΠHΠ has the traffic distribution of the **regular** random orthogonal model (r-ROM), "a punctured version of the ROM". It is a two-sided compression of a symmetric matrix, not row sampling. | Yes (minor): "regular (punctured) random orthogonal model" |
| C6 | ALMT Theorem II and Proposition 4.5 give the transition (L64, L108, L697, bib) | CONFIRMED | Theorem II p.8 (success/failure at m ≷ δ(D) ± a_η√d, standard normal A); Proposition 4.5 p.17: ψ(s/d) − 2/√(sd) ≤ δ(D)/d ≤ ψ(s/d). Bib page anchors 8 and 17 are correct. | No |
| C7 | ALMT ψ equals the paper's Δ | CONFIRMED | (4.5): ψ(ρ)=inf_τ {ρ(1+τ²)+(1−ρ)∫_τ^∞(u−τ)²φ(u)du}, φ(u)=√(2/π)e^{−u²/2} on [0,∞), the density of \|Z\|. So the integral is E(\|Z\|−τ)_+². (4.6) matches (eq:stat). | No |
| C8 | L828 statistical dimension = expected squared Gaussian distance to the polar [ALMT] | CONFIRMED | ALMT Prop. 3.1 and its use on p.16: δ(D)=E dist²(g, D°). | No |
| C9 | L108, L866: DSL Theorem 1 and pp.40–42 are the signed and strongly convex comparison framework | CONFIRMED | Theorem 1 p.8 (universality, strong convexity or λ_min condition); §6 pp.40–42. | No |
| C10 | L108 DSL p.9: ‖Q‖∞ = max_ij \|Q_ij\| | CONFIRMED | p.9 "‖Q‖∞ = max_{i,j∈[k]} \|Qij\| denotes the entry-wise ℓ∞ norm" (also p.7). | No |
| C11 | L108 "For exactly flat matrices, DSL Theorem 3 give an alternative identification with the Haar model via random signing" | IMPRECISE (inference) | DSL states no such result for row-sampled Hadamard/DCT projections. It is an application of Theorem 3, and it applies to random signs, not to a fixed σ. The application itself was not checked here. | No; prefer "DSL Theorem 3 can be applied to ..." |
| C12 | L108 DSL §6 and GJKP p.9 "discuss the alignment mechanism" | CONFIRMED (GJKP page as in Q4) | DSL p.42; GJKP PDF p.9. | As Q4 |
| C13 | L510 (also L108): CZJDL pp.6–9 have independent row batches and clipping | CONFIRMED (range slightly short) | p.6 batches R_1..R_L, R*; p.7 clipping recursion r_j = T_{t_j}e_j; pp.8–9 energy control. The interpolant is assembled on p.10 (Step 4). | No; consider pp.6–10 |
| C14 | Jiang Theorem 1.1 proves the upper edge for exactly flat matrices (L108, L437) | CONFIRMED | Theorem 1.1 at commit 617493b: \|(U_N)_ij\|=N^{-1/2}, Bernoulli or fixed sizes, s_1² → e_+ (= r_+ when α+β≤1). Title and author match. | No |
| C15 | "Jiang and Xu Theorem 4.1 gave an **earlier** proof of it as well" (L108, L437) | **WRONG** (contradicted by the source) | JX at commit f3f64cd cites Jiang's flat-matrix preprint as its basis: "The proof extends the walk counting in [JF] to a single random mask, variable entry magnitudes and loops", where [JF] = K. Jiang, "Spectral edges of random restrictions of flat unitary matrices". Both repositories and their upstream LabmemJiang/math paths show only one import commit at essentially the same time (2026-12-14T11:36), so dates give no precedence. | **Yes**: "Jiang and Xu extended it to projections with nearly flat entries" |
| C16 | JX Theorem 4.1 numbering and content; scope relative to this paper's Prop. 4 | CONFIRMED / scope note | Theorem 4.1 at L293–329 of the pinned file: edges of PQP under max\|Q_ij − b·1\| ≤ C N^{-1/2+τ}. Inference, not verified: conditioning on the second selector, Q=H^T F H meets this hypothesis with high probability when \|H_ij\|≤K/√n, so JX already covers the entry-bounded upper edge, not only the exactly flat one. A referee may notice this. | Author decision |
| C17 | L437, L108: chain decomposition and matching method follow JX §5 | CONFIRMED | §5 "A high-moment estimate": shapes/chains lemma and induced matching lemma. The bib anchor L365–L520 starts after the §5 heading (L331). | No |
| C18 | L437 related unrestricted contractions appear in [Kl] | CONFIRMED | Kline §"closed-walk estimate": "Here the assignments are unrestricted". | No |
| C19 | Kl Corollary 3 is the diagonal model, dependent pairs allowed, and gives the support gap (L108, L520) | CONFIRMED | v1.0.0 main.tex: Corollary 3 (cor:diag), bounded pair (X,Y), "the two coordinates may be arbitrarily dependent", norm convergence of polynomials in diag(X), U diag(Y) U*, flat U. | No |
| C20 | DOI 10.5281/zenodo.25382985 title and author | CONFIRMED | doi.org 302 to Zenodo; record: "Strong asymptotic freeness with less randomness", Kline, Jeffery, v1.0.0, 2026-12-18. | No |
| C21 | Monajemi et al. | NOT APPLICABLE | Not cited in main.tex. | No |
| C22 | L94, L866 "addresses part of the survey's question" | CONFIRMED | Survey p.30 (see Q5). | No |

## Bibliographic data

| ID | Entry | Outcome | Evidence | Must-fix? |
|---|---|---|---|---|
| B1 | ALMT | IMPRECISE (incomplete) | Authors and title confirmed. Published: *Information and Inference* 3(3):224–294, 2014, doi:10.1093/imaiai/iau005 (Crossref). Entry gives only arXiv and no year. Page anchors refer to the arXiv version, so keep the arXiv link. | Yes: add journal data |
| B2 | CZJDL | CONFIRMED | arXiv 2612.01557v1, authors Zirui Chen, Yongsheng Zhang, Yifei Ji, Zhen Dong, Weijian Liu; title matches; dated 1 Dec 2026. | No |
| B3 | DT | CONFIRMED (367, 4273–4293 verified) | Crossref 10.1098/rsta.2009.0152: Phil. Trans. R. Soc. A, volume 367, issue 1906, pages 4273–4293, 2009, Donoho and Tanner. | No |
| B4 | DSL | CONFIRMED; incomplete | Crossref 10.1109/TIT.2024.3458953: IEEE Trans. Inform. Theory 70(11):7923–7951, Nov 2024. The journal title reads "... Universality **in** Regularized ..."; arXiv reads "of". arXiv v3 exists. | Yes (minor): add volume, pages, DOI |
| B5 | GJKP | CONFIRMED | arXiv 2604.11729v1 (2026), Gorini, Jones, Kunisky, Pesenti; title matches. No journal reference on the abstract page. | No |
| B6 | Ji | CONFIRMED | Kenan Jiang; title matches; repo and commit resolve. | No |
| B7 | JX | CONFIRMED | Kenan Jiang and Chengjian Xu; "Spectral edges of sampled projections and optimal frame performance"; commit resolves. | No |
| B8 | Kl | CONFIRMED | See C20. | No |
| B9 | survey | CONFIRMED | arXiv 2605.05076v2; twelve authors and order match; title matches; 2026. | No |

## Uncited borrowings

| ID | Result | Where | Recommendation | Must-fix? |
|---|---|---|---|---|
| U1 | Weil bound | L108, L1311 | Add A. Weil, "On some exponential sums", Proc. Nat. Acad. Sci. USA 34 (1948), no. 5, 204–207, doi:10.1073/pnas.34.5.204 (Crossref verified), plus a textbook statement of the multiplicative-character form: R. Lidl and H. Niederreiter, *Finite Fields*, Cambridge University Press, doi:10.1017/CBO9780511525926 (Crossref: CUP, 1996). The pinpoint I recall is Theorem 5.41, and Iwaniec–Kowalski, *Analytic Number Theory* (AMS 2004, doi:10.1090/coll/053), Theorem 11.23. **Both theorem numbers are from memory and were not checked.** | **Yes** |
| U2 | Paley construction | Theorem D, L989, L1311 | R. E. A. C. Paley, "On orthogonal matrices", J. Math. and Phys. 12 (1933), 311–320, doi:10.1002/sapm1933121311 (verified). | Yes (minor) |
| U3 | Hoeffding, including sampling without replacement | L354, L958, L1300 | W. Hoeffding, J. Amer. Statist. Assoc. 58 (1963), 13–30, doi:10.1080/01621459.1963.10500830 (verified). | Advisable |
| U4 | Efron–Stein inequality | L568 | B. Efron and C. Stein, "The jackknife estimate of variance", Ann. Statist. 9 (1981), 586–596, doi:10.1214/aos/1176345462 (verified). The paper also sketches a proof. | Optional |
| U5 | Related universality literature a referee may expect | Introduction | Bayati, Lelarge, Montanari, Ann. Appl. Probab. 25 (2015), 753–822, doi:10.1214/14-AAP1010; Oymak and Tropp, Inf. Inference 7 (2018), 337–446, doi:10.1093/imaiai/iax011 (both verified bibliographically; contents not read). Farrell / Anderson–Farrell on random restrictions of the DFT and Hadamard matrices, which both Jiang preprints and Kline cite (not verified here). | Optional |

## Coverage

- Fetched: arXiv 1303.6672, 2612.01557, 0906.2530, 2208.02753, 2604.11729, 2605.05076v2 (PDF and abstract page); three raw main.tex files at the pinned commits plus Kline v1.0.0 main.tex; Zenodo and DataCite records; Crossref records listed above.
- NOT PERFORMED: check of the Lidl–Niederreiter and Iwaniec–Kowalski theorem numbers (books not fetched); reading of the journal (publisher) versions of ALMT, DT, DSL, so pinpoints were checked against arXiv versions only; reading of the U5 works.
- Crossref 404 for 10.5281/zenodo.25382985 is expected (a DataCite DOI) and was resolved through DataCite and Zenodo. My guessed DOI 10.1109/TIT.2023.3345013 also returned 404; the correct DOI came from a Crossref search.
- Searches for uncited named results were keyword-based, not a line-by-line reading of all proofs.

## Verdict

**Citations are not ready as they stand.** All quoted words are present in the sources, and theorem numbers resolve (with C4). Must-fix:

1. C1: the abstract attributes to GJKP a proposal about phase-transition departures; theirs concerns AMP divergence.
2. C2: DSL offer "one possible explanation", not an identification of the source.
3. C15: "Jiang and Xu gave an earlier proof" is contradicted; JX cites Jiang's preprint as its basis.
4. Q2: DT's lack of fit is presented without their finite-size explanation.
5. U1: Weil bound needs a bibliography entry.
6. Minor: GJKP page (Q4), C3, C4, C5, ALMT and DSL journal data (B1, B4), Paley (U2).
