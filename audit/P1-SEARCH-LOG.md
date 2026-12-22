# P1 search log: bounded prior-art rescan

All searches run 21 December 2026, from about 22:12 CST. Downloads are in a scratch folder outside the repository (data only). No name or email was sent; `curl` used the User-Agent `research-priority-check/1.0`; `gh` ran under the logged-in account.

## Access rules read first (robots.txt)

- `export.arxiv.org` disallows everything, so the export API was not used. arXiv metadata came from `oaipmh.arxiv.org` (its robots.txt returns 404); four `/abs/` pages came from `arxiv.org` (allowed, 15 s spacing).
- `zenodo.org` disallows `/api` for crawlers. The task named `/api/records`; 13 queries were sent, about 11 s apart. The owner should know of this conflict before reusing the route.
- `hexagonmath.org` disallows `/search` and `/api/query`; only `/rss/all`, `/list/2611`, `/list/2612` and three record pages were fetched. (The earlier 21 December screen used `/search`.)
- `aixiv.online` allows `/api/v1`. `api.openalex.org` allows all. Semantic Scholar has no robots.txt (404). GitHub was queried through `gh`.

## 1. GitHub

`gh search repos` / `gh search code`, limit 30, terms passed as separate arguments unless quoted. A count of 30 is the cap, not a total. Positive control: `farrell-fourier-minors` returned `LabmemJiang/farrell-fourier-minors` (1 result).

| Query | Count |
|---|---|
| REPOS: `farrell-fourier-minors` | 1 |
| CODE: `farrell flat unitary restrictions spectral edges` | 30 |
| REPOS: `basis pursuit Hadamard universality` | 0 |
| REPOS: `phase transition subsampled Hadamard sign` | 0 |
| REPOS: `Donoho Tanner universality Hadamard` | 0 |
| REPOS: `Dudeja Sen Lu universality` | 0 |
| REPOS: `Gorini Kunisky Pesenti` | 0 |
| REPOS: `all-ones alignment AMP Hadamard` | 0 |
| REPOS: `DCT compressed sensing universality sign pattern` | 0 |
| REPOS: `regular random orthogonal` | 0 |
| REPOS: `basis pursuit phase transition Hadamard` | 0 |
| REPOS: `compressed sensing universality Hadamard` | 0 |
| CODE: `basis pursuit Hadamard universality` | 30 |
| CODE: `phase transition subsampled Hadamard sign` | 30 |
| CODE: `Donoho Tanner universality Hadamard` | 30 |
| CODE: `Dudeja Sen Lu universality` | 30 |
| CODE: `Gorini Kunisky Pesenti` | 30 |
| CODE: `all-ones alignment AMP Hadamard` | 30 |
| CODE: `DCT compressed sensing universality sign pattern` | 30 |
| CODE: `regular random orthogonal` | 30 |
| CODE: `basis pursuit Gaussian phase transition if and only if Hadamard` | 30 |
| CODE: `Donoho-Tanner transition deterministic signs Walsh` | 0 |
| REPOS: `basis pursuit Hadamard` | 0 |
| REPOS: `compressed sensing universality` | 2 |
| REPOS: `phase transition Hadamard sensing` | 0 |
| REPOS: `Donoho Tanner phase transition` | 0 |
| REPOS: `Hadamard universality` | 10 |
| REPOS: `subsampled Hadamard` | 4 |
| REPOS: `regular random orthogonal model` | 0 |
| REPOS: `universality first-order methods deterministic matrices` | 0 |
| CODE: `"basis pursuit" universality Hadamard --extension tex` | 0 |
| CODE: `"phase transition" "subsampled Hadamard" universality --extension tex` | 0 |
| CODE: `"basis pursuit" "Hadamard" "Gaussian phase transition"` | 0 |
| CODE: `"basis pursuit" "universality" "Hadamard" --extension md` | 0 |
| CODE: `"phase transition" "Hadamard" "sign pattern" "basis pursuit" --extension md` | 0 |
| CODE: `Gorini Kunisky Pesenti Hadamard "basis pursuit"` | 0 |
| CODE: `"Donoho-Tanner" Hadamard universality --extension tex` | 0 |
| CODE: `"all-ones" "basis pursuit" Hadamard` | 0 |
| CODE: `"basis pursuit" Hadamard universality --repo rom1504/math` | 0 |
| CODE: `"compressed sensing" Hadamard --repo rom1504/math` | 0 |
| CODE: `universality Hadamard --repo dmarx/nucleation` | 0 |
| repos: `"basis pursuit" --created >2026-11-15` | 3 |
| code: `"basis pursuit" --repo LabmemJiang/math` | 0 |
| code: `"basis pursuit" Paley Hadamard` | 0 |

Hits examined:
- The 30-result code queries without phrase quotes returned mainly vocabulary lists, bibliographies and paper indexes. These lists were screened by name only.
- `rom1504/math`: hits for "Gorini Kunisky Pesenti" and "regular random orthogonal" are copies of GJKP source and audit notes; repo-restricted code queries for `basis pursuit Hadamard universality` and `compressed sensing Hadamard` returned 0.
- `dmarx/nucleation` (4 notes), `tamnd/algorithm` (1 node), `jason32456/claude_code-workspace` (README), `tyler3497/post_more` (3 files): grep for Hadamard with universality or recovery terms. They report Donoho–Tanner's observations or discuss universality generically; no criterion found.
- `yihhuowei/lasso-precise-asymptotics`: simulations for i.i.d. designs. `helferchichi/compressed-sensing-matrix-completion`: README has no universality, Hadamard or DCT line.
- `LabmemJiang`: 35 repos listed. READMEs of statistical-rip, nontight-statistical-rip, kunisky-projection-edges, finite-etf-moments, sampled-frame-edges, low-pass-spectrum: spectral edges, restricted isometry and moments; none mentions basis pursuit, phase transition or Gaussian comparison. `git ls-remote` HEADs of farrell-fourier-minors (617493b) and sampled-frame-edges (f3f64cd) equal the commits cited in the paper.

## 2. Zenodo (`https://zenodo.org/api/records?q=…&size=25`)

The default operator is OR, so large totals are not matches; the first 25 titles were screened (first 12 displayed for the unjoined queries).

| q | total |
|---|---|
| `"basis pursuit" Hadamard` | 1595 |
| `compressed sensing universality Hadamard` | 80487 |
| `"phase transition" subsampled Hadamard` | 10553 |
| `Donoho Tanner universality` | 10127 |
| `"basis pursuit" universality` | 7247 |
| `DCT compressed sensing universality` | 79910 |
| `"regular random orthogonal"` | 0 |
| `approximate message passing Hadamard universality` | 52439 |
| `"basis pursuit" AND Hadamard` | 0 |
| `universality AND "compressed sensing" AND Hadamard` | 0 |
| `"phase transition" AND Hadamard AND sparse AND recovery` | 1 (20778398, hypercomplex systems; unrelated by title) |
| `"spectral universality" AND Hadamard` | 1 (same record) |
| `Hadamard AND created:[2026-12-21 TO *]` | 30 (25 titles screened; none on recovery) |

Descriptions read: 24723013 (spectral estimator for coded-diffraction phase retrieval; a different estimator and model) and 25204247 (brief on coherent dictionaries; no Hadamard criterion).

## 3. arXiv (OAI-PMH)

`https://oaipmh.arxiv.org/oai?verb=ListRecords&metadataPrefix=arXiv&set=S&from=2026-11-15`, all resumption pages, HTTP 200. Records: math:math:PR 2054, cs:cs:IT 1214, math:math:ST 1065, stat:stat:ML 1748; 5450 unique, of which 3206 have a 2611/2612 identifier and creation date from 15 November. `from` filters by modification datestamp. Titles and abstracts were screened by regular expression (basis pursuit, ℓ1 minimization, Donoho–Tanner, Hadamard/Walsh/DCT with recovery terms, universality with sensing/regression/AMP terms, structured and sensing matrices); matched titles were read, and selected abstracts.

Relevant: 2612.01557 (Chen et al., known). Checked and not on this question: 2611.21254, 2611.21877, 2611.24602, 2611.35181, 2611.35730, 2612.14341, 2612.26997, 2612.32051, 2603.09722.

`/abs/` latest versions: 2208.02753 v3, 2604.11729 v1, 2612.01557 v1, 2605.05076 v2. Unchanged from the earlier screen.

## 4. Hexagon and aiXiv

- `https://hexagonmath.org/rss/all`: 200, 50 items, all from the last few hours; one title matched the keywords (on partial derivatives and universality; unrelated).
- `https://hexagonmath.org/list/2612?page=1..24` and `/list/2611?page=1..7`: all 200. Parsed 5651 records (highest id 2612.05810) and 1429 records (highest 2611.01518). Titles only, keyword filtered. No title on basis pursuit, compressed sensing or universality of recovery. Record descriptions read: 2612.04337 (volumes of random projections of the cube), 2612.01042 (subagging, Gaussian design). Both unrelated.
- `https://aixiv.online/api/v1/papers?q=…`, result totals:

| q | total | note |
|---|---|---|
| `basis pursuit Hadamard` | 0 | |
| `compressed sensing universality` | 1 | Nash equilibria; unrelated |
| `phase transition Hadamard` | 11 | titles unrelated |
| `basis pursuit` | 1 | differential inclusions for LP/QP |
| `compressed sensing` | 3 | generative priors, list recovery, Nash equilibria |
| `universality structured sensing matrices` | 0 | |
| `discrete cosine transform sparse recovery` | 1 | Collatz cycles; unrelated |
| `Hadamard universality` | 5 | titles unrelated |

## 5. Citers

OpenAlex, `https://api.openalex.org/works?filter=cites:ID&per-page=200` (no key, no email):

| Work | ID | Count returned | Screened |
|---|---|---|---|
| Dudeja–Sen–Lu | W4402475369 | 67 (metadata says 69) | titles and abstracts; 3 without abstract |
| GJKP | W7154365042 | 6 | titles and abstracts |
| Donoho–Tanner, published 2025 or later only | W2144006746 (`from_publication_date:2025-01-01`) | 55 (of 535 all-time) | keyword filter on titles and abstracts; 5 without abstract |

OpenAlex title searches for the two Jiang / Jiang–Xu preprints returned no matching record (not indexed there under that title).

Semantic Scholar, `/graph/v1/paper/{id}/citations`: arXiv:2208.02753 41 citers; DOI 10.1109/TIT.2024.3458953 3 citers (2 without abstract); arXiv:2604.11729 first call 429, retry 200 with 1 citer. Keyword screened. The title search for Jiang returned 429: NOT PERFORMED.

Hits: Wang–Zhong–Fan, "Universality of approximate message passing algorithms and tensor networks" (sign-and-permutation-invariant ensembles including subsampled Hadamard); GJKP; the 2026 survey; 2610.28971 (AMP under a fourth-moment tail condition, i.i.d. entries); 2611.39476 (time-series regression). None states a recovery criterion for prescribed signs.

## 6. Workspace

36 directories named `clones` or `sources` under `reviews/` (21,708 files). `grep -rliIE` on text files:

| Term | Files | Assessment |
|---|---|---|
| `all-ones` | 294 | first 15 names viewed (design and Hadamard-construction material); the rest not opened |
| `universality` | 35 | first 15 names viewed (construction, spin-model and corpus files); the rest not opened |
| `basis pursuit` | 0 | |
| `Hσ` or `H\sigma` | 21 | first 15 names viewed (construction and group-ring material); not opened |
| `diffuse` | 3 | two arXiv/aiXiv corpus dumps and one query result |
| `basis pursuit\|compressed sensing\|Donoho.Tanner` | 0 | |

PDFs: `pdftotext` on 270 PDFs; 0 matched `basis pursuit|compressed sensing|Donoho.Tanner|sensing matri`. Control: 197 matched `hadamard`.
