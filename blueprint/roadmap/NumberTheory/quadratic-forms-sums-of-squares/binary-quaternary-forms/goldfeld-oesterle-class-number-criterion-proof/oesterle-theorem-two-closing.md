# Closing the proof of Théorème 2

Let `M > 0`, `γ(s) = M^s Γ(s)²` and `Ψ = L(ψ, ·)`, and
assume the hypotheses of the evaluation of `J(U)`: `Ψ'` agrees with `Ψ` on `Re s > 1` and is
defined on an open set `W ⊇ {Re s ≥ 1}`, `γΨ'` is of rapid decay in the vertical strips of
`Re s ≥ 1`, `Ψ' = (s - 1) Ψ₁` on `W` with `Ψ₁` holomorphic on `W` and `Ψ₁(1) ≠ 0`, `σ > 3/2`,
`0 < η ≤ 1/4`, `η' > 0` and the rectangle `[1 - η, σ] × [-η', η']` lies in `W`. Assume also
Oesterlé's condition (C1) on `ψ`, `|ψ_n n^{-1/2}| ≤ z_n` with `z_n` the coefficients of `ζ(2s)²`,
and that `Ψ` converges absolutely on `Re s > 1`. Let `c₁ = M Ψ₁(1)` and `c₅ = (2π⁴/3) M^{3/2}`.

There are `λ₀`, a function `c₇` with `c₇(λ) → 0` as `λ → ∞` and a function `κ` with `κ(λ) ≥ 1`
for `λ ≥ λ₀` such that the following holds for every `λ ≥ λ₀`. Let `-d` be a fundamental
discriminant with `d > 4`, `h = h(-d)` and `P(d)` the set of primes dividing `d` other than the
largest. Let `G = ∑ g_n n^{-s}` and `F` satisfy:
* `G` converges absolutely on `Re s > 3/2` and equals `∏_p G_p` there, where `G_p` are Oesterlé's
  Euler factors with parameters `α_p, β_p, α'_p, β'_p` of absolute value at most `√p` (C2);
* `|g_n n^{-1/2}| ≤ (b ⍟ b)(n)` for `n ≥ 1`, where `b` are the coefficients of the series of the
  reduced forms of discriminant `-d` (C1);
* `F` is entire, `F(s) = d^s M^s Γ(s)² Ψ(s) G(s)` for `Re s > 3/2`, `F` is of rapid decay in every
  vertical strip, `F(2 - s) = F(s)`, and `F = (s - 1)³ F₁` with `F₁` entire.

Then `min(1, ∏_{p ∈ P(d)} |G_p(1)|/(1 + p^{-1})) log d ≤ sup(λ, (c₅/|c₁|)(1 + c₇(λ)) κ(λ)) h`.
The statement is existential; it does not record Oesterlé's claim (p. 319) that `c₇` is
effectively computable.

## Sources

- J. Oesterlé, *Nombres de classes des corps quadratiques imaginaires*, Séminaire Bourbaki exposé 631, Astérisque 121–122 (1985), 309–323, end of §3.5 (p. 319), the case distinction `d ≥ e^{λh}` and the constant of Théorème 2.
