# Lane D, round 01: statements

Paper sentences are from §2 (eq. (S)) and §10.1. All names are in the namespace `SamplingBP`.
Every statement holds for every `n`, including `n = 0`.

## SamplingBP/Hypothesis.lean

| Declaration | Paper sentence |
|---|---|
| `EntryBounds U K L` | "For fixed constants K, L we assume max\|U_ai\| ≤ K/√n, ‖B − J_n‖_op ≤ L/√n" (eq. (S)). The norm bound is written as sums of squares in both orientations. |
| `sum_sq_transpose_le` | None: a matrix and its transpose have the same Euclidean operator norm. |
| `entryBounds_iff_forward`, `entryBounds_iff_transpose` | None: either orientation alone is equivalent to the definition. |
| `EntryBounds.mul_diagonal_signs` | "Column sign changes preserve both bounds." |

## SamplingBP/DCT

| Declaration | Paper sentence |
|---|---|
| `dct n` | "The real orthonormal DCT-II has H_0i = 1/√n and H_ai = √(2/n) cos(πa(i+1/2)/n) (a > 0)." |
| `abs_dct_le` | "The orthonormal DCT-II has K = √2" |
| `dct_sq_sub_of_eq_zero` | "row zero of B − J_n vanishes" |
| `dct_sq_sub_of_ne_zero` | "Its other entries are n⁻¹ cos(2πa(i+1/2)/n)." |
| `cosSum_eq_zero` | "The cosine sums vanish for 1 ≤ l < 2n" (here for 0 < \|l\| < 2n) |
| `cosSum_two_mul`, `cosSum_add_two_mul` | "at the alias frequency n the half-step phase gives −1" (frequency 2n in the doubled variable) |
| `sum_cos_mul_cos` | "The product-to-sum formula" |
| `dct_mul_transpose` | "gives orthogonality" |
| `dct_gram_of_eq_zero`, `dct_gram` | "For a, c > 0 the row Gram is [(B−J_n)(B−J_n)ᵀ]_ac = (1_{a=c} − 1_{a+c=n})/(2n)." |
| `dct_sum_sq_transpose_le`, `dct_sum_sq_transpose_attained`, `dct_sum_sq_transpose_eq_zero` | "‖B − J_n‖_op = 1/√n for n ≥ 3 and 0 for n = 1, 2": upper bound, equality for n ≥ 3, zero for n ≤ 2. |
| `dct_sum_sq_transpose_eq` | "on nonzero indices this is (I − R)/(2n)", with R the permutation a ↦ n − a. |
| `dct_entryBounds` | Corollary `cor:dct`: "The DCT-II satisfies (S) with K = √2, L = 1 along arbitrary orders." |
| `dct_entryBounds_signs` | The same in the signed coordinates U = H diag(σ). |

Not stated: the recovery conclusions of Corollary `cor:dct`.
