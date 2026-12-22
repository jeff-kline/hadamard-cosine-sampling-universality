# Claims check 5: five follow-up edits to the introduction pass (working tree vs HEAD)

Target hash at start (`shasum -a 256 paper/main.tex`):

```
209f7466d31927e12fc901464664eba4bfdd9b2e22bb7f560ae7a0e5d4d547b7  paper/main.tex
```

Scope: the five edits applied after audit/reports/claims-check-4.md (P4 must-fix; cosmetic H2, P6, P7, Q-g), read inside the whole `git diff HEAD -- paper/main.tex` pass. Read-only apart from this file. No Lean build, no Python. Checked against: main.tex Theorems A–D (L94–130), Hypotheses paragraph (L88–92), §11 setup, Theorem 11.1 and Interpretation (L1040–1068), Appendix A.9 "Interfaces to the two scalar uses", paragraph "The Paley example" (L1374), bibliography entry `survey` (L1571), audit/reports/citations.md (Q5, B9), build/main.aux; paper/main.pdf through `pdftotext -layout`.

Labels: aux gives `eq:S` → (S), page 2; `cor:dct` → 10.1; `thm:tworows` → 11.1; `app:interfaces` → A.9. paper/main.pdf is byte-identical to build/main.pdf, has the same mtime as main.tex (08:20), and contains all five new wordings (PDF text lines 81, 94–96, 176–185). `grep -c '??'` on the pdftotext output: 0.

## Per-item table

| ID | text | outcome | evidence | must-fix? |
|---|---|---|---|---|
| E1 | "while the other fails with probability tending to one even when the distinguished rows of both prescriptions, three rows in all, are measured." | CONFIRMED; fixes P4 | Thm 11.1 compares split pair (f, fz) and mixed pair (f, g), and its last sentence says "Even conditional on observing all three named rows f, fz, g, the limits are one and zero". The union of the pairs is {f, fz, g}, and these are three distinct rows of H = B⊗W: f⊗(1,1), f⊗(1,−1), g⊗(1,1). The sentence names no row, so the forward reference is gone. It is consistent with the preceding clause ("whenever both distinguished rows are measured", the conditional limit 1) and with Theorem D's "conditional on measuring both distinguished rows". | no |
| E2 | "Besides the two named families, Theorems A and B allow real orthogonal matrices satisfying … (S)" | CONFIRMED; fixes H2 | Theorem A: "or more generally real orthogonal matrices satisfying (S)". Theorem B: "Let U satisfy (S)". Theorems C and D say "normalized real Hadamard matrices" / "a Hadamard matrix", so they are correctly left out. "The two named families" refers back to the previous paragraph ("a normalized real Hadamard matrix or … the orthonormal DCT-II"). Both families satisfy (S), so "besides" is accurate. | no |
| E3 | "Beyond one exceptional row, the correlations therefore do not fix recovery; in this example the difference comes from how the rows of the matrix multiply." | CONFIRMED; fixes P7 | "Therefore" now supports only what Theorem D proves: equal correlation data, different thresholds (Thm 11.1, b_W − b_P < 0). The row-product attribution is now limited to "in this example", which matches §11 Interpretation ("They differ in the product of the two marked rows"; "leaves a general classification of multiplication operators open"). "The correlations" understates what is matched (pattern frequencies and support masses too), and the weaker claim is still true. Cosmetic: the previous sentence already says "The difference lies in the product of the two exceptional rows", so the attribution now appears twice in a row (see C2). | no |
| E4 | "multiplying by it permutes the rows of H in one case and gives each remaining base row correlations of order n^{-1/2} with every base row in the other." | CONFIRMED; fixes P6; no symbol clash | §11 Interpretation: multiplying a base sign row outside {0, f, g} by fg "gives correlations O(m^{-1/2}) with every base row … (the equal-row case is zero)". A.9 "The Paley example" proves this with Weil, \|Σχ(P)\| ≤ (d−1)√p for d ≤ 4, plus O(1) changes from the exceptional entries. In §11, m = p+1 is the base order and n = 2m, so O(m^{-1/2}) = O(n^{-1/2}). In §1, m is the number of measured rows and n is the matrix order ("For a real orthogonal matrix U of order n", L88), so writing n avoids the clash. "Remaining" correctly excludes f, g and the constant row: fg·f = g is itself a base row. The split half (z permutes the rows of H) was CONFIRMED as P5 in claims-check-4. Cosmetic: the body has a one-sided bound, and the equal-row correlation is zero, so "of order" must be read as "O(·)", not "≍" (see C1). | no |
| E5 | "(Q3) Maleki et al., in a 2026 survey, for semi-random designs, where '…': '…'" | CONFIRMED; fixes Q-g | Bib `survey`: Maleki et al., "High-dimensional statistics: reflections on progress and open problems", arXiv:2605.05076v2 (2026). citations.md B9 (authors, title, year match) and Q5 (p.30, §4.5.3 "Semi-Random Designs", both quotations verbatim). The quoted text and the pinpoint `[p.~30]` are unchanged. Calling it a survey matches README and citations.md. "These sources" (L18) now has an introduced referent for the survey. | no |
| W1 | The whole paragraph before Theorem D, read in the PDF (text lines 173–186) | CONFIRMED, reads correctly | Order: question → "Theorem D answers no" → what agrees → all-or-nothing outcome (E1) → mechanism (E4) → consequence (E3) → r^8 gap → pointer to Thm 11.1. Each claim matches Theorem D or Thm 11.1 as above. "In one case … in the other" resolves "the product of the two exceptional rows" per prescription. The r^8 claim was P8, CONFIRMED in claims-check-4. Two minor stylistic points: C2 (the repeated attribution) and C3. C3 is in text from the earlier pass, not from these five edits: "base row" appears before the Paley factor is introduced. Theorem D, one line later, introduces "a Paley matrix B" but never says "base". | no |
| W2 | PDF has no unresolved references | CONFIRMED | `pdftotext -layout paper/main.pdf` → 0 occurrences of "??"; paper/main.pdf = build/main.pdf (cmp), and it contains the five new wordings. | no |

## Cosmetic (optional)

- **C1 (E4).** "correlations of order $n^{-1/2}$" → "correlations at most of order $n^{-1/2}$" (or "$O(n^{-1/2})$"). This matches the one-sided body bound, and the equal-row correlation is zero.
- **C2 (E3/W1).** Two consecutive sentences make the row-product attribution. Option: "Beyond one exceptional row, the correlations therefore do not fix recovery, at least in this example; what separates the two cases is how the rows multiply." Or simply end the sentence after "do not fix recovery", since the previous sentence already names the product.
- **C3 (W1, from the earlier pass).** "base row" is used before the Paley factor appears. Option: "each remaining row of the Paley factor correlations … with every row of the Paley factor", or keep "base row" and add "(rows of the Paley factor $B$ of Theorem D)". The same paragraph's "$H$" is also first defined in Theorem D, so readers already resolve one forward symbol here. This is a style choice, not an error.

Claims-check-4 cosmetic items not addressed by this pass (left as optional, not counted): H9 (B for both U^{∘2} and the Paley matrix in Section 1), Q-c (Q1 "the discrepancy they highlight" without an anchor), G1 (README pointer to §4.3; README was not in scope here).

```
MUST-FIX: 0
COSMETIC: 3
COVERAGE: 7/7
VERDICT: CLEAN
```
