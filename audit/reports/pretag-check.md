# Pre-tag check: staged changes against HEAD 2ce728a

Cold, read-only check of the staged pre-tag changes (`git diff --cached`, HEAD = 2ce728a, pushed). The only file written is this report. No Lean was built; no lake, elan or Python was run. Six read-only `gh` calls were made: two `gh run view --json`, one `gh run view --log`, `gh release list`, one `gh api .../branches`.

Hashes at start (`shasum -a 256 VERIFICATION.md ADMISSION.md README.md Makefile`); the working tree equals the index for these files:

```
14362b3f91430c8df9a79690922e3b6784669207c6d53caec533b2280ff7b97d  VERIFICATION.md
cafb66ab7e8a1725500adc7c233af1e45dbf8f591106ca042c2b0912d0eedd58  ADMISSION.md
5b2bfaf8043221ed2d567270b6f28f9f3c0e5bec51576dab83f263455f15f767  README.md
36d7524907cb44c3adbaa0c9eeb7537bef208b05480491f4b855a27c3bda2e21  Makefile
```

## 1. VERIFICATION.md

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| V1 | "no numerical component: every theorem is proved on paper" | CONFIRMED | README: "No result depends on a numerical computation". | no |
| V2 | "A Lean 4 formalization checks parts of the proofs …; no claim of the paper depends on it" | CONFIRMED | In the README table every result has "Proof in the paper: yes", and every Lean cell is "partial" or "no". The README paragraph says Lean checks pieces (the necessity half of Theorem A, deterministic steps, a variance step, the DCT-II bounds, polynomial forms). The sentence neither overstates nor understates. | no |
| V3 | Lean v4.36.0 | CONFIRMED | `lean/lean-toolchain` = `leanprover/lean4:v4.36.0`. | no |
| V4 | Mathlib pinned in `lean/lake-manifest.json` | CONFIRMED | mathlib entry: `rev` fc4f59e577feb1a4956671bc04ac18aaaf8cd842, `inputRev` v4.36.0. | no |
| V5 | `make lean` "fails on any warning" | CONFIRMED | `lean/scripts/build.sh` exits 1 on any warning other than sorry, and on any module advisory. It also exits 1 on sorry warnings unless `lean/ALLOW_SORRY` exists, and that file does not exist. | no |
| V6 | "163 declarations listed in `lean/SamplingBPAudit.lean`" | CONFIRMED | 163 `#print axioms` lines. Their order equals the order of `evidence/lean-axioms.txt`. | no |
| V7 | "It then prints the axioms … and compares that report …, printing a MATCH line" | IMPRECISE | The target writes the report to `build/lean-axioms.txt` and does not print it. The MATCH line appears only when the files are equal. | cosmetic |
| V8 | Not run on the author's laptop (no Lean install) | CONFIRMED (this machine) | `lake`, `elan` and `lean` are not on PATH. | no |
| V9 | Run 51077199682 on commit f944510 of `main`, success | CONFIRMED | `gh run view`: headSha f94451028b06…, headBranch main, event push, conclusion success, all steps success. | no |
| V10 | no warnings | CONFIRMED | Build step: "Lake warning summary: 0 sorry, 0 other, 0 module advisories"; "OK: no warnings other than sorry (0 sorry warnings)." | no |
| V11 | no placeholders (`sorry`, `admit`, `native_decide`, `axiom`) | CONFIRMED | The placeholder step ran in strict mode and printed "No placeholders found; every audited declaration uses only the standard axioms." A local grep of `lean/SamplingBP.lean lean/SamplingBP` for these tokens returns nothing. | no |
| V12 | only `propext`, `Classical.choice`, `Quot.sound`; `reflect_involutive` uses only `propext`, `Quot.sound` | CONFIRMED | In `evidence/lean-axioms.txt`, 162 lines are exactly `[propext, Classical.choice, Quot.sound]`. The one exception is `'SamplingBP.reflect_involutive' depends on axioms: [propext, Quot.sound]`. | no |
| V13 | `evidence/lean-axioms.txt` is that run's axiom report | CONFIRMED | Output of the "Print axioms" step, with timestamps, the BOM, the `##[group]`, command-echo, `shell:` and `##[endgroup]` lines removed: 163 lines, byte-identical to the evidence file (`cmp`). No blank lines and no trailing spaces. | no |
| V14 | branch `lean` tip 88815ec built (run 50988110037) | CONFIRMED | Run: headSha 88815eca…, headBranch lean, success. `gh api …/branches`: `lean` 88815ec. | no |
| V15 | merge commit e184e86 merged `lean` into `main` | CONFIRMED | Parents 95da6149… and 88815eca…; e184e86 is an ancestor of HEAD. | no |
| V16 | only change under `lean/` since 88815ec is the version, 1.1.0 → 1.0.0 | CONFIRMED | `git diff 88815ec f944510 -- lean` and `git diff --cached 88815ec -- lean` both show only `lean/lakefile.toml`, `version = "1.1.0"` → `"1.0.0"`. | no |
| V17 | nothing under `lean/` changed since f944510 | CONFIRMED | `git diff f944510 -- lean` and `git diff --cached f944510 -- lean` are both empty; nothing untracked. | no |
| V18 | linked files exist | CONFIRMED | `evidence/lean-axioms.txt`, `audit/lean-fidelity-S-01.md`, `audit/lean-fidelity-DML-01.md`, `audit/lean-prose-check.md` and `lean/rounds/` are all in the index. | no |

## 2. Makefile

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| M1 | `lean` builds through `lean/scripts/build.sh` | CONFIRMED | The recipe runs `cd lean && … bash scripts/build.sh SamplingBP`. The script says "Run from lean/"; its logs go to `../build/lean-logs/`, which is `build/lean-logs/` at the root. Each recipe line starts at the root, so `cmp build/… evidence/…` resolves. The CI step uses the same working directory. | no |
| M2 | `build/lean-axioms.txt` has the format of `evidence/lean-axioms.txt` | CONFIRMED (no defect on a correct build) | (a) Wrapping: the longest evidence line is 110 characters, below Lean's default width of 120, and CI ran the same `lake env lean SamplingBPAudit.lean`, so wrapping would match in any case. (b) `grep .` does nothing, because the CI output has no blank lines (V13). (c) stdout vs `2>&1`: the CI report on stdout+stderr equals the evidence. I infer, without having run Lean here, that `lean` prints its messages to stdout. Leaving out stderr only drops possible elan/lake notices, which makes the comparison more robust. | no |
| M3 | a failure cannot print MATCH | CONFIRMED | `grep` hides the exit status of `lean`. If Lean fails, the report is wrong or empty: `cmp` then fails, or `grep` exits 1, and make stops. A false MATCH is not possible. | no |
| M4 | SOURCE_DATE_EPOCH = 22 Dec 2026, same time of day | CONFIRMED | 1797876000 = Mon 21 Dec 2026 18:00:00 UTC; 1797962400 = Tue 22 Dec 2026 18:00:00 UTC (difference 86400). `pdfinfo paper/main.pdf`: CreationDate 22 Dec 2026 12:00 CST = 18:00 UTC. | no |

## 3. ADMISSION.md

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| A1 | Head line: "22 December 2026. This is the release candidate …" | CONFIRMED | The verdict "NOT YET ADMITTED" is unchanged. The 21 December approvals list is unchanged. | no |
| A2 | "On 22 December 2026 the author approved the changes to the introduction (…) and the Lean coverage table, recorded in the same file." | WRONG (in part) | `audit/approved-prose-2026-12-21.md` records four 22 December approvals: the Theorem D paragraph, the five-item introduction pass, the claims-check-4 fixes and the Theorem B wording. The file never mentions Lean (`grep -i lean` returns nothing), and no tracked file records an approval of the Lean coverage table. The parenthesis also leaves out the Theorem D opening sentence, the claims-check-4 fixes and the Theorem B wording, which the file does record. | **yes** |
| A3 | R1 cell: "`make lean` reproduces the Lean axiom report" | IMPRECISE | The target has never been run, locally or in CI. CI ran the same build script and Lean command, without `lake exe cache get`, which lean-action performs. The sentence states as fact something that has not been exercised. | cosmetic |
| A4 | claims checks 1–5 links | CONFIRMED | All five `audit/reports/claims-check-N.md` files are in the index, along with `fix-log.md` and `fix-recheck-1.md`. | no |
| A5 | "The last two checked the introduction changes of 22 December" | CONFIRMED | Claims checks 4 and 5 were added in 606b58a on 22 Dec. Check 4 covers the introduction pass; check 5 covers the five follow-up edits. One note: the later one-word Theorem B change (2ce728a, author-approved) postdates both and was not claims-checked. The sentence does not claim it was. | no |
| A6 | "the second of them found nothing to fix" | IMPRECISE | `claims-check-5.md`: MUST-FIX 0, COSMETIC 3 (marked "optional"), VERDICT CLEAN. | cosmetic |
| A7 | the fidelity audits S-01 and DML-01 "found nothing to fix" | IMPRECISE | Both are CLEAN with 0 must-fix. S-01 lists "WEAKER items, non-blocking" and "Optional polish". DML-01 lists 5 cosmetic items and one IMPRECISE. The links exist. | cosmetic |
| A8 | three rounds of the Lean prose check, ending with "a round that found nothing to fix" | IMPRECISE (same wording) | r1: 10 must-fix, FIXES-NEEDED; r2: 1 must-fix, FIXES-NEEDED; round 3 (`audit/lean-prose-check.md`): 0 must-fix, 5 cosmetic, CLEAN. Three rounds: correct. The links exist. | cosmetic |
| A9 | Fonts: "Figure 1 had one Type 3 bitmap font from text-mode section signs; … every font in the PDF is Type 1" | CONFIRMED | `pdffonts` on the HEAD PDF finds one Type 3 font (F71, Custom, unsubsetted), on page 5 only, the page of Figure 1. The staged `paper/main.pdf` has 28 fonts, all Type 1, none Type 3. The only change to the figure source is `\S` → `$\S$`. | no |

## 4. README.md

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| R1 | Status line: release candidate, not yet admitted, "no tag, archive or DOI"; AI reviews, no human expert; links | CONFIRMED | `git tag` and `gh release list` are both empty. The line agrees with ADMISSION ("NOT YET ADMITTED") and with README "independent human expert review is pending". `paper/main.pdf` and `ADMISSION.md` exist. | no |
| R2 | "Release candidate" vs the paper's title page | IMPRECISE (consistency) | `paper/main.tex` still prints `\small Draft` under the date, while README and ADMISSION say "release candidate". Decide the label before the freeze build. | cosmetic |

## 5. Fidelity-audit notes

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| F1 | Italic note: copied 22 Dec; statement commit d9fc4cd, lane commit cd4afaa | CONFIRMED | `git cat-file -t` gives `commit` for both. The notes agree with the bodies: S-01 audits `frozen-S-d9fc4cd`, DML-01 audits `lean @ cd4afaa`. The content was not re-audited. | no |

## 6. paper/main.tex and PDF

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| P1 | Date line "December 22, 2026" | CONFIRMED | Diff: `December 21` → `December 22`; "Draft" unchanged (see R2). | no |
| P2 | The Figure 1 change touches notation only | CONFIRMED | Mapping `$\S\S$`→`\S\S` and `$\S$`→`\S` in the staged file makes all 12 figure nodes identical to HEAD; the remaining diffs come from the mapping touching section signs elsewhere that HEAD already set in math mode. `pdftotext` page 5 shows "(§10)", "(§§4, 9)" and so on. The 26-line diff stat is the date line plus 12 node lines. | no |
| P3 | No Type 3 font | CONFIRMED | See A9. | no |
| P4 | VERIFICATION SHA-256 of `paper/main.pdf` | CONFIRMED | 022f95f9…efbe equals the staged and working PDF. `shasum -a 256 -c MANIFEST.sha256` passes for every entry. | no |

Outside scope, not counted: public branches `lean-dct`, `lean-g`, `lean-l4`, `lean-mask` and `lean-v` still exist on GitHub next to `lean` and `main`.

## Replacement text

**A2 (must-fix).** In ADMISSION.md, replace

> On 22 December 2026 the author approved the changes to the introduction (definitions before Theorems A and B, the numbered questions, the paragraph before Theorem D) and the Lean coverage table, recorded in the same file.

with

> On 22 December 2026 the author approved the introduction pass (definitions before Theorems A and B, the numbered questions, the opening of Theorem D and the paragraph before it), the fixes from claims check 4 and the Theorem B wording, recorded in the same file.

Alternative: if the author did approve the Lean coverage table, first add a dated entry with the author's words to `audit/approved-prose-2026-12-21.md`, then keep "and the Lean coverage table". This check cannot confirm that approval.

**Cosmetic (optional).**
- V7, VERIFICATION.md: "It then prints the axioms of the 163 declarations listed in `lean/SamplingBPAudit.lean` and compares that report with [`evidence/lean-axioms.txt`](../../evidence/lean-axioms.txt), printing a MATCH line." → "It then writes the axioms of the 163 declarations listed in `lean/SamplingBPAudit.lean` to `build/lean-axioms.txt`, compares that report with [`evidence/lean-axioms.txt`](../../evidence/lean-axioms.txt) and prints a MATCH line if they are equal."
- A3, ADMISSION R1 cell: "`make lean` reproduces the Lean axiom report;" → "`make lean` rebuilds the Lean project and compares its axiom report with the CI evidence;"
- A6: "the second of them found nothing to fix." → "the second of them found nothing that must be fixed."
- A7: "found nothing to fix." → "found nothing that must be fixed."
- A8: "ended with a round that found nothing to fix" → "ended with a round that found nothing that must be fixed"
- R2: before the freeze, decide whether the title page keeps `\small Draft` or says "Release candidate" (or neither), to match README and ADMISSION.

```
MUST-FIX: 1
COSMETIC: 6
COVERAGE: 38/38
VERDICT: FIXES-NEEDED
```

## Recheck

This recheck reads the staged `ADMISSION.md` (sha256 5751a67d7aadd428d0f2f931e2e9063dff2a791b691e0408eb64047639c36c05) and `VERIFICATION.md` (sha256 e0d4f61a0f0df91f9273381db21d84334ae777bd11f29e45ad4f2d9b64788e17). For both files the working tree equals the index. It checks only the changed sentences. The rules were the same as before: read-only apart from this file, no change to git state, no Lean.

| ID | claim | outcome | evidence | must-fix? |
|---|---|---|---|---|
| RC-A2 | The ADMISSION approvals sentence uses the replacement text | CONFIRMED | It matches the A2 replacement word for word. Each item it lists has a 22 December entry in `audit/approved-prose-2026-12-21.md`: the introduction pass (items 1–5), the fixes from claims check 4, and the Theorem B wording. The sentence no longer mentions the Lean table. | no |
| RC-A3 | R1 cell: "`make lean` rebuilds the Lean project and compares its axiom report with the one pinned from CI" | CONFIRMED | The Makefile builds through `build.sh` and runs `cmp` against `evidence/lean-axioms.txt`. That file equals the CI report of run 51077199682 (V13). The cell no longer says the target has been run. | no |
| RC-V7 | VERIFICATION: "writes … to `build/lean-axioms.txt` and compares … printing a MATCH line when they are equal" | CONFIRMED | This matches the Makefile: `… \| grep . > ../build/lean-axioms.txt`, then `cmp … && echo "MATCH: …"`. | no |
| RC-A6 | "the second of them found nothing that must be fixed" | CONFIRMED | `claims-check-5.md`: MUST-FIX 0, VERDICT CLEAN. | no |
| RC-A7 | Fidelity audits "found nothing that must be fixed" | CONFIRMED | S-01 is CLEAN with no must-fix row. DML-01 reports "Must-fix: 0" and VERDICT CLEAN. | no |
| RC-A8 | The Lean prose check "ended with a round that found nothing that must be fixed" | CONFIRMED | `lean-prose-check.md` (round 3): MUST-FIX 0, VERDICT CLEAN. | no |
| RC-P4 | VERIFICATION records PDF hash 022f95f9… | CONFIRMED | The recorded value 022f95f971c8ef87c28e02866628ad8786e2e04eb4779e4772214325c3d5efbe equals `shasum -a 256 paper/main.pdf`. | no |
| RC-M | `MANIFEST.sha256` verifies | CONFIRMED before this append; STALE after it | Before this section was appended, `shasum -a 256 -c MANIFEST.sha256` gave 114/114 OK. The manifest holds the new ADMISSION and VERIFICATION hashes. It also lists `audit/reports/pretag-check.md` at 80dde4e9…, and this append changes that file. To restore it, re-stage this report and regenerate its manifest line. | **yes** (process: regenerate the manifest after this append) |

R2 (the "Draft" label on the title page) was left unchanged on purpose, matching the predecessor release. It is not counted.

Replacement for RC-M: regenerate the `audit/reports/pretag-check.md` line of `MANIFEST.sha256` from the file as it now stands (for example `shasum -a 256 audit/reports/pretag-check.md`), then re-stage both files and rerun `shasum -a 256 -c MANIFEST.sha256`. No text change is needed.

```
MUST-FIX: 1
COSMETIC: 0
COVERAGE: 8/8
VERDICT: FIXES-NEEDED
```
