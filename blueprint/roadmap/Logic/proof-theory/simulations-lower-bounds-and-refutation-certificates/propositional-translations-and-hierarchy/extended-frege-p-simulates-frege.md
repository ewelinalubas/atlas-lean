# Extended Frege p-simulates Frege

Every Frege proof is trivially an Extended Frege proof with zero extension axioms, and conversely any Extended Frege proof is equivalent up to polynomial size to a Frege proof operating over Boolean circuits (DAG representations of formulas).

Let $\mathcal{F}$ be a Frege system and let $EF$ be the corresponding Extended Frege system adding the extension rule permitting introduction of fresh extension variables $e \leftrightarrow \varphi$ (where $e$ does not occur in $\varphi$, earlier lines, or the conclusion).

**Theorem (Cook–Reckhow; Krajíček).**

1. *Immediate p-simulation:* $EF$ p-simulates $\mathcal{F}$ via the identity map (every $\mathcal{F}$-proof is an $EF$-proof making no use of the extension rule).
2. *Equivalence with circuit-Frege:* Up to polynomial simulation, $EF$ is p-equivalent to Frege proofs whose lines are Boolean circuits (DAGs) rather than trees/formulas, and to Substitution Frege ($SF$, Frege augmented with a simultaneous substitution rule).

Whether $\mathcal{F}$ p-simulates $EF$ (equivalently whether circuit-Frege can be simulated by formula-Frege with polynomial overhead) is one of the central open problems of propositional proof complexity.

**Proof sketch.** Part (1) is immediate by inclusion of derivations. For part (2), an extension axiom $e_g \leftrightarrow \mathrm{op}(e_{g_1}, e_{g_2})$ for each internal gate $g$ of a circuit simulates circuit-Frege in $EF$ with linear blow-up, and conversely unwinding extension definitions inside a DAG proof turns an $EF$-proof into a circuit-Frege proof of the same size; Krajíček and Pudlák (1989) proved p-equivalence of $EF$ and $SF$.

## Depends on

- [Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/frege-system.md)
- [Extended Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/extended-frege-system.md)
- [Polynomial-time translation of proofs](../../../propositional-logic/propositional-proof-complexity/polynomial-time-translation-of-proofs.md)

## Proof depends on

- [Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/frege-system.md)
- [Extended Frege proof systems](../../extended-frege-and-bounded-arithmetic/extended-and-substitution-frege/extended-frege-system.md)

## Sources

- S. A. Cook and R. A. Reckhow, "The relative efficiency of propositional proof systems", *Journal of Symbolic Logic* 44(1):36–50, 1979, [doi:10.2307/2273702](https://doi.org/10.2307/2273702) (Section 4: Frege, Extended Frege, and Substitution Frege).
- J. Krajíček and P. Pudlák, "Propositional proof systems, the consistency of first order theories and the complexity of computations", *Journal of Symbolic Logic* 54(3):1063–1079, 1989, [doi:10.2307/2274765](https://doi.org/10.2307/2274765) (Theorem 4.4: p-equivalence of $EF$ and $SF$).
