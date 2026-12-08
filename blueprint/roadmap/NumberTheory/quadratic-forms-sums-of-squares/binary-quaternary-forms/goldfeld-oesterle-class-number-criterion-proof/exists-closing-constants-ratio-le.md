# The ratio of Oesterlé's closing constants

Let `M > 0`, `c₁ ≠ 0`, and let `c₂`, `c₃` be
any constants (in the application, `c₁`, `c₂`, `c₃` are the constants of the evaluation of
`J(U)`, which depend only on `Ψ`, `M` and the path `Δ`). There are
`λ₀` and a function `c₇` with `c₇(λ) → 0` as `λ → ∞` such that the following holds for every
`λ ≥ λ₀`. Let `-d` be a fundamental discriminant, `h = h(-d)` its class number, with
`d ≥ e^{λh}`, let `U = (√d/2)^{1/m}` be Oesterlé's parameter (`oesterleU`), where `m = oesterleM h`
is the least integer `m ≥ 1` with `m² + m ≥ h/2`, or `3/2` if `h = 4`, let `V = (d/4)^{1/h}`,
`P(d)` the set of primes dividing `d` other than the largest one, `P ⊆ P(d)`, and let
`α_p, β_p, α'_p, β'_p` satisfy (C2), `|α_p|, |β_p|, |α'_p|, |β'_p| ≤ √p` for every prime `p`.
With `α₁ = (1 + h/U)(1 + V^{-1})/(1 - V^{-1})`,
`α₅ = α₁ + (c₄/c₅)(h/√U)(|log(dM/U)| + 3)⁴ + (c₆/c₅)(h/√d)`, where `c₄ = M/72`,
`c₅ = (2π⁴/3) M^{3/2}` and `c₆ = 4π² e M^{3/2} max(2, log 4M)` (the constants of the bound for
`J(U*)`; Oesterlé prints `c₄ = M/96`, p. 317, and the larger `M/72` is used here), and
`α₆ = closingAlphaSix α β α' β' P V d c₁ c₂ c₃`:
`V ≥ e²`, `α₆ > 0`, `α₅/α₆ ≤ 1 + c₇(λ)`, and even
`α₅ ∏_{p ∈ P(d), p ≥ U} (1 + 1/p) ≤ (1 + c₇(λ)) α₆`, which absorbs the primes of `P(d)` at least
`U`. The statement is existential and does not record Oesterlé's claim that `λ₀` and `c₇` are
effectively computable. `λ₀` and `c₇` depend only on `M`, `c₁`, `c₂` and `c₃`, not on `d`, `h`,
`P` or the `α_p, β_p, α'_p, β'_p`.

## Sources

- J. Oesterlé, *Nombres de classes des corps quadratiques imaginaires*, Séminaire Bourbaki exposé 631, Astérisque 121–122 (1985), 309–323, §3.5, `λ₀` and `c₇(λ)` with `α₆ > 0` and `α₅/α₆ ≤ 1 + c₇(λ)` (p. 319, "on vérifie aisément"), with `α₆` taken over any `P ⊆ P(d)`, such as the primes of `P(d)` below `U`, in place of `P(d)`; `V ≥ e²` and the bound for `α₅ ∏_{p ∈ P(d), p ≥ U} (1 + 1/p)` are derived here. No source cited here states these derived bounds.
