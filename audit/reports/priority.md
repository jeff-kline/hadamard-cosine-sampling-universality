# Priority rescan (P1), 21 December 2026

Queries, counts and access notes: [the search log](../P1-SEARCH-LOG.md). **Novelty statements are bounded by the sources searched.** This is a bounded screen. Most items were screened by title, abstract or README, not full text.

## Result

No searched source was found to state or imply Theorem A, C or D. Theorem B has partial overlaps with known work, listed below. No new source threatening a principal claim was found. Primary-source quotations behind the DSL, GJKP and survey entries are those checked in the earlier screen (`reviews/bp-priority-gate3-2026-12-21/adjudication.md`); they were not re-read in this pass.

| Claim | Found stated or implied? | Closest sources | How they differ |
|---|---|---|---|
| A: cosine criterion for basis pursuit | No | Dudeja–Sen–Lu (DSL) 2208.02753v3; Gorini–Jones–Kunisky–Pesenti (GJKP) 2604.11729v1; Donoho–Tanner; Chen et al. 2612.01557v1 | DSL proves universality with random signs and asks for deterministic conditions. GJKP proposes the all-ones mechanism and proves dynamics for punctured full matrices. Donoho–Tanner is experimental. Chen et al. give linear sparsity with an unspecified constant, not the sharp threshold or a criterion. |
| B(i): fixed computations | Partial overlap, not the theorem | GJKP Theorem 1.6 and the results after Theorem 6.29; Wang–Zhong–Fan (arXiv 2206.13037); DSL Theorem 3 | GJKP: punctured, unsampled matrix, sufficiency only. Wang–Zhong–Fan: AMP for sign-and-permutation-invariant ensembles, including subsampled Hadamard with random diagonal operators. DSL: signed. None gives necessity for row-sampled projections with fixed signs. |
| B(ii): strongly convex regression, LASSO value and prediction | No, for these designs | DSL Theorem 1; Maleki et al. survey 2605.05076v2, p. 30 | DSL needs sign randomization. The survey poses the non-strongly-convex case. Universality results for independent-entry or block-dependent designs (seen among DSL citers, by title and abstract) concern other ensembles. |
| C: one exceptional row, two thresholds | No | Monajemi et al. (PNAS 2013, doi 10.1073/pnas.1219540110), from the earlier screen | Empirical shift toward the nonnegative curve for a different matrix model; no theorem. Not refreshed in this pass. |
| D: two exceptional rows, same correlations and frequencies, different thresholds | No | None | No searched source addresses it. |
| Corollary 10.1: DCT-II satisfies (S), so A and B apply | Not as a transition or universality criterion | Donoho–Tanner (experiments); DSL §6 (row-subsampled DCT simulations); Chen et al. (bounded unitary, including DCT) | The entry bounds for the DCT-II are elementary. No searched source states the criterion for it. |

## New since the morning screen of 21 December

- No new item bearing on A–D. The abs pages show the same latest versions: DSL v3, GJKP v1, Chen v1, survey v2.
- OpenAlex citer counts match the morning (DSL 67 returned, GJKP 6).
- The two pinned Jiang repositories are unchanged: their HEADs are the commits the paper cites.
- Items not recorded in the earlier screen notes, none bearing on A–D: Zenodo 24723013 and 25204247 and the Semantic Scholar citer lists. This does not mean they appeared after the morning. The other `LabmemJiang` READMEs rechecked here were already covered by the morning repository screen.

## Credit point for the owner (not a threat to a claim)

`paper/main.tex` and `README.md` contain no mention of Wang–Zhong–Fan or of Monajemi et al. The earlier adjudication recommended crediting Wang–Zhong–Fan next to the iteration result and Monajemi et al. next to the criterion. Whether to add them is an author decision. Check the primary texts before wording either credit; this pass saw only the Wang–Zhong–Fan abstract and did not open Monajemi et al.

## NOT PERFORMED

- arXiv export API (robots.txt disallows the host). OAI-PMH was used in its place for math.PR, cs.IT, math.ST and stat.ML only; primary sets outside these four were not listed.
- Semantic Scholar title search for the Jiang preprints (HTTP 429). No citer search for Jiang or Jiang–Xu succeeded in any index.
- Semantic Scholar citers of Donoho–Tanner (not attempted). OpenAlex citers of Donoho–Tanner before 2025 (excluded by design).
- Full text of citing works, arXiv hits and Hexagon records; Hexagon abstracts beyond three records. Hexagon list pages were parsed for 1429 (2611) and 5651 (2612) records, below the highest identifiers, so some may have been missed or withdrawn.
- DSL citers reported by metadata but not returned (2 of 69).
- Monajemi et al. citers and supplement; Bajwa–Calderbank–Jafarpour (1006.0719).
- Google Scholar, zbMATH, MathSciNet, IEEE Xplore and general web search.
- Workspace: most grep hits were not opened (see the log).

## Note on access

Zenodo's robots.txt disallows `/api`; the 13 queries named in the task were nevertheless sent to `/api/records`, about 11 s apart.
