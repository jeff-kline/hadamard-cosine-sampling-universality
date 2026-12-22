# Lane L, round 01: statements of the conditional sufficiency layer

| declaration | paper sentence |
|---|---|
| `rowSpan` | §7.1: the measured row space, the range of `P` |
| `IsCert` | §7.1: a row vector equal to the signs on `S` and of modulus at most `1 - t` elsewhere |
| `GapOn` | (51): `‖SQS‖ ≤ 1 - c` |
| `ApproxShape` | §6.4: within `η√n` of some `g` equal to the signs (times `B`) on `S` and small elsewhere |
| `RepairGood` | Lemma 6.1: for any fixed `r` with `Sr = 0`, `‖r‖² ≤ n v₀`, with conditional probability at least `1 - ε` over the reserve there is `u` with `Su = 0`, `‖r - u‖_∞ ≤ t` |
| `WitnessAbove` | §7.2–§7.3, above `Δ`: the comparison equals `B` on `S`, at most `τ` elsewhere, and the witness is within any tolerance of it |
| `GapInput` | §5 and (51), at base rate above the support rate |
| `RepairInput` | Lemma 6.1 with `0 < ρ < b < 1` |
| `WitnessBelow` | §7.3, below `Δ`: a kernel vector close to a comparison with derivative at most `-κn` |
| `sufficiency_of_inputs` | §7.3, "Above d" |
| `failure_below_of_input` | §7.3, "Below d" |

## Accepted change to `RepairInput`

The round brief quantified over all `ρ, λ, β` in `(0,1)`. The coordinator accepted the added restriction
`ρ < λ`. Without it the statement fails for generic transforms: with far fewer rows than support points the
only row-space vector vanishing on `S` is `0`, so a residual concentrated on one coordinate cannot be
repaired. The paper's Lemma 6.1 assumes `0 < ρ < b < 1`. The restriction weakens the hypothesis, so the
conditional theorem is stronger.
