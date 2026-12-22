# Fix log, lane 1 · 21 December 2026

Brief: audit/FIX-BRIEF-1.md. Agent: Claude Opus 5.5 (claude-opus-5-5), reasoning effort 15 (low), run as a subagent.

- Input main.tex sha256 d011c734aa7a113574a6c63065a90362577b7fa883eeaa875288b3c8bc6e301c (matches AUDITED-DRAFT.sha256). Input main.pdf sha256 6ff72dff817f9b9ff39382b0740a080a63b82d3b3dbf329e9e4dcf1545d1b157.
- Output main.tex sha256 8a88b7c4c1253a453e481d77b36bd8419d8e8d41ff030ad553b4b2742523c23e. Output main.pdf sha256 8f726e42d28e48eba3acc67ea4de267c85102d8ff98e045797106870b775ec50 (= build/main.pdf).
- Build: `make paper PDFLATEX=/opt/local/bin/pdflatex`, exit 0. build/main.log has zero warnings, no overfull or underfull boxes and no undefined references. `pdftotext paper/main.pdf -` contains no "??". 53 pages (the input built to 51).
- No Python, no Git. Network: one Crossref fetch, for the Paley bibliographic data. Nothing under private/ was opened. Title, abstract and the Role of AI paragraph are unchanged; the diff touches none of lines 46–61 or the Role of AI lines.
- Line numbers: "before" refers to the input file and "after" to the output file. The exact old and new text of every change is in the diff at the end.

## Items

| # | Item | Before → after lines | Change |
|---|---|---|---|
| 1 | Thm B(ii) model | 90 → 90; 936 → 936; 850 → 850 | Thm B(ii) now states the model: $A$ = sampled rows, $y=Ax+\sigma_0\varepsilon$, i.i.d. finite-second-moment $x$, independent standard Gaussian $\varepsilon$, fixed $\sigma_0\ge0$; one fixed proper closed strongly convex scalar $J$ applied to every coordinate; fixed $\lambda>0$ for the LASSO; converse prefixed "Conversely". "Separable" is gone. The closing sentence of §9.7 now restates this model and points to §9.1, which has a new label `sec:claims`. Matches source 08 §1. |
| 2 | Credit, l.108 and l.437 | — | Replaced by item 9. |
| 3 | Dependencies | 110 → 110 | The failure sides "do not use the spectral bound of Section 5"; for Thm A they use only §§3–4 and the §7 witness; Thm D's failure side also uses the channel lemma of App. A; Thm C's failure on inclusion at $r=1$ uses the empty-support repair of §6.5 (`sec:counts`). Supported by README rows 6–7 and source 07 l.3. |
| 4 | §9.5 reference | 914 → 914; 868, 877 → 868, 877 | "by the two preceding subsections" → "by Sections 9.2 and 9.3". New labels `sec:contractive` and `sec:haarbounds`. Source 08 §5 says "by §§2–3". |
| 5a | Lemma 3.1 index set | 163 → 163 | "legs indexed by $[n]$" → "legs whose labels range over a common finite set". |
| 5b | 𝖫 overload | 1280, 1282 → 1288, 1290 | The Lipschitz constant in §A.8 is renamed $\operatorname{Lip}$ (2 occurrences). 𝖫 now means only $\log(x_1/x_2)$ in §B.5. Before the edit, `Lip` did not occur in the file, and 𝖫 occurred only at these 6 places. |
| 5c | Table 1 Θ row | 1056 → 1064 | The row now defines the functions directly: $p_0=1-\rho$, $\Theta(t)=p_0\PP(\lvert tZ\rvert<1)$, $\Theta_2(t)=p_0\E[Z^2\one_{\lvert tZ\rvert<1}]$, $\Xi(t)=\rho+p_0\E\clip_1(tZ)^2$ (copied from l.1382 / new l.1390). |
| 5d | Table 1 missing symbols | new rows 1050–1053, 1059–1061, 1063 | Added: $\eta_m$ (§A.5); $\mathsf P_{ac},\mathsf Q_{ca}$ (§A.7); $\sigma_{jh}$ and $\sigma=\theta Dt$, flagged as not the sign vector of §2; $\operatorname{Lip}$ (§A.8); $\mathsf k$ (§B.1); $\mathcal P$ of §B.2, flagged as unrelated to $\cP$ of §3; $\dot D_j,\dot t_j,\zeta_j$ (§B.4); $\mathsf L,\xi$ (§B.5), flagged as not $\xi_a$ of §3. Each definition was copied from its point of use. |
| 5d′ | Table 1 Π row (incidental) | 1047 → 1047 | "written $\cP$ in Section 3" → "the analogue of $\cP$ of Section 3, which keeps tuples with distinct labels" (audit row "Table 1, Π row"). Without this change, Table 1 would have given two conflicting glosses for $\cP$ once the §B.2 row was added. |
| 5e | §8.4 renames | 799–817 → 799–817 | Disagreement set $J_n$ → $\mathcal A_n$ (10 occurrences, l.799, 807, 809, 811, 815, 817). Truncation level $L$ → $M$ (10 occurrences, all on l.807). Before the edit, neither $\mathcal A$ nor $M$ occurred in §§7–8. |
| 6 | §6.5 reference | 604 → 604; 504 → 504 | "by Proposition~\ref{prop:gap}" → "by the transfers of Section 5.4"; new label `sec:transfers`. Source 05 says "by Chapter 4", and the fixed-count transfer is in §5.4. |
| 7 | GJKP | 66, 68, 108 → same | Intro: Thm 1.6 is described exactly: symmetric delocalized orthogonal matrices, motivated by Walsh–Hadamard, DST and DCT, after puncturing (conjugation by the projection orthogonal to $\one$) have the traffic distribution, and hence the first-order-method dynamics, of the *regular* random orthogonal model, a punctured ROM. The quote is introduced with its referent (AMP divergence) and followed by "Their proposal thus concerns the divergence of first-order methods". Page p.9 → p.6. Line 68 adds: "For row-sampled projections it proves the criterion corresponding to the alignment mechanism proposed by GJKP, both for fixed computations and for basis pursuit." In the credit paragraph, GJKP's proposal concerns the divergence of first-order methods [p.6], with the r-ROM dynamics after puncturing [Thm 1.6]; the contribution here is the corresponding criterion for row-sampled projections, fixed computations and basis pursuit. |
| 7′ | Page convention | — | Checked: every other page citation (ALMT pp.8, 17; DT pp.20, 45; DSL pp.9, 40–42; survey p.30; CZJDL pp.6–9) has the same PDF and printed number. GJKP p.6 is printed (PDF p.9). The paper now uses printed pages throughout, so no convention note was added. |
| 8 | DSL | 66, 108 → same | "identify … as the source of the observed deviations for unsigned Hadamard and DCT designs" is replaced by: their elastic-net simulations with the unsigned spikes-plus-Hadamard and randomly row-subsampled DCT designs deviated from universality; they suggested the all-ones action as "one possible explanation", and a centered-signal simulation gave "some evidence for our hypothesis" [§6 and Figure 2] (verbatim fragments, pp.41–42). Theorem numbers: Thm 1 for sign-invariant regression designs, Thm 3 for general first-order methods. Credit paragraph: "DSL Thm 3 can be applied" (per citation audit C11), and §6 "offered … as one possible explanation". The p.42 quotation is kept verbatim. |
| 9 | Jiang; Jiang–Xu | 108, 437 → same | Both places now say: proved before this work by Jiang [Thm 1.1] for exactly flat matrices, and by Jiang and Xu [Thm 4.1], who extend Jiang's walk counting to deterministic projections with entries within $Cn^{-1/2+\tau}$ of $b\cdot I$; applied conditionally on the row mask, JX already gives the bound of §5 for entries $\le K/\sqrt n$, with a stronger tail; §5 gives a self-contained proof, which our results use and which does not use theirs. Neither is called earlier than the other. I wrote $n$ for JX's $N$ (dimension). In l.108 I added their $\tau=2^{-15}$ (jx.tex: $\tau=1/32768$) so that it is not confused with the Gaussian minimizer $\tau$. |
| 10 | DT | 64 → 64 | "They also reported 'lack of fit at the Hadamard ensembles' [p.45]" → "Their experiments supported universality for the structured ensembles they studied: they modelled the discrepancies they found at small problem sizes, including those of the Hadamard ensembles, as transient effects, and judged them 'consistent with the weak universality hypothesis' [p.20 and §5.8]". The quotation is verbatim from p.20; transients are in §5.8.3–5.8.4, p.45. The §1.1 question is kept. Line 68 adds "by characterizing which sign patterns of the signal retain the Gaussian transition". |
| 11 | Bibliography | 1467, 1470 → 1475, 1478; new 1484–1485; cites 108, 989, 1311 → 108, 989, 1319 | ALMT: Inf. Inference 3(3):224–294, 2014, doi:10.1093/imaiai/iau005, plus a note that page and theorem numbers refer to the arXiv version. DSL: IEEE Trans. Inform. Theory 70(11):7923–7951, 2024, doi:10.1109/TIT.2024.3458953, with the journal title "Spectral universality **in** regularized …" (checked in the Crossref file cites/cr/dsl.json) and a note that the arXiv v3 title reads "of" and that pinpoints refer to arXiv v3. New entries: Paley, J. Math. Phys. 12 (1933) 311–320, doi:10.1002/sapm1933121311 (Crossref fetched: title, volume, pages, author); Weil, Proc. Natl. Acad. Sci. USA 34(5) (1948) 204–207, doi:10.1073/pnas.34.5.204 (cites/cr/weil.json). \cite{Paley} is at the Paley definition (§11 "The matrix"). \cite{Weil} is in the credit paragraph and at the use in §A.9. |
| 12 | "unsigned Hadamard … designs" | 66 | Corrected under item 8. The GJKP benchmark is named as the regular (punctured) random orthogonal model under item 7. |

## Not done, partly done, or left for the author

- **Weil, multiplicative-character form.** As the brief instructs, I cited Weil (1948) alone. I did not verify the Lidl–Niederreiter Thm 5.41 or Iwaniec–Kowalski Thm 11.23 numbers, so I cited neither book. I also did not read the PNAS note, so it is unchecked whether it states the exact form used in §A.9, $\lvert\sum\chi(P(x))\rvert\le(d-1)\sqrt p$. A textbook pinpoint is still advisable.
- **$J_n(\tau,c)$ in §8.5 (l.840)** still shares a letter with $J_n=\one\one^\top/n$. The brief limits the rename to §8.4. Because it carries arguments, the two are distinguishable.
- **The abstract** still contains the statements the citation audit flags: "reported departures for Hadamard ensembles" (DT), "traced such departures" (DSL) and "This proves, for basis pursuit, the proposal of GJKP … causes the departures". The abstract awaits the author. The body now contradicts those phrasings, so the abstract must change before release.
- **The Role of AI paragraph** still mentions computer verification and certificates. It awaits the author and was not touched.

## Build fix (not an item)

The first rebuild had 4 pdfTeX "destination with the same identifier (name{equation.2.1})" warnings. The input already had this warning: building the input file in a scratch folder gave 1 such line. The cause is the amsmath `\tag{S}` inside a numbered `equation` under hyperref, so (S) and (1) received the same anchor. I changed l.119–121 from `\begin{equation}\label{eq:S} … \tag{S} \end{equation}` to `\begin{equation*} … \tag{S}\label{eq:S} \end{equation*}`. Result: zero warnings. A label-by-label comparison of the input and output aux files shows every equation, section, theorem and table number unchanged. The only differences are the four new labels: sec:claims 9.1, sec:contractive 9.2, sec:haarbounds 9.3 and sec:transfers 5.4.

## Exact diff (input → output)

The block below is `diff` output, appended mechanically.

```
64c64
< Basis pursuit recovers a sparse vector $x\in\R^n$ from $m$ linear measurements $y=Ax$ by minimizing $\|u\|_1$ subject to $Au=y$. For a matrix $A$ with independent standard Gaussian entries, write $\rho=k/n$ for the density of the support of $x$ and $\delta=m/n$ for the sampling density. As $n\to\infty$ at fixed $(\rho,\delta)$, recovery succeeds with probability tending to one above a curve $\delta=\Delta(\rho)$ and fails with probability tending to one below it; see Amelunxen, Lotz, McCoy and Tropp~\cite[Theorem~II and Proposition~4.5]{ALMT} and Section~\ref{sec:setting}. Donoho and Tanner observed experimentally that many structured ensembles, among them randomly chosen rows of Hadamard and discrete cosine matrices, follow the same curve, and posed the problem: ``Characterize the universality class containing the standard Gaussian''~\cite[$\S$1.1]{DT}. They also reported ``lack of fit at the Hadamard ensembles''~\cite[p.~45]{DT}.
---
> Basis pursuit recovers a sparse vector $x\in\R^n$ from $m$ linear measurements $y=Ax$ by minimizing $\|u\|_1$ subject to $Au=y$. For a matrix $A$ with independent standard Gaussian entries, write $\rho=k/n$ for the density of the support of $x$ and $\delta=m/n$ for the sampling density. As $n\to\infty$ at fixed $(\rho,\delta)$, recovery succeeds with probability tending to one above a curve $\delta=\Delta(\rho)$ and fails with probability tending to one below it; see Amelunxen, Lotz, McCoy and Tropp~\cite[Theorem~II and Proposition~4.5]{ALMT} and Section~\ref{sec:setting}. Donoho and Tanner observed experimentally that many structured ensembles, among them randomly chosen rows of Hadamard and discrete cosine matrices, follow the same curve, and posed the problem: ``Characterize the universality class containing the standard Gaussian''~\cite[$\S$1.1]{DT}. Their experiments supported universality for the structured ensembles they studied: they modelled the discrepancies they found at small problem sizes, including those of the Hadamard ensembles, as transient effects, and judged them ``consistent with the weak universality hypothesis''~\cite[p.~20 and $\S$5.8]{DT}.
66c66
< Dudeja, Sen and Lu~\cite[Theorem~3]{DSL} proved universality for designs made sign-invariant by random signs. In their $\S$6 they identify the action of the transform on the all-ones vector as the source of the observed deviations for unsigned Hadamard and DCT designs, and write: ``An important direction for future work is to understand if the discrepancy highlighted in (90) and (91) is the only obstacle to universality. Furthermore, obtaining a universality result that replaces the sign invariance assumption with easily verifiable deterministic conditions on the sensing matrix and the signal vector would also be interesting''~\cite[p.~42]{DSL}. Gorini, Jones, Kunisky and Pesenti~\cite{GJKP} proved that deterministic Walsh--Hadamard, DCT and DST matrices, after the all-ones direction is projected out, give the dynamics of first-order methods of the random orthogonal model, and write: ``We propose, and our results corroborate, that it is precisely alignment with the all-ones vector that causes this behavior''~\cite[p.~9]{GJKP}. The 2026 survey of Maleki et al.\ records that ``Existing results are restricted to strongly convex M-estimators, which precludes the popular LASSO estimator'' and asks ``Can we analyze convex M-estimators that are not strongly convex?''~\cite[p.~30]{survey}.
---
> Dudeja, Sen and Lu proved universality for regression designs made sign-invariant by random signs~\cite[Theorem~1]{DSL}, and for general first-order methods driven by such sign-randomized matrices~\cite[Theorem~3]{DSL}. In their elastic-net simulations the unsigned versions of a spikes-plus-Hadamard design and of a randomly row-subsampled DCT design deviated from universality. They suggested the action of these matrices on the all-ones vector as ``one possible explanation'', and a simulation with a centered signal gave ``some evidence for our hypothesis''~\cite[$\S$6 and Figure~2]{DSL}. They write: ``An important direction for future work is to understand if the discrepancy highlighted in (90) and (91) is the only obstacle to universality. Furthermore, obtaining a universality result that replaces the sign invariance assumption with easily verifiable deterministic conditions on the sensing matrix and the signal vector would also be interesting''~\cite[p.~42]{DSL}. Gorini, Jones, Kunisky and Pesenti~\cite[Theorem~1.6]{GJKP} proved that symmetric orthogonal matrices with delocalized entries, motivated by Walsh--Hadamard, discrete sine and discrete cosine transform matrices, have after puncturing (conjugation by the projection orthogonal to the all-ones vector) the traffic distribution, and hence the first-order-method dynamics, of the regular random orthogonal model, a punctured version of the random orthogonal model. Noting that approximate message passing often diverges with such structured matrices, they write: ``We propose, and our results corroborate, that it is precisely alignment with the all-ones vector that causes this behavior''~\cite[p.~6]{GJKP}. Their proposal thus concerns the divergence of first-order methods. The 2026 survey of Maleki et al.\ records that ``Existing results are restricted to strongly convex M-estimators, which precludes the popular LASSO estimator'' and asks ``Can we analyze convex M-estimators that are not strongly convex?''~\cite[p.~30]{survey}.
68c68
< This paper answers the first two questions for basis pursuit with randomly sampled rows of a normalized real Hadamard matrix or of the orthonormal DCT-II, and addresses part of the third. The condition concerns the matrix and the sign pattern of the signal only. For a sign vector $\sigma\in\{-1,1\}^n$ fixed before sampling, put
---
> This paper answers the first two questions for basis pursuit with randomly sampled rows of a normalized real Hadamard matrix or of the orthonormal DCT-II, by characterizing which sign patterns of the signal retain the Gaussian transition, and addresses part of the third. For row-sampled projections it proves the criterion corresponding to the alignment mechanism proposed by Gorini, Jones, Kunisky and Pesenti, both for fixed computations and for basis pursuit. The condition concerns the matrix and the sign pattern of the signal only. For a sign vector $\sigma\in\{-1,1\}^n$ fixed before sampling, put
90c90
< \item[(ii)] If $\|U\one\|_\infty/\sqrt n\to0$, then for noisy regression with sampled rows of $U$ the solution with any fixed strongly convex separable penalty has the rotated-projection limiting empirical law, and the ordinary LASSO has the rotated-projection limits of its optimal value, fitted values, in-sample prediction error and normalized $\ell_1$ norm. Matching the rotated coefficient risk for all ridge examples forces $\|U\one\|_\infty/\sqrt n\to0$.
---
> \item[(ii)] Let $A$ consist of the sampled rows of $U$ and observe $y=Ax+\sigma_0\varepsilon$, where $x$ has i.i.d.\ real entries of finite second moment, $\varepsilon$ is an independent standard Gaussian vector and the noise level $\sigma_0\ge0$ is fixed. If $\|U\one\|_\infty/\sqrt n\to0$, then for one fixed proper closed strongly convex scalar function $J$, applied to every coordinate, the minimizer of $\frac12\|Au-y\|^2+\sum_iJ(u_i)$ has the rotated-projection limiting empirical law; and for fixed $\lambda>0$ the ordinary LASSO has the rotated-projection limits of its optimal value, fitted values, in-sample prediction error and normalized $\ell_1$ norm. Conversely, matching the rotated coefficient risk for all ridge examples forces $\|U\one\|_\infty/\sqrt n\to0$.
108c108
< \sub{What is credited} The Gaussian transition at $\Delta$ is due to Amelunxen, Lotz, McCoy and Tropp~\cite[Theorem~II and Proposition~4.5]{ALMT}, and we use their statistical-dimension framework for the benchmark in Section~\ref{sec:geometry}. For exactly flat matrices, Dudeja, Sen and Lu~\cite[Theorem~3]{DSL} give an alternative identification with the Haar model via random signing; their signed and strongly convex comparison framework is~\cite[Theorem~1 and pp.~40--42]{DSL}. Their matrix norm convention on~\cite[p.~9]{DSL} is $\|Q\|_\infty=\max_{ij}|Q_{ij}|$. Dudeja, Sen and Lu~\cite[$\S$6]{DSL} and Gorini, Jones, Kunisky and Pesenti~\cite[p.~9]{GJKP} discuss the alignment mechanism; the contribution here is a proof of it for basis pursuit with sampled rows. The spectral bound of Section~\ref{sec:gap} is a known upper edge: Jiang~\cite[Theorem~1.1]{Ji} proved it for exactly flat matrices, and Jiang and Xu~\cite[Theorem~4.1]{JX} gave an earlier proof as well; our proof does not use these results, though its chain decomposition and matching method follow Jiang and Xu~\cite[$\S$5]{JX}. The diagonal case of the author's strong-freeness theorem~\cite[Corollary~3]{Kl} gives an alternative proof of the support gap. The reserve repair of Section~\ref{sec:repair} develops the independent row batches and clipping of Chen, Zhang, Ji, Dong and Liu~\cite[pp.~6--9]{CZJDL}. The character sum bound used in Appendix~\ref{app:channels} is the classical Weil bound.
---
> \sub{What is credited} The Gaussian transition at $\Delta$ is due to Amelunxen, Lotz, McCoy and Tropp~\cite[Theorem~II and Proposition~4.5]{ALMT}, and we use their statistical-dimension framework for the benchmark in Section~\ref{sec:geometry}. For exactly flat matrices with random column signs, Dudeja, Sen and Lu~\cite[Theorem~3]{DSL} can be applied to give an alternative identification with the Haar model; their signed and strongly convex comparison framework is~\cite[Theorem~1 and pp.~40--42]{DSL}. Their matrix norm convention on~\cite[p.~9]{DSL} is $\|Q\|_\infty=\max_{ij}|Q_{ij}|$. Gorini, Jones, Kunisky and Pesenti proposed alignment with the all-ones vector as the cause of the divergence of first-order methods~\cite[p.~6]{GJKP}, and proved that after puncturing the dynamics are those of the regular random orthogonal model~\cite[Theorem~1.6]{GJKP}; Dudeja, Sen and Lu~\cite[$\S$6]{DSL} offered the action on the all-ones vector as one possible explanation of their elastic-net deviations. The contribution here is a proof of the corresponding criterion for row-sampled projections, for fixed computations and for basis pursuit. The spectral bound of Section~\ref{sec:gap} is a known upper edge. It was proved before this work by Jiang~\cite[Theorem~1.1]{Ji} for exactly flat matrices, and by Jiang and Xu~\cite[Theorem~4.1]{JX}, who extend Jiang's walk counting to deterministic projections whose entries are within $Cn^{-1/2+\tau}$ of those of $b\cdot I$ in dimension $n$ (for their fixed $\tau=2^{-15}$). Applied conditionally on the row mask, the theorem of Jiang and Xu already gives the bound of Section~\ref{sec:gap} for entries bounded by $K/\sqrt n$, with a stronger tail. Section~\ref{sec:gap} gives a self-contained proof, which our results use; it does not use these results, though its chain decomposition and matching method follow Jiang and Xu~\cite[$\S$5]{JX}. The diagonal case of the author's strong-freeness theorem~\cite[Corollary~3]{Kl} gives an alternative proof of the support gap. The reserve repair of Section~\ref{sec:repair} develops the independent row batches and clipping of Chen, Zhang, Ji, Dong and Liu~\cite[pp.~6--9]{CZJDL}. The character sum bound used in Appendix~\ref{app:channels} is the classical Weil bound~\cite{Weil}.
110c110
< \sub{Dependencies} The success sides of Theorems~\ref{thm:A}, \ref{thm:C} and~\ref{thm:D} use the spectral bound of Section~\ref{sec:gap} and the reserve repair of Section~\ref{sec:repair}. The failure sides below the curves use only the tensor evaluation and the Haar comparison (Sections~\ref{sec:tensors} and~\ref{sec:computations}) and the fixed-time witness of Section~\ref{sec:recovery}. The necessity in Theorem~\ref{thm:A} uses only orthogonality. Theorem~\ref{thm:B} uses no spectral input: the LASSO part requires only the empty-support form of the reserve repair, proved directly in Section~\ref{sec:regression}. Sections~\ref{sec:gap} and~\ref{sec:repair} need only the entry bound $K/\sqrt n$. Theorems~\ref{thm:C} and~\ref{thm:D} require exact flatness, and Theorem~\ref{thm:D} uses Appendices~\ref{app:channels} and~\ref{app:separation}; the other results do not depend on them.
---
> \sub{Dependencies} The success sides of Theorems~\ref{thm:A}, \ref{thm:C} and~\ref{thm:D} use the spectral bound of Section~\ref{sec:gap} and the reserve repair of Section~\ref{sec:repair}. The failure sides below the curves do not use the spectral bound of Section~\ref{sec:gap}. For Theorem~\ref{thm:A} they use only the tensor evaluation and the Haar comparison (Sections~\ref{sec:tensors} and~\ref{sec:computations}) and the fixed-time witness of Section~\ref{sec:recovery}. The failure side of Theorem~\ref{thm:D} also uses the channel lemma of Appendix~\ref{app:channels}, and the failure of Theorem~\ref{thm:C} on inclusion at $r=1$ uses the empty-support repair of Section~\ref{sec:counts}. The necessity in Theorem~\ref{thm:A} uses only orthogonality. Theorem~\ref{thm:B} uses no spectral input: the LASSO part requires only the empty-support form of the reserve repair, proved directly in Section~\ref{sec:regression}. Sections~\ref{sec:gap} and~\ref{sec:repair} need only the entry bound $K/\sqrt n$. Theorems~\ref{thm:C} and~\ref{thm:D} require exact flatness, and Theorem~\ref{thm:D} uses Appendices~\ref{app:channels} and~\ref{app:separation}; the other results do not depend on them.
119,121c119,121
< \begin{equation}\label{eq:S}
<  \max_{a,i}|U_{ai}|\le K/\sqrt n,\qquad \|B-J_n\|_{\rm op}\le L/\sqrt n. \tag{S}
< \end{equation}
---
> \begin{equation*}
>  \max_{a,i}|U_{ai}|\le K/\sqrt n,\qquad \|B-J_n\|_{\rm op}\le L/\sqrt n. \tag{S}\label{eq:S}
> \end{equation*}
163c163
< Consider finitely many real tensors $C_1,\ldots,C_r$, each with finitely many legs indexed by $[n]$, and a pairing of all legs in which every leg is paired with a leg of a \emph{different} tensor. Contract each pair by summing over equal labels. Call the tensors vertices and the pairs edges.
---
> Consider finitely many real tensors $C_1,\ldots,C_r$, each with finitely many legs whose labels range over a common finite set, and a pairing of all legs in which every leg is paired with a leg of a \emph{different} tensor. Contract each pair by summing over equal labels. Call the tensors vertices and the pairs edges.
437c437
< The upper edge proved in this section is known. Jiang~\cite[Theorem~1.1]{Ji} proved it for random restrictions of exactly flat unitary matrices, and Jiang and Xu~\cite[Theorem~4.1]{JX} gave an earlier proof of it as well. The proof below does not use these results. It is a specialized direct proof under the entry bound $K/\sqrt n$. Its chain decomposition and matching method follow Jiang and Xu~\cite[$\S$5]{JX}, and related unrestricted contractions appear in~\cite{Kl}. Here a cumulant expansion for two \emph{independent} selectors makes all vertex labels unrestricted. We prove only the needed upper bound, and no convergence in a free product is invoked.
---
> The upper edge proved in this section is known. It was proved before this work by Jiang~\cite[Theorem~1.1]{Ji} for random restrictions of exactly flat unitary matrices, and by Jiang and Xu~\cite[Theorem~4.1]{JX}, who extend Jiang's walk counting to deterministic projections whose entries are within $Cn^{-1/2+\tau}$ of those of $b\cdot I$ in dimension $n$, for a small fixed $\tau>0$. Applied conditionally on the row mask, the theorem of Jiang and Xu already gives the bound of this section for entries bounded by $K/\sqrt n$, with a stronger tail. The proof below is self-contained, and it is the one our results use; it does not use these results. It is a specialized direct proof under the entry bound $K/\sqrt n$. Its chain decomposition and matching method follow Jiang and Xu~\cite[$\S$5]{JX}, and related unrestricted contractions appear in~\cite{Kl}. Here a cumulant expansion for two \emph{independent} selectors makes all vertex labels unrestricted. We prove only the needed upper bound, and no convergence in a free product is invoked.
504c504
< \subsection{Transfers}
---
> \subsection{Transfers}\label{sec:transfers}
604c604
< For an exact support count $k$ one may take the Bernoulli rate $k/n\to\rho$ and condition on that count. The fourth centered moment estimate gives total failure $O(D_nn^{-1+18/100})=o(n^{-1/2})$, absorbing constants uniformly on compact interior rates, so Stirling's formula suffices. The independent reserve remains independent. We use a Bernoulli base and pad the union with the reserve for fixed final measurement counts. The spectral gap also admits both counts fixed, by Proposition~\ref{prop:gap}. A prescribed base row bit costs a bounded factor. Requiring a particular reserve bit to be absent costs at most $1/(1-\beta)$ on its failure bound. These transfers do not condition on the reserve's entire count.
---
> For an exact support count $k$ one may take the Bernoulli rate $k/n\to\rho$ and condition on that count. The fourth centered moment estimate gives total failure $O(D_nn^{-1+18/100})=o(n^{-1/2})$, absorbing constants uniformly on compact interior rates, so Stirling's formula suffices. The independent reserve remains independent. We use a Bernoulli base and pad the union with the reserve for fixed final measurement counts. The spectral gap also admits both counts fixed, by the transfers of Section~\ref{sec:transfers}. A prescribed base row bit costs a bounded factor. Requiring a particular reserve bit to be absent costs at most $1/(1-\beta)$ on its failure bound. These transfers do not condition on the reserve's entire count.
799c799
< It lies strictly between $\rho$ and $\Delta$, by attainment and comparison at the positive signed optimizer. Change column signs to make the row exactly constant and positive. The signal signs now have a deterministic disagreement set $J_n$ of size $o(n)$. First construct the witnesses for all-positive signals. With $\tau$ denoting the one-sided minimizer, take
---
> It lies strictly between $\rho$ and $\Delta$, by attainment and comparison at the positive signed optimizer. Change column signs to make the row exactly constant and positive. The signal signs now have a deterministic disagreement set $\mathcal A_n$ of size $o(n)$. First construct the witnesses for all-positive signals. With $\tau$ denoting the one-sided minimizer, take
807c807
< \emph{Included success with disagreements.} To keep the size of the sign changes controlled, first truncate the off-support comparison below at $-L$. For any required normalized repair tolerance a fixed sufficiently large $L$ makes this cost arbitrarily small, by the empirical second-moment limit. Choose $L$ so that $L+\tau+u$ is positive and exceeds $(1+\nu)u$. Add $L$ to both the comparison and the approximate row witness. On $J_n\cap S$ change the prescribed comparison value from $L+\tau+u$ to its negative. The additional normalized error is at most $2(L+\tau+u)\sqrt{|J_n|/n}=o(1)$. Off the support the comparison lies between zero and $L+\tau-\nu u$. Apply the unscaled repair with a fixed absolute tolerance below half the original upper gap. The interpolation and reserve constants depend on this tolerance and on the normalized error, not on $L$. Divide by $L+\tau+u$. This ordering avoids multiplying exceptional entries by an uncontrolled $n$-dependent shift.
---
> \emph{Included success with disagreements.} To keep the size of the sign changes controlled, first truncate the off-support comparison below at $-M$. For any required normalized repair tolerance a fixed sufficiently large $M$ makes this cost arbitrarily small, by the empirical second-moment limit. Choose $M$ so that $M+\tau+u$ is positive and exceeds $(1+\nu)u$. Add $M$ to both the comparison and the approximate row witness. On $\mathcal A_n\cap S$ change the prescribed comparison value from $M+\tau+u$ to its negative. The additional normalized error is at most $2(M+\tau+u)\sqrt{|\mathcal A_n|/n}=o(1)$. Off the support the comparison lies between zero and $M+\tau-\nu u$. Apply the unscaled repair with a fixed absolute tolerance below half the original upper gap. The interpolation and reserve constants depend on this tolerance and on the normalized error, not on $M$. Divide by $M+\tau+u$. This ordering avoids multiplying exceptional entries by an uncontrolled $n$-dependent shift.
809c809
< \emph{Included failure, with or without disagreements.} Off $S$ the kernel comparison $h$ is at least $\nu u$. On $J_n\cap S$ replace its value by $\nu u$. This costs $o_{\PP}(1)$ in normalized norm, since convergence in empirical $W_2$ makes the squared mass on any vanishing fraction of sites negligible (truncate at a fixed level, then send that level to infinity). Empty-support repair from the unmeasured reserve with tolerance below $\nu u/2$ gives an exact kernel vector $y$ strictly positive off $S$ and on $J_n\cap S$. Its sum is zero. The actual derivative is therefore
---
> \emph{Included failure, with or without disagreements.} Off $S$ the kernel comparison $h$ is at least $\nu u$. On $\mathcal A_n\cap S$ replace its value by $\nu u$. This costs $o_{\PP}(1)$ in normalized norm, since convergence in empirical $W_2$ makes the squared mass on any vanishing fraction of sites negligible (truncate at a fixed level, then send that level to infinity). Empty-support repair from the unmeasured reserve with tolerance below $\nu u/2$ gives an exact kernel vector $y$ strictly positive off $S$ and on $\mathcal A_n\cap S$. Its sum is zero. The actual derivative is therefore
811c811
<  -2\sum_{i\in J_n\cap S}y_i.
---
>  -2\sum_{i\in \mathcal A_n\cap S}y_i.
815c815
<  \binom{n-|J_n|}{k}\Big/\binom nk+o(1).
---
>  \binom{n-|\mathcal A_n|}{k}\Big/\binom nk+o(1).
817c817
< It tends to $(1-\rho)^j$ for fixed $|J_n|=j$ and to zero if $|J_n|\to\infty$. The Bernoulli counterpart is $(1-\rho)^{|J_n|}+o(1)$ at a fixed rate.
---
> It tends to $(1-\rho)^j$ for fixed $|\mathcal A_n|=j$ and to zero if $|\mathcal A_n|\to\infty$. The Bernoulli counterpart is $(1-\rho)^{|\mathcal A_n|}+o(1)$ at a fixed rate.
850c850
< \subsection{Claims}
---
> \subsection{Claims}\label{sec:claims}
868c868
< \subsection{Contractive iterates}
---
> \subsection{Contractive iterates}\label{sec:contractive}
877c877
< \subsection{Bounds from the Haar model}
---
> \subsection{Bounds from the Haar model}\label{sec:haarbounds}
914c914
< Here $D$ is evaluated algebraically even before feasibility, and $V_{\alpha,\mathrm{base}}^\nn$ denotes the normalized elastic-net optimum. The norm of $p$ is bounded by $\|z\|_2$. Given $0<\gamma<1$, approximate $r=(1-\gamma)\alpha\hat u_\alpha$ by the reserve vector of Section~\ref{sec:smallreserve} with $t=\gamma\lambda$. The input has normalized norm at most $C\alpha$ with high probability for each fixed $\alpha$, by the two preceding subsections. Then
---
> Here $D$ is evaluated algebraically even before feasibility, and $V_{\alpha,\mathrm{base}}^\nn$ denotes the normalized elastic-net optimum. The norm of $p$ is bounded by $\|z\|_2$. Given $0<\gamma<1$, approximate $r=(1-\gamma)\alpha\hat u_\alpha$ by the reserve vector of Section~\ref{sec:smallreserve} with $t=\gamma\lambda$. The input has normalized norm at most $C\alpha$ with high probability for each fixed $\alpha$, by Sections~\ref{sec:contractive} and~\ref{sec:haarbounds}. Then
936c936
< Compare the three risks on common data. Convergence in probability of each to its Haar limit forces $m\to\delta$, since the slopes differ. Section~\ref{sec:calibrated} then forces diffuseness. This argument requires no centering of $x$. It gives no converse for the individual LASSO problem. Together with the preceding subsections this proves Theorem~\ref{thm:B}(ii).
---
> Compare the three risks on common data. Convergence in probability of each to its Haar limit forces $m\to\delta$, since the slopes differ. Section~\ref{sec:calibrated} then forces diffuseness. This argument requires no centering of $x$. It gives no converse for the individual LASSO problem. Together with the preceding subsections this proves Theorem~\ref{thm:B}(ii), in the model of Section~\ref{sec:claims}: one fixed proper closed strongly convex scalar penalty applied to every coordinate, an i.i.d.\ signal of finite second moment, independent Gaussian noise at a fixed level $\sigma_0\ge0$, and a fixed $\lambda>0$ for the LASSO.
989c989
< \sub{The matrix} Write $W$ for the normalized $2\times2$ Walsh matrix. For primes $p\equiv3\bmod4$ take a normalized Paley matrix $B$ of order $m=p+1$, with constant first row and distinct finite sign rows $f,g$; sign rows always have their normalization removed. For completeness one may take the bordered matrix with first row and column all ones and finite block $Q-I$, where $Q_{xy}=\chi(x-y)$ for the quadratic character $\chi$ of $\mathbb F_p$ with $\chi(0)=0$. Indeed $Q^\top=-Q$, $Q\one=0$ and $QQ^\top=pI-\one\one^\top$, by summing $\chi((x-y)/(x'-y))$ over $y\ne x'$ for distinct $x,x'$; this proves orthogonality after normalization. There are infinitely many such primes, since four times the product of any finite list of them, minus one, has a new prime divisor congruent to three modulo four. Set $H=B\otimes W$, $n=2m$, and let $z=(1,-1)$ on the two channels.
---
> \sub{The matrix} Write $W$ for the normalized $2\times2$ Walsh matrix. For primes $p\equiv3\bmod4$ take a normalized Paley matrix~\cite{Paley} $B$ of order $m=p+1$, with constant first row and distinct finite sign rows $f,g$; sign rows always have their normalization removed. For completeness one may take the bordered matrix with first row and column all ones and finite block $Q-I$, where $Q_{xy}=\chi(x-y)$ for the quadratic character $\chi$ of $\mathbb F_p$ with $\chi(0)=0$. Indeed $Q^\top=-Q$, $Q\one=0$ and $QQ^\top=pI-\one\one^\top$, by summing $\chi((x-y)/(x'-y))$ over $y\ne x'$ for distinct $x,x'$; this proves orthogonality after normalization. There are infinitely many such primes, since four times the product of any finite list of them, minus one, has a new prime divisor congruent to three modulo four. Set $H=B\otimes W$, $n=2m$, and let $z=(1,-1)$ on the two channels.
1047c1047
< $\Pi$ & projection onto tuples with distinct frequencies (written $\cP$ in Section~\ref{sec:tensors})\\
---
> $\Pi$ & projection onto tuples with distinct frequencies (the analogue of $\cP$ of Section~\ref{sec:tensors}, which keeps tuples with distinct labels)\\
1049a1050,1053
> $\eta_m$ & $\max_{a\notin E_m,c,k}\|\Gamma^k_{ac}\|_*$ in Section~\ref{app:reused}\\
> $\mathsf P_{ac}$, $\mathsf Q_{ca}$ & derivative norms of the mark-coefficient tensors in Section~\ref{app:grams}\\
> $\sigma_{jh}$; $\sigma$ & Gaussian scale $\sqrt{C_j^{hh}}$; the scale $\theta Dt$ in Section~\ref{app:interfaces} (not the sign vector of Section~\ref{sec:setting})\\
> $\operatorname{Lip}$ & largest Lipschitz constant of the true iteration in Section~\ref{app:lipschitz}\\
1054a1059,1061
> $\mathsf k$ & $D(X-\theta Y)=w(tZ-g)$ in Section~\ref{app:scalar}\\
> $\mathcal P$ & in Section~\ref{app:threshold}, the projection onto the $D$-scaled selected Walsh rows at each frequency, conjugated along $B$ (unrelated to $\cP$ of Section~\ref{sec:tensors})\\
> $\dot D_j$, $\dot t_j$, $\zeta_j$ & $\mathrm d\log D_j$, $\mathrm d\log t_j$, and the scale deviation $\log(t_j/t_0)$ in Section~\ref{app:existence}\\
1056c1063,1064
< $\Theta,\Theta_2,\Xi$ & the functions $A,B_2,G$ of the base branch in Section~\ref{app:existence}\\
---
> $\mathsf L$, $\xi$ & $\log(x_1/x_2)$ and $\frac12\log(t_1/t_2)$ in Section~\ref{app:exact} (not the variables $\xi_a$ of Section~\ref{sec:tensors})\\
> $\Theta,\Theta_2,\Xi$ & with $p_0=1-\rho$: $\Theta(t)=p_0\PP(|tZ|<1)$, $\Theta_2(t)=p_0\E[Z^2\one_{|tZ|<1}]$, $\Xi(t)=\rho+p_0\E\clip_1(tZ)^2$, in Section~\ref{app:existence}\\
1280c1288
< Run the true iteration and the degree-$d$ surrogates on common marks. Write $e_h=m^{-1/2}\|X^h-\widetilde X^h_d\|_2$. With $\mathsf L$ the largest true Lipschitz constant and $p_d^h$ the rescaled polynomials,~\eqref{eq:A15} gives at each fixed $d$
---
> Run the true iteration and the degree-$d$ surrogates on common marks. Write $e_h=m^{-1/2}\|X^h-\widetilde X^h_d\|_2$. With $\operatorname{Lip}$ the largest true Lipschitz constant and $p_d^h$ the rescaled polynomials,~\eqref{eq:A15} gives at each fixed $d$
1282c1290
<  e_h\le\mathsf Le_{h-1}+m^{-1/2}\|(f^h-p_d^h)(\widetilde X_d^{h-1},\lambda)\|_2+o_{\PP}(1).
---
>  e_h\le\operatorname{Lip}\,e_{h-1}+m^{-1/2}\|(f^h-p_d^h)(\widetilde X_d^{h-1},\lambda)\|_2+o_{\PP}(1).
1311c1319
< \sub{The Paley example} Take the constant row and the two distinct finite sign rows $f,g$ of the normalized Paley base. This covers the single-channel experiment and the two physical channels of the common matrix. Before the mask, fix typical signs with given conditional mean $(\alpha f+\beta g)/\rho$ in each channel. The pattern proportions are fixed by balance and orthogonality. Concentration for the sign choices and then for the uniform support gives, for each type indicator, the required weighted averages up to $o(1)$ uniformly over the one-row and two-row tests. The deterministic expectations are functions of $(f,g)$, hence linear combinations of $1,f,g,fg$. A normalized average of any such monomial times a tested row outside the three, or times two distinct tested rows with at least one outside, is $O(m^{-1/2})$. Indeed cancel duplicate sign rows; at least one nonconstant factor survives. On the finite field of odd prime order $p=m-1$, outside at most four diagonal exceptions and the extra column, the product is, up to a sign, the quadratic character of a product of $d$ distinct linear factors, $1\le d\le4$. We use the classical Weil bound for multiplicative character sums as an external input here: for the quadratic character $\chi$ of this field, extended by zero, and a squarefree polynomial $P$ of degree $d\ge1$, $|\sum_x\chi(P(x))|\le(d-1)\sqrt p$. All roots here are distinct, so the polynomial is not a constant times a square. The exceptional entries change the sum by $O(1)$. Equal tested rows give the average derivative exactly. This checks all required tests, including all statuses of the finitely many exceptional rows, by Section~\ref{app:lipschitz}. The construction can fix both coupled prescriptions at once, by summable sign-choice bounds. The uniform-support tests then hold in probability. No assertion about general vector blocks is used.
---
> \sub{The Paley example} Take the constant row and the two distinct finite sign rows $f,g$ of the normalized Paley base. This covers the single-channel experiment and the two physical channels of the common matrix. Before the mask, fix typical signs with given conditional mean $(\alpha f+\beta g)/\rho$ in each channel. The pattern proportions are fixed by balance and orthogonality. Concentration for the sign choices and then for the uniform support gives, for each type indicator, the required weighted averages up to $o(1)$ uniformly over the one-row and two-row tests. The deterministic expectations are functions of $(f,g)$, hence linear combinations of $1,f,g,fg$. A normalized average of any such monomial times a tested row outside the three, or times two distinct tested rows with at least one outside, is $O(m^{-1/2})$. Indeed cancel duplicate sign rows; at least one nonconstant factor survives. On the finite field of odd prime order $p=m-1$, outside at most four diagonal exceptions and the extra column, the product is, up to a sign, the quadratic character of a product of $d$ distinct linear factors, $1\le d\le4$. We use the classical Weil bound for multiplicative character sums~\cite{Weil} as an external input here: for the quadratic character $\chi$ of this field, extended by zero, and a squarefree polynomial $P$ of degree $d\ge1$, $|\sum_x\chi(P(x))|\le(d-1)\sqrt p$. All roots here are distinct, so the polynomial is not a constant times a square. The exceptional entries change the sum by $O(1)$. Equal tested rows give the average derivative exactly. This checks all required tests, including all statuses of the finitely many exceptional rows, by Section~\ref{app:lipschitz}. The construction can fix both coupled prescriptions at once, by summable sign-choice bounds. The uniform-support tests then hold in probability. No assertion about general vector blocks is used.
1467c1475
< \bibitem{ALMT} D.~Amelunxen, M.~Lotz, M.~B. McCoy and J.~A. Tropp, Living on the edge: phase transitions in convex programs with random data, \href{https://arxiv.org/abs/1303.6672}{arXiv:1303.6672}; Theorem~II on \href{https://arxiv.org/pdf/1303.6672#page=8}{p.~8}, Proposition~4.5 on \href{https://arxiv.org/pdf/1303.6672#page=17}{p.~17}.
---
> \bibitem{ALMT} D.~Amelunxen, M.~Lotz, M.~B. McCoy and J.~A. Tropp, Living on the edge: phase transitions in convex programs with random data, \emph{Inf. Inference} \textbf{3} (2014), no.~3, 224--294, \href{https://doi.org/10.1093/imaiai/iau005}{doi:10.1093/imaiai/iau005}; \href{https://arxiv.org/abs/1303.6672}{arXiv:1303.6672}, cited by its page and theorem numbers: Theorem~II on \href{https://arxiv.org/pdf/1303.6672#page=8}{p.~8}, Proposition~4.5 on \href{https://arxiv.org/pdf/1303.6672#page=17}{p.~17}.
1470c1478
< \bibitem{DSL} R.~Dudeja, S.~Sen and Y.~M. Lu, Spectral universality of regularized linear regression with nearly deterministic sensing matrices, \emph{IEEE Trans. Inform. Theory} (2024). \href{https://arxiv.org/abs/2208.02753}{arXiv:2208.02753v3}.
---
> \bibitem{DSL} R.~Dudeja, S.~Sen and Y.~M. Lu, Spectral universality in regularized linear regression with nearly deterministic sensing matrices, \emph{IEEE Trans. Inform. Theory} \textbf{70} (2024), no.~11, 7923--7951, \href{https://doi.org/10.1109/TIT.2024.3458953}{doi:10.1109/TIT.2024.3458953}; \href{https://arxiv.org/abs/2208.02753}{arXiv:2208.02753v3} (titled ``Spectral universality of regularized linear regression \ldots''), cited by its page, section, figure and theorem numbers.
1475a1484,1485
> \bibitem{Paley} R.~E.~A.~C. Paley, On orthogonal matrices, \emph{J. Math. Phys.} \textbf{12} (1933), 311--320, \href{https://doi.org/10.1002/sapm1933121311}{doi:10.1002/sapm1933121311}.
> \bibitem{Weil} A.~Weil, On some exponential sums, \emph{Proc. Natl. Acad. Sci. USA} \textbf{34} (1948), no.~5, 204--207, \href{https://doi.org/10.1073/pnas.34.5.204}{doi:10.1073/pnas.34.5.204}.
```

## Pass 2 (coordinator, 21 Dec 2026)

Applied after the cold recheck (audit/reports/fix-recheck-1.md) and the author's approval of the title and abstract (audit/approved-prose-2026-12-21.md). Edited by a script that asserts each replacement count before writing.
- Title (\title, pdftitle, running head) and abstract replaced by the approved text.
- Theorem B(ii): "for one fixed" → "for every fixed" strongly convex J; x independent of the row sample.
- Jiang–Xu credit (two places): their "b·I" → "βI for a constant β∈(0,1)", to avoid the clash with the base row rate b.
- §8.5: J_n(τ,c) → Ψ_n(τ,c) (two occurrences), removing the clash with J_n = 𝟙𝟙ᵀ/n.
- Weil bound: cited as Lidl–Niederreiter, Finite Fields, Theorem 5.41 (two places). The PNAS note "On some exponential sums" was dropped, because it could not be confirmed to state the multiplicative-character bound. Pinpoint 5.41 is corroborated by secondary sources (arXiv:1205.1069) and the bound by Kopparty's open notes (§4.1); the book itself was not opened.
- Donoho–Tanner entry: states that page and section numbers refer to arXiv:0906.2530.
Build: 53 pages, no LaTeX warnings, no "??". New hashes: see below.
75cbada9c2ffea9fb395ad42a5d01ffcf5bd111b2b7020b097558f0807725d17  paper/main.tex
bb23084c51dc48be2f80f52a90db06fd8a4263806f3e96040d1e02ea3da84e92  paper/main.pdf

## Pass 3 (coordinator, 21 Dec 2026)

This pass applies the findings of audit/reports/claims-check-1.md (verdict FIXES-NEEDED). The coordinator checked R2 against citations.md Q5: the survey's p. 30 sentence sits in §4.5.3, "Semi-Random Designs". The edits were made by a script that asserts each replacement count.

- R2: in the introduction, "records that" became "records, for semi-random designs, that". In the README, table row 4 became "The LASSO with semi-random designs", with the semi-random context in the Before cell and only the LASSO results in the After cell.
- R3: README row 2 After cell. It now says "signs prescribed in advance and a uniformly random support" and "a condition on the matrix and the signs alone", and adds Theorem B(ii).
- P4 (two places): "βI for a constant β∈(0,1)" became "a scalar multiple of the identity, the scalar converging in (0,1)". This matches Jiang–Xu's b_N → γ and frees β, which elsewhere means the reserve rate and the ray.
- P3: the §9.7 closing sentence now reads "any single fixed … penalty, the same at every coordinate".
- R6, R7, R9 (README bullets):
  - (S) is described as a bound on the entries and a bound on the matrix of their squares;
  - the Theorem B bullet names the §4.3 class and "independent site data";
  - the Theorem D bullet adds "conditional on measuring both distinguished rows" and "for every sufficiently small fixed r".
- R5, not changed: the README marks Theorem A as the principal result, as the house README format requires. The abstract leads with Theorem A, and the paper ranks nothing, so there is no conflict.
- Optional J_{1/(1+r)}: the string does not occur in main.tex, so there was nothing to change.

Build: 53 pages, no warnings, no "??". The README renders 17 inline spans and 1 display, equal to the source counts.
8929b9f0dcbeb988381271e8499c55f6ecb5f122517e223e7000dc63997ce205  paper/main.tex
14be7dce555c3d92686afebc825283400fce3ece8de11d6e576afed57e38f6ee  paper/main.pdf

## Pass 4 (coordinator, 21 Dec 2026): credit added after the P1 rescan

The rescan (audit/reports/priority.md) and the earlier adjudication (reviews/bp-priority-gate3-2026-12-21/adjudication.md, outside this repository) recommended crediting two works that the paper did not cite. The coordinator checked both against the primary texts before writing:
- Monajemi et al., PNAS 110(4) (2013) 1181–1186. Text checked: the PMC full text, section "Surprises" and Table 2, which lists Spikes and Hadamard among matrices with the "positive adaptivity property". Bibliographic data checked against Crossref.
- Wang, Zhong and Fan, Ann. Appl. Probab. 34(4) (2024) 3943–3994. Text checked: arXiv:2206.13037v5, Proposition 2.7(b) (random signed permutations Π_V, Π_E; max|H| < n^{-1/2+ε}) and Theorem 2.8. Bibliographic data checked against Crossref.

Changes:
- An introduction sentence after Donoho–Tanner on the empirical sign dependence reported by Monajemi et al.
- A credit-paragraph sentence on Wang–Zhong–Fan, with the difference from Theorem B(i): there the signs are fixed and the only randomness is the row sample.
- The matching README sentences, in Earlier work and in the "not new" list.
- Two bibliography entries. Lidl–Niederreiter was moved into alphabetical order.

No claim is made relating Theorem C to Monajemi et al.'s nonnegative transition.

Build: 53 pages, no warnings.
092c2ca41fc792451737099613060715ccdbc787e044c7aab30b9470fadb9610  paper/main.tex
bbf4e425483ea0f08f898483cfb76afe36874000bd59734101af4bcb8c02a431  paper/main.pdf

## Pass 5 (coordinator, 21 Dec 2026)

This pass applies the recommended edits of audit/reports/claims-check-2.md (verdict FIXES-NEEDED, no must-fix items).
- C1: Monajemi et al. are now cited after the first sentence too, since "Surprises" does not support it.
- C4:
  - WZF: "for every fixed ε>0" added.
  - New sentence: with a random 0/1 diagonal, their model contains the projection onto randomly sampled rows, conjugated by a uniformly random signed permutation. The coordinator checked this against Prop. 2.7(b1): O D Oᵀ = Π_V H (Π_E D Π_Eᵀ) Hᵀ Π_Vᵀ.
- C5: "the only randomness in the matrix is the row sample", in the paper and the README.
- C7, C9, C10, C13 (README):
  - the Stat 330/CME 362 Collaboration is named;
  - row 4 is scoped to row samples of (S) matrices with fixed signs, and its Before cell now says that the survey records the restriction;
  - row 2 says "for signals with i.i.d. entries" for Theorem B(ii);
  - (S) is described as the operator norm of the matrix of squared entries minus J_n.
- G1 (Dudeja–Lu–Sen 2023): not added. Dudeja–Sen–Lu Theorem 3, which the paper cites, generalizes it.
- The README now links the prior-work record, the examinations, the license, the citation metadata and the corrections.

Build: 53 pages, no warnings. README: 18 inline spans and 1 display, equal to the source counts. Pass 5 sentences still need a cold check before the tag.
e26d9039a9c48ea8f742077fa396875ff9bddf3dff2bb442d9b2d45f3f613017  paper/main.tex
25a87753fe2cabe3284298fb8778c8dbc2cc722d9bce57630932fbe623ef98fe  paper/main.pdf

## Pass 6 (coordinator, 21 Dec 2026)

This pass applies audit/reports/claims-check-3.md (verdict FIXES-NEEDED, one must-fix item).
- P5-9a (must-fix), P5-9b, P5-9c: README row 4 now states the signal and noise hypotheses of Theorem B(ii): signals with i.i.d. entries and Gaussian noise. It also says "design signs fixed in advance" and "in-sample prediction error".
- P5-2: the Wang–Zhong–Fan entry bound now reads "and all large n", following their (2.8).
- Not changed: the approved abstract and the README introduction keep "prediction error". The theorem itself says "in-sample prediction error". Changing the abstract is the author's decision.
- Pass 6 (claims-check-3, one must-fix in README row 4): README row 4 now carries the i.i.d.-signal and Gaussian-noise hypotheses of Theorem B(ii); WZF "for all large n". pdf ec87ea9f2156d361.

## Pass 7 (coordinator, 21 Dec 2026)

The author approved "in-sample prediction error" in the abstract. Applied to the paper abstract, the README introduction and the approved-prose record.

## Pass 8 (coordinator, 21 Dec 2026): structure figure

The author asked for a conceptual map of the paper. This pass adds Figure 1 (TikZ, placed after the Organization paragraph of Section 1). Its boxes and arrows follow the Dependencies paragraph and the section openings: §5 and §6 on the success route of Theorem A only; the failure route by the §7.2 witness; the converse by orthogonality alone; Theorem B from the engine, with no spectral input; Theorems C and D from the routes of Theorem A, D adding the channel lemma. The Organization paragraph and the README Paper section now point to the figure, and VERIFICATION lists tikz. Paper: 54 pages, no warnings. A cold check of the figure is required before the tag.

## Pass 9 (coordinator, 21 Dec 2026): figure corrections

This pass applies audit/reports/figure-check.md (3 must-fix items). The coordinator checked each against §7.3 l.~701 and the Dependencies paragraph.
- The routes above and below the curve use different witnesses, so "the same vector" is removed. The boxes now cite §§7.2–7.3: measured rows above the curve, the complementary witness in the unmeasured rows below it.
- The spectral bound is fed from the Setting ("entry bound only"), not from the engine. The flow is spectral bound, then repair, then "exact certificate" into Theorem A.
- The caption adds that the failure of Theorem C on inclusion at r=1 uses the empty-support repair.
- The engine box says "same limiting law as with". The README now says "on page 5".

Build: 54 pages, no warnings.
