# Examination reports

Two process-separated AI examinations of the frozen source in [`../inputs/bp-trimmed-2026-12-21/`](../inputs/bp-trimmed-2026-12-21/) were held on 21 December 2026. Each followed the same sequence:

1. An initial attack on the stated results, written without access to the proofs. It was sealed and hashed before the proofs were opened.
2. A proof audit of the actual source.
3. A final report.

- **Exam A** checked the main criterion, the converse, the computation class, the one-row thresholds and the DCT-II. Verdict: passed, with four presentation corrections, which the paper applies.
- **Exam B** checked the two-row separation and its channel lemma. It also included a blind computation of the leading coefficient, sealed before the audit. Verdict: passed, with one dangling cross-reference, which the paper replaces by Appendix A.9.

The examiner was Claude Opus 5.5. The reports state their own exposure: neither initial attack was cold, because the examiner's context already held notes about the paper. The examinations are not independent expert peer review.

## Redactions

Each report's exposure note quoted the author's private assessment of the paper. Those phrases are replaced here by "[a private assessment, redacted]". Nothing else was changed. The SHA-256 digests below are for the originals, as sealed during the examinations, and for the copies in this folder. The audit reports and the sealed coefficient file are unchanged.

| File | Original (sealed) | This copy |
|---|---|---|
| `exam-a/FINAL.md` | `269b01fc6d8bbdd2b65c84293a3cbacce3fc7c249dd9f471fd4f2e009ce8fd9d` | `d684744b8ba62f209230a29d5f14b4efaea188aede554123ca5ab763cc5a1c17` |
| `exam-a/initial.md` | `467127c125c6b4989cc9f11c4016324c1da566ecc191a05592d524eef8a39788` | `6a53c859d8b2f5762d3bd9f8e8f0ca199cc2a2da6291d9702cdf2da0e1b75b72` |
| `exam-b/FINAL.md` | `15c21fba286d97cb9b345c6b8a18219a78f3b026b91c15787927c716b5cba84e` | `6cf5e8ab633cc04ded1a6c6556404c03f7b990b01f2241e46057b2c85a482aab` |
| `exam-b/initial.md` | `18a45153d4f52aa00d94c75f201111f1c1bb16edc3d28394c41fbbda6bdc711c` | `26af187f2721cd8023ef54b87104aa1fa6154ee6d093f3f50c03aa519f4cd7b4` |
