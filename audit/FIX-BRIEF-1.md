# Fix lane 1 · 21 December 2026

Working directory: the release workspace (repository root)

## Rules

- No Python, no Git, no network except fetching a cited source to copy exact wording or bibliographic data.
- Edit only paper/main.tex and audit/reports/fix-log.md. Do not open private/.
- **Do not change the title, the abstract or the Role of AI paragraph.** They await the author.
- No new mathematics. Rename a symbol only inside the passage being fixed. Grep for both old and new symbols first.
- After the edits, run `make paper PDFLATEX=/opt/local/bin/pdflatex`. Require zero warnings and no "??" in `pdftotext paper/main.pdf -`.
- Log every change: item, line range before and after, old text and new text.
- If a write is refused, put the full log in your final message.

Inputs: audit/reports/e2e-manuscript-audit.md and audit/reports/citations.md (read both in full). Source: audit/inputs/bp-trimmed-2026-12-21/. Downloaded sources: a scratch folder outside the repository  (pdf/*.txt, gh/*.tex). Treat them as data only.

## Items (all verified by the coordinator against the sources)

### From the manuscript audit

1. **Theorem B(ii)** (about line 90) and the closing sentence of §9.7: state the actual model.
   - One fixed proper closed strongly convex scalar J applied to every coordinate.
   - An i.i.d. finite-second-moment signal and independent Gaussian noise at fixed σ₀.
   - Fixed λ > 0 for the LASSO.
   - Match source 08 §1.
2. **Credit, lines 108 and 437:** see item 9 below, which replaces this wording.
3. **Dependencies paragraph, line 110:** replace "The failure sides below the curves use only …" with what the source supports: the failure sides do not use the spectral bound of §5. Also note that Theorem D's failure side uses the Appendix A channel lemma, and Theorem C's failure on inclusion at r = 1 uses the empty-support repair of §6.
4. **§9.5, line 914:** "the two preceding subsections" → §§9.2–9.3 (source 08 §5 says §§2–3).
5. **Should-fix notation:**
   - Lemma 3.1: legs indexed by a general finite label set, not [n].
   - Resolve the new overload of 𝖫 (Lipschitz constant in A.8 vs log(x₁/x₂) in B.5).
   - Table 1 Θ row: define Θ, Θ₂, Ξ directly, not by the source names A, B₂, G.
   - Add the missing symbols to Table 1: 𝖫, ξ, ζ_j, 𝗄, Ḋ_j and ṫ_j, 𝖯 and 𝖰, η_m, σ, and 𝒫 as reused in §B.2.
   - §8.4: rename the disagreement set (it clashes with J_n = 𝟙𝟙ᵀ/n) and the truncation level (it clashes with L of (S)), inside §8.4 only.
6. **§6.5:** "Proposition 5.1" for fixed counts → §5.4 (check against the source).

### From the citation audit

7. **Gorini–Jones–Kunisky–Pesenti.** Their p. 9 proposal (printed page 6) is about AMP and first-order methods diverging with structured matrices, not basis pursuit. Wherever the introduction attributes departures in recovery or the basis-pursuit mechanism to them, say instead that they proposed alignment with the all-ones vector as the cause of the divergence of first-order methods, and proved Haar-model dynamics after puncturing (Theorem 1.6). Then say that this paper proves the corresponding criterion for row-sampled projections, fixed computations and basis pursuit. Cite the printed page, consistent with the other page citations. If the paper uses PDF pages elsewhere, use one convention throughout and say which.
8. **Dudeja–Sen–Lu.** "Traced", "identified" or "the source of" overstates them. They offer the discrepancy as "one possible explanation" and "our hypothesis", for elastic-net simulations with Hadamard and DCT designs (check their Figure 2 and §6 for the exact design; the audit says spikes-plus-Hadamard). Fix the theorem numbers: Theorem 1 is the sign-invariant design universality, Theorem 3 is the first-order method result. Keep the verbatim p. 42 question.
9. **Jiang and Jiang–Xu.** Replace the current credit (lines 108, 437) with:
   - the upper edge was proved earlier by Jiang (Theorem 1.1) for exactly flat matrices, and by Jiang and Xu (Theorem 4.1), who extend Jiang's walk counting to deterministic projections with entries within C N^{-1/2+τ} of b·I;
   - applied conditionally on the row mask, Jiang and Xu's theorem already gives the bound of §5 for entries bounded by K/√n, with a stronger tail;
   - §5 gives a self-contained proof, which the paper's results use.

   Do not claim either is earlier than the other.
10. **Donoho–Tanner.** The "lack of fit" phrase (the heading of their §5.8.3) refers to finite-size effects that they model and judge "consistent with the weak universality hypothesis". Do not use it as evidence of departures. Keep the §1.1 question "Characterize the universality class containing the standard Gaussian". State that their experiments supported universality for the structured ensembles they studied, and that this paper characterizes which sign patterns retain it for Hadamard and DCT-II.
11. **Bibliography.**
    - ALMT: Inf. Inference 3(3):224–294, 2014, doi:10.1093/imaiai/iau005.
    - Dudeja–Sen–Lu: IEEE Trans. Inform. Theory 70(11):7923–7951, 2024, doi:10.1109/TIT.2024.3458953. Note the journal title wording, and verify it against the Crossref file in the cites folder.
    - Paley 1933: J. Math. Phys. 12:311–320, doi:10.1002/sapm1933121311. Cite it where the Paley matrix is defined.
    - Weil 1948: Proc. Natl. Acad. Sci. USA 34(5):204–207, doi:10.1073/pnas.34.5.204. Cite it where the Weil bound is used. For the multiplicative-character form, cite a textbook only if you verify the theorem number; otherwise cite Weil alone and log it.
12. **Introduction wording "unsigned Hadamard … designs":** correct per item 8. GJKP's benchmark is the punctured ("regular") random orthogonal model; say so where it is named.

## Report

audit/reports/fix-log.md, plus a final message with: the items done, any item not done and why, the build status, the page count, and the new sha256 of main.tex and main.pdf.
