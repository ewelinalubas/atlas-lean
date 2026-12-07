# Forward RHS

Forward-equation right-hand side for liver burden `i` and blood multiplicity `j`.
Bites have Poisson intensity `a * IM t` and add an independent geometric batch and
one primary infection. Each dormant hypnozoite independently activates at rate `α`
or dies at rate `μ`; each primary infection or relapse clears at rate `γ`.
Incoming transitions from a negative blood multiplicity are absent.
