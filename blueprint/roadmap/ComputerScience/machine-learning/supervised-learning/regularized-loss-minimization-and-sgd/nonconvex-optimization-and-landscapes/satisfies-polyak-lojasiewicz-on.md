# Local `μ`-PL condition on `U`

Given a nonempty `U ⊆ ℝ^d` with
`inf_{x ∈ U} f x = f*`, `f` satisfies the `μ`-PL inequality on `U` if
`μ * (f x - f*) ≤ 1 / 2 * ‖gradient f x‖ ^ 2` for every `x ∈ U`. No convexity
is required. The `U.Nonempty` hypothesis excludes the degenerate empty-`U`
case: Mathlib's real `sInf ∅ = 0` could otherwise coincide with `f*`, while
the mathematical infimum over the empty set is `+∞`.
