# Bite Blood Prob

Probability that one bite still causes blood-stage infection after `s ≥ 0`.
Conditional on batch size `k`, absence of blood infection has probability
`(1 - exp (-γ * s)) * (1 - relapseProb α μ γ s) ^ k`, by independence.
The probability interpretation requires nonnegative rates and `α + μ ≠ γ`.
