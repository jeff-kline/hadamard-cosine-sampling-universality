# Reproducing the paper

The paper has no numerical component: every theorem is proved on paper. A Lean 4 formalization checks parts of the proofs (see below and the README's Lean table); no claim of the paper depends on it.

Run `make paper` to rebuild [the PDF](paper/main.pdf) with pdfLaTeX (packages geometry, amsmath, amssymb, amsthm, fancyhdr, xcolor, array, tikz, microtype, hyperref), using three passes and a fixed timestamp. Two builds give identical bytes.

The release manifest gives SHA-256 digests of the tracked files. Run `shasum -a 256 -c MANIFEST.sha256` in an extracted candidate to verify them. [Manifest](MANIFEST.sha256)

## Lean formalization

`make lean` builds the Lean 4 project in `lean/` (Lean v4.36.0, Mathlib pinned in `lean/lake-manifest.json`) and fails on any warning. It then writes the axioms of the 163 declarations listed in `lean/SamplingBPAudit.lean` to `build/lean-axioms.txt` and compares that report with [`evidence/lean-axioms.txt`](evidence/lean-axioms.txt), printing a MATCH line when they are equal. It was not run on the author's laptop (no Lean install, and the Mathlib cache is several gigabytes). The evidence is GitHub Actions run 51077199682 on commit f944510 of `main`: success, no warnings, no placeholders (`sorry`, `admit`, `native_decide`, `axiom`), and every listed declaration depends only on `propext`, `Classical.choice` and `Quot.sound` (`reflect_involutive` uses only `propext` and `Quot.sound`). `evidence/lean-axioms.txt` is that run's axiom report.

The formalization was developed on the branch `lean`, whose tip 88815ec also built successfully (run 50988110037), and was merged into `main` in merge commit e184e86. The only change under `lean/` since that tip is the package version in `lean/lakefile.toml` (1.1.0 to 1.0.0), and nothing under `lean/` has changed since f944510. The statement-fidelity audits are [`audit/lean-fidelity-S-01.md`](audit/lean-fidelity-S-01.md) and [`audit/lean-fidelity-DML-01.md`](audit/lean-fidelity-DML-01.md). The check of every sentence that describes the formalization is [`audit/lean-prose-check.md`](audit/lean-prose-check.md). The lanes' round reports are in [`lean/rounds/`](lean/rounds/).

## Candidate record

The working notes given to the reviewers are frozen in [`audit/inputs/`](audit/inputs/) with SHA-256 digests ([inputs](audit/INPUTS-2026-12-21.sha256)). The reading copy `paper/main.pdf` has SHA-256 `a435bdb87094ecef7254c3d3a23eaaf4c933f58673e29c6ab8efbaf213beb7e8`. Its title page carries the version DOI; the PDF tagged as v1.0.0, without it, has SHA-256 `329139f7ce43fdcaa04535873eea9a148fdef96eec143825b4620fcacb48167c`, and `make paper` on the Zenodo archive reproduces it.
