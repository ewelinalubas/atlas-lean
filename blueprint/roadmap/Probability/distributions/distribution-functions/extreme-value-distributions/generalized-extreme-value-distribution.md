# Generalized extreme-value distribution function, as a statement

For real location `μ`,
positive scale `σ`, and real shape `ξ`, the generalized extreme-value law has a distribution
function G with, for `z = (x - μ) / σ`: `G x = exp (-(1 + ξ z) ^ (-1 / ξ))` when `ξ ≠ 0` and
`1 + ξ z > 0`; `G` is the Gumbel distribution function with location `μ` and scale `σ` when `ξ = 0`;
`G x = 0` when `ξ > 0` and `z ≤ -1 / ξ`; `G x = 1` when `ξ < 0` and `z ≥ -1 / ξ`. Shape zero is
Gumbel, positive shape is Fréchet, and negative shape is reverse-Weibull (a finite upper endpoint).
Endpoint equality belongs to the constant branches. The Stieltjes bundle supplies monotonicity and
right continuity, and `IsDistributionFunction` supplies the limits zero and one at the two
infinities.

[qrm]: https://raw.githubusercontent.com/qrmtutorial/qrm/7ef6cf15b9f19775dfc1f58fb16d955cb4673de0/slides/qrm_05.pdf#page=5
[davis]: https://irma.math.unistra.fr/~guillou/meeting/Davis1.pdf#page=5

## Sources

- [QRM Tutorial, *Extreme value theory*][qrm], §5.1.1, Definition 5.2 and Theorem 5.3; §5.1.2, Theorem 5.7; [Richard A. Davis, *Extreme Value Theory in Time Series Analysis*][davis], Strasbourg (2008), slide 9.
