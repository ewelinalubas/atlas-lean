# Oesterlé's (3.5.5)

Let `-d` be a fundamental discriminant, `h = h(-d)` its class number,
`Q_d^{réd}` the set of Gauss-reduced forms `q = (a, b, c)` of discriminant `-d` and `a(q) = a`,
and `P(d)` the set of primes dividing `d` other than the largest one. Assume the hypotheses of
Oesterlé's bound for `J(U*)` (`norm_oesterleIntegral_le_bound`: `M > 0`, `U ≥ 1`, `σ > 1`,
condition (C1) in coefficient form), with its constants `c₄ = M/72`, `c₅ = (2π⁴/3) M^{3/2}` and
`c₆ = 4π² e M^{3/2} sup(2, log 4M)`. Let `α₁` be a real number with
`∑_{q ∈ Q_d^{réd}} a(q)^{-1} ≤ α₁ ∏_{p ∈ P(d)} (1 + 1/p)` (Oesterlé's (3.5.1)). Then
`|J(U*)| ≤ c₅ α₅ h ∏_{p ∈ P(d)} (1 + 1/p)`, where
`α₅ = α₁ + (c₄/c₅) (h/√U) (|log(dM/U)| + 3)⁴ + (c₆/c₅) (h/√d)`.

The two error terms of the bound for `J(U*)` are multiplied by `∏_{p ∈ P(d)} (1 + 1/p) ≥ 1`.

In the name, `closingAlphaFive` stands for Oesterlé's `α₅`, which the statement writes out; it is
not a separate definition.

## Sources

- J. Oesterlé, *Nombres de classes des corps quadratiques imaginaires*, Séminaire Bourbaki exposé 631, Astérisque 121–122 (1985), 309–323, §3.5, (3.5.5) and `α₅` (pp. 318–319), with the constants of the bound for `J(U*)`.
