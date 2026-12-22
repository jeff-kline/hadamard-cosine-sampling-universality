# Writing log: paper/main.tex · 21 December 2026

Writer: claude-opus-5-5, harness reasoning effort 15. No Python, no numerical experiments, no Git operations. Network use: arXiv abstract pages of 0906.2530, 1303.6672, 2208.02753, 2604.11729, 2605.05076v2 and 2612.01557, read only to copy titles and author lists.

Files written: `paper/main.tex` (1478 lines), `Makefile`, this log. Build output `build/main.pdf`, copied to `paper/main.pdf` by `make paper`.

## Build

`make paper PDFLATEX=/opt/local/bin/pdflatex` (TeX Live 2021, pdfTeX 1.40.22). **51 pages.** The final log has no LaTeX warnings, no undefined references or citations, and no overfull or underfull boxes (checked with `grep -nE 'Warning|Error|Overfull|Underfull|^!' build/main.log`, empty). Default fonts; no lmodern, no T1 fontenc. `SOURCE_DATE_EPOCH` is 1797876000 (21 December 2026, 18:00 UTC), three days after the model Makefile's value.

## Source map

| Paper | Source |
|---|---|
| Title, abstract | audit/draft-prose-2026-12-21.md, title A and abstract as drafted (unapproved; one place each: `\title`, `\hypersetup` pdftitle and the running head carry the title) |
| §1 Introduction | README (main result, scope, attribution); quotations from the related-work draft; Theorems A–D summarize 06 + 11.1, 03 + 08, 07 §1, 13.1 |
| §2 Setting | README main result and (S); 02 opening; 06 opening; 06 §6.3 for (2.4) stationarity; README scope paragraph |
| §3.1 Tensors and evaluation | 01 (all); Lemma 3.1 is correction 2 |
| §3.2 Reusing one mask | 02 (all); collision cases are correction 1 |
| §4 Fixed computations | 03 §§3.1–3.4, including the two-step remark |
| §5 Spectral bound | 04 (all) |
| §6 Reserve repair | 05 §§1–5 |
| §7 Basis pursuit | 06 §§6.1–6.5 |
| §8 One exceptional row | 07 §§1–5 |
| §9 Regression and LASSO | 08 §§1–7 |
| §10 DCT-II | 11 §§11.1–11.2 with the table |
| §11 Two exceptional rows | 13 §13.1, 13.6 last two paragraphs (interpretation) |
| §12 Open problems | README closing paragraph, 08 §1, 13 §13.1 conclusion, 12 §9 mixed paragraph |
| Appendix A | 12 §§1–9 |
| Appendix B | 13 §§13.2–13.6 |
| Role of AI | model paper, verbatim |

## Corrections

| # | Correction | Where it landed (main.tex lines) |
|---|---|---|
| 1 | Enumerate inherited-collision cases of (2.4) | 275–303: cases (a1) collision inside one copy, (a2) collision across copies, (b) Parseval for $Y$, (c1) inherited collision in $e_a\otimes Y_a^j$, (c2) collision with the new label (bound $(d+1)\|D_aY^j_{a,d}\|_*^2$), (d) orthogonality in the first leg; worked case $j=2$ as Remark 3.4, lines 305–307 |
| 2 | Pairing-merge step as a lemma | Lemma 3.1, lines 162–174; used in the Evaluation lemma proof, lines 205–211, and in Appendix A.3, lines 1141–1147 |
| 3 | §11.2 constants depend on $L$ as well as $K$ | line 961 ("depend on both $K$ and $L$") |
| 4 | Omitted-row failures strict also at $r=1$ | Theorem 8.1 statement, lines 717–723; the three cases $\rho<1/2$, $\rho=1/2$, $\rho>1/2$ are collected at the end of the continuity paragraph, line 789 |
| 5 | Replace "channels §3" and "unified §3" | Appendix A.9, lines 1302–1308: facts (i) $B\diag(s)B^\top=\rho I+o(1)$ and (ii) nonconstant normalized coefficients of $s\epsilon$ vanish, each proved from the Hoeffding/union-bound paragraph (line 1300) and the §11 construction; the mixed heading is now "Mixed interface", line 1309 (its content needed no external fact) |
| 6 | Remove overloads (s, h, A, G, D, F) in Ch. 12–13; notation table | Table 1, lines 1030–1060; renames throughout lines 1026–1455 (see below) |
| 7 | Credit Jiang Thm 1.1 and Jiang–Xu Thm 4.1 for the known edge | line 108 (introduction) and line 437 (opening of §5); the proof is stated not to use them; method credit to Jiang–Xu §5 retained from the source |
| 8 | Cite ALMT Theorem II and Proposition 4.5 | line 64 (introduction), 108, 697 (§7.5), 828 (§8.5 statistical dimension), bibliography line 1467 |

Renames for correction 6. Basis size $s\to|\Phi|$; slice size $s_a\to\mathrm{sl}_a$; derivative $D_v\to\nabla_v$ (positive diagonal $D$ kept); $A^k_{ac}\to\Gamma^k_{ac}$; $H_{\alpha\beta}\to\Upsilon_{\alpha\beta}$; horizon $H\to\bar h$ (time $h$ kept; $H=B\otimes W$ kept); prescribed pattern $A\to\mathcal I$; Lipschitz constant $L\to\mathsf L$; crossed-term factors $P,Q\to\mathsf P,\mathsf Q$; marked rows $h_1,h_2\to\omega_1,\omega_2$; §13.6 asymmetry $h\to\psi$; $A(t),B_2(t),G(t)\to\Theta,\Theta_2,\Xi$; $A=b(1-b)\to\varsigma$, $A_0\to\varsigma_0$; $F=4\alpha\beta/b_0^2\to\Omega$; residual $k\to\mathsf k$; differentials $d_j,z_j\to\dot D_j,\dot t_j$; scale deviations $z_j\to\zeta_j$; $z=\frac12\log(t_1/t_2)\to\xi$; $L=\log(x_1/x_2)\to\mathsf L$. The local input function $Y$ is kept, with the source's own disclaimer, now in Table 1.

Minor renames in the main text, to avoid clashes with $U$, $B$, $L$ of (S) and the support bit: $\mathcal L$ for the revealed span (§4.2) and $w^\perp$ (§8.5); $\mathsf B$ for the beta variable (§4.2) and the support level (§7.3); $\mathcal J,\mathcal T$ in Remark 4.1; $\mathcal U=L_dH^\top$ and $\mathcal N$ in §6; $\mathcal R$ for $a\mapsto n-a$ (§10); $\mathsf s$ for the LASSO subgradient and $\sigma_0$ for the noise level (§9); $\mathcal D,\mathcal K$ for the cones (§8.5).

## WRITING-FLAGs

None. No proof step needed more than the source and the listed corrections. Correction 5 needed only the Hoeffding/union-bound paragraph of 12 §9 and the sign construction of 13 §13.1 (independent signs with channel-constant means, fixed along a summable sequence; uniform support independent of the signs).

## Editorial changes that are not corrections

- Process history removed: the attribution of the swap obstruction in 05 §5 (the obstruction is kept, unattributed); the 05 §1 sentence naming an earlier proof route now reads "Alternatively one may invoke"; the 07 §3 reference to an earlier double-limit proof now points to §7.3; README sentences about the review process and source chapter numbering dropped.
- Theorems A–D and the two closing sentences of §§4.4 and 9.7 that assemble Theorem B are new summary prose over source statements; they assert nothing beyond the README table and the chapter statements.
- §2 "Scope" and the remarks after Theorem A transcribe the README's quantifier and scope remarks.
- The Weil bound is named, as in the source, with no bibliography entry: neither the source nor the related-work draft supplies one. The author may want a standard reference.
- The Role of AI paragraph is verbatim from the model; it mentions "computer verification" and "certificates", which this paper does not have. Left verbatim as instructed; the author should decide.
- The title appears in three places (`\title`, pdftitle, running head short form).

## Citations

Included: ALMT, Chen–Zhang–Ji–Dong–Liu, Donoho–Tanner, Dudeja–Sen–Lu, Gorini–Jones–Kunisky–Pesenti, Jiang, Jiang–Xu, Kline (version DOI 10.5281/zenodo.25382985), Maleki et al. survey. Titles and authors of the arXiv entries were copied from their arXiv abstract pages on 21 December 2026; Jiang, Jiang–Xu and Kline entries copied from the model paper's bibliography.

Unchecked or partly checked:
- **Jiang–Xu** (Theorem 4.1, §5): marked unchecked in the related-work draft; I did not open the source.
- **ALMT** Theorem II and Proposition 4.5: the related-work draft marks the theorem number unchecked; the source cites both with page links (pp. 8, 17). Journal data omitted because the arXiv page lists none.
- **Dudeja–Sen–Lu** journal reference "IEEE Trans. Inform. Theory (2024)": from the related-work draft; the arXiv page lists no journal reference. Volume and pages not given.
- Quotations from Donoho–Tanner (§1.1, p. 45), Dudeja–Sen–Lu (p. 42), Gorini–Jones–Kunisky–Pesenti (p. 9) and the survey (p. 30): copied from the related-work draft, where they are recorded as checked against the primary sources; not rechecked here. The survey page number comes from the source README link.
- Donoho–Tanner journal data (Philos. Trans. R. Soc. A 367 (2009) 4273–4293): DOI confirmed from the arXiv page; volume and pages from memory.
- Chen et al. pp. 6–9, DSL Theorems 1 and 3, pp. 9, 40–42: from the source README and chapters; not opened.

Not included (unchecked in the draft and not needed): Bayati–Lelarge–Montanari, Oymak–Tropp, Stojnic, Anderson–Farrell, Monajemi et al., Wang–Zhong–Fan, Kabashima–Vehkaperä–Chatterjee, spatially coupled orthogonal sensing.
