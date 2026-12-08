# The closing inequalities of Oesterlé's proof

Let `M > 0`, `γ(s) = M^s Γ(s)²` and
`Ψ = L(ψ, ·)`, and assume the hypotheses of the evaluation of `J(U)`: `Ψ'` agrees with `Ψ` on
`Re s > 1` and is defined on an open set `W ⊇ {Re s ≥ 1}`, `γΨ'` is of rapid decay in the vertical
strips of `Re s ≥ 1`, `Ψ' = (s - 1) Ψ₁` on `W` with `Ψ₁` holomorphic on `W` and `Ψ₁(1) ≠ 0`,
`σ > 3/2`, `0 < η ≤ 1/4`, `η' > 0` and the rectangle `[1 - η, σ] × [-η', η']` lies in `W` (`hR`).
Assume Oesterlé's condition (C1) on `ψ`, `|ψ_n n^{-1/2}| ≤ z_n` with `z_n` the coefficients of
`ζ(2s)²`, and let `σ' > 1`. Write
`J(H, τ) = ∫_{Re s = τ} d^{s-1} γ(s) Ψ(s) H(s) (s - 1)^{-3} ds/2πi` (`oesterleIntegral`), and let
* `c₁ = M Ψ₁(1)`, `c₂ = φ'(1)/φ(1)` for `φ(s) = M^s Γ(s)² Ψ₁(s)`, and
  `c₃ = ∫_Δ |γ(s) Ψ'(s) (s - 1)^{-3}| |ds| / 2π` over the indented path `Δ` with apex `1`
  (`residueRemainderConst M Ψ' η η'`);
* `c₄ = M/72`, `c₅ = (2π⁴/3) M^{3/2}` and `c₆ = 4π² e M^{3/2} max(2, log 4M)`; Oesterlé prints
  `c₄ = M/96`; `c₄ = M/72` is the constant that the proof of Proposition 1 a) gives.

There are `λ₀` and a function `c₇` with `c₇(λ) → 0` as `λ → ∞` such that the following holds for
every `λ ≥ λ₀`. Let `-d` be a fundamental discriminant, `h = h(-d)`, `m = oesterleM h`,
`U = (√d/2)^{1/m}` (`oesterleU d h`), `V = (d/4)^{1/h}`, `P(d)` the set of primes dividing `d`
other than the largest, and `P_U(d) = {p ∈ P(d) : p < U}`. Let `G = ∑ g_n n^{-s}` converge
absolutely on `Re s > 3/2` and equal `∏_p G_p` there, where `G_p` are Oesterlé's Euler factors with
parameters `α_p, β_p, α'_p, β'_p` of absolute value at most `√p` (C2), and let
`|g_n n^{-1/2}| ≤ (b ⍟ b)(n)` for `n ≥ 1`, where `b` are the coefficients of the series of the
reduced forms of discriminant `-d` (C1). Let `G(U, s) = ∏_{p < U} G_p(s)`, and put
* `α₁ = (1 + h/U)(1 + V^{-1})/(1 - V^{-1})`, `α₂ = ((1 - V^{-1/2})/(1 + V^{-1/2}))²`,
  `α₃ = 4 V^{-1/2} log V / (1 - V^{-1})`, `α₄ = (1 + V^{-1/2})²/(1 - V^{-1/4})⁴`;
* `α₅ = α₁ + (c₄/c₅)(h/√U)(|log(dM/U)| + 3)⁴ + (c₆/c₅)(h/√d)`;
* `α₆ = α₂ (1 + (∑_{p ∈ P_U(d)} Re(G_p'(1)/G_p(1)) - α₃ + Re c₂ -
  (c₃ α₄/|c₁|) ∏_{p ∈ P_U(d)} (1 - p^{-1/4})^{-2}) / log d)` (`closingAlphaSix`).

If `d ≥ e^{λh}`, then:
* (3.5.1) `1 ≤ ∑_q 1/a_q ≤ α₁ ∏_{p ∈ P(d)} (1 + 1/p)`, the sum over the reduced forms
  `q = (a_q, b_q, c_q)` of discriminant `-d`;
* (3.5.2) `α₂ ∏_{p ∈ P_U(d)} |G_p(1)| ≤ |G(U, 1)|`;
* (3.5.3) `∑_{p ∈ P_U(d)} Re(G_p'(1)/G_p(1)) - α₃ ≤ Re(G'(U, 1)/G(U, 1))`;
* (3.5.4) `|G(U, s)| ≤ α₄ ∏_{p ∈ P_U(d)} (1 - p^{-1/4})^{-2} |G(U, 1)|` for `Re s ≥ 3/4`;
* (3.5.5) `|J(U*)| ≤ c₅ α₅ h ∏_{p ∈ P(d)} (1 + 1/p)`, where `J(U*) = J(G*, σ' + 1/2)` and `G*` is
  the series of the `g_n` over the `n` with a prime factor at least `U`;
* (3.5.6) `|c₁| α₆ log d ∏_{p ∈ P_U(d)} |G_p(1)| ≤ |J(U)|`, where `J(U) = J(G(U, ·), σ)`;
* `V ≥ e²`, `α₆ > 0`, `α₅/α₆ ≤ 1 + c₇(λ)` and
  `α₅ ∏_{p ∈ P(d), p ≥ U} (1 + 1/p) ≤ (1 + c₇(λ)) α₆`.

The statement is existential and does not record Oesterlé's claim that `λ₀` and `c₇` are
effectively computable.

## Sources

- J. Oesterlé, *Nombres de classes des corps quadratiques imaginaires*, Séminaire Bourbaki exposé 631, Astérisque 121–122 (1985), 309–323, §3.5, `V`, `P(d)`, (3.5.1)–(3.5.6), `α₁`–`α₆`, `λ₀` and `c₇(λ)` (pp. 318–319), with `P(d)` restricted to the primes below `U` in (3.5.2)–(3.5.4) and `α₆`, and `Re c₂` in `α₆`.
