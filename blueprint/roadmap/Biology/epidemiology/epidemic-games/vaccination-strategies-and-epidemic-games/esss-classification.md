# ESSS classification under dynamic vaccine supply

Let the rates satisfy `λ > 0`, `r, d ≥ 0`,
`b > d`, `ν_b > 0` and `ν_e ≥ 0`, and the costs `c_{v_2}, c̄_{v_2} > 0`. Write `ρ = λ / (r + b)`,
`θ*_nv = 1 - 1 / ρ`, `ψ*_e` for the source's
`(-(b + ν_b - ν_e) + √((b + ν_b - ν_e)² + 4 ν_e ν_b)) / (2 ν_e)` if `ν_e > 0` and `ν_b / (b + ν_b)`
if `ν_e = 0`, `ψ*_o = ν_b / (b ρ - ν_e)`, `θ*_o = θ*_nv - ψ*_o`, `T = b ρ - ν_b / θ*_nv`, and, when
`k` influencers are vaccinated, `h` for the net cost of vaccinating (`incentive`),
`h_i = h(θ*_nv, 0)`, `h_v = h(0, ψ*_e)` and `h^o_v = h(θ*_o, ψ*_o)`. ESSS (`IsESSS`) are taken among
the follow-the-crowd responses `π(β) = min {β ψ, 1}` (`fc β`) with `β ≥ 0`, and the limit of an ESSS
is its state `x = (θ, ψ, η)`, with equilibrium response `q* = π(β)(θ, ψ)`. For every `k`:

1. If `ρ ≤ 1` and `h(0, 0) > 0`, then `π(0)` is an ESSS with `q* = 0` and limit `(0, 0)`.

Assume now `ρ > 1`.

2. If `h_i > 0`, then `π(0)` is an ESSS with `q* = 0` and limit `(θ*_nv, 0)`.
3. If `h_v < 0` and `ν_e > T`, some `π(β)` is an ESSS with `q* = 1` and limit `(0, ψ*_e)`.
4. If `h^o_v < 0` and `ν_e < T`, then `θ*_o > 0` and some `π(β)` is an ESSS with `q* = 1` and
   limit `(θ*_o, ψ*_o)`.
5. If `ν_e ≠ T`, `h_i ≤ 0`, not both `h_v < 0` and `ν_e > T`, and not both `h^o_v < 0` and
   `ν_e < T`, then no `π(β)` is an ESSS.
6. There are never both an eradicating ESSS (limit with `θ = 0`) and a co-occurring ESSS
   (`q* = 1` and limit with `θ > 0`).
7. If `ν_e ≠ T`, complete eradication (`CompleteEradication`) holds iff `h_i ≤ 0`, `h_v < 0` and
   `ν_e > T`.
8. Assume `ν_e > T`, `c_i ≥ 0`, `M ≥ 1`, `c_{v_1} < c_f(M)` and `c_f` monotone. Then `h_i` and
   `h_v` are strictly antitone in `k`; `h_i(M) ≤ h_v(M) < 0`, with `h_i(M) < h_v(M)` if
   `c_i > 0`; and the least `k̄` with `h_v(k̄) < 0` and `h_i(k̄) ≤ 0` exists, is at most `M`,
   and complete eradication holds iff `k ≥ k̄`.

Finally, a non-vaccinating ESSS can coexist with either of the others:

9. There are rates and costs satisfying the conditions above, with `ρ > 1`, and a `k` for which
   `π(0)` is an ESSS with `q* = 0` and limit `(θ*_nv, 0)` and some `π(β)` is an ESSS with
   `q* = 1` and limit `(0, ψ*_e)`; and there are such rates, costs and `k` for which `π(0)` is an
   ESSS with `q* = 0` and limit `(θ*_nv, 0)` and some `π(β)` is an ESSS with `q* = 1` and limit
   `(θ*_o, ψ*_o)`, where `θ*_o > 0`.

## Sources

- V. Singh and V. Kavitha, "Stochastic vaccination game among influencers, leader and public", arXiv:2304.02380v2 (2023), Section 3: ODE (2), Lemmas 1 and 2 with Table 1 (the attractors), Definition 1 (ESSS), Eqs. (4) and (6) (`h`, `h_i`, `h_v`, `h^o_v`), and Section 3.1: Lemma 3 (items 1–5) with its proof in Appendix A, the remark after Lemma 3 that the eradicating and co-occurring ESSS cannot coexist (item 6), Eq. (7) and the paragraph "Complete Eradication" (item 7), and Theorem 1 with assumption A.1 and the remark that `c_f` increases (item 8), for the follow-the-crowd responses `ϖ(ψ) = min {1, β ψ}` of Section 3. Footnote 4 of Section 3 excludes `ν_e = T` (items 5 and 7). The source states `ν_b > 0` and `ν_e ≥ 0` (Section 3); the other sign conditions on the rates and costs are implicit in it. Item 9 makes precise the remark after Lemma 3 that multiple ES-limits are possible. Not stated in the cited source: `h(0, 0) > 0` in item 1 (for `h(0, 0) < 0` the best response at `(0, 0)` is `1`), `c_i ≥ 0` and `M ≥ 1` in item 8 (with `c_i > 0` for `h_i(M) < h_v(M)`), and the parameters of item 9.
