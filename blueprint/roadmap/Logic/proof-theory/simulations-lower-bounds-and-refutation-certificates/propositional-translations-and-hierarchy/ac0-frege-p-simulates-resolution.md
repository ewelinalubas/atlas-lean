# AC^0-Frege p-simulates general resolution

Constant-depth Frege ($\mathrm{AC}^0$-Frege) polynomially simulates general resolution: every resolution refutation of a CNF formula $F$ translates in linear time into a depth-$2$ (or depth-$1$ in clause-normal Tait calculus) Frege refutation of $F$ of size $O(|\pi|)$.

Let $F$ be an unsatisfiable CNF formula and let $\pi = (C_1, \dots, C_m)$ be a general (DAG-like) resolution refutation of $F$ with $C_m = \bot$.

**Theorem (Reckhow; Krajíček).** There is a deterministic polynomial-time algorithm translating every resolution refutation $\pi$ of $F$ into a bounded-depth Frege refutation $\pi'$ of $F$ (using formulas of constant depth at most $2$, or depth $1$ in a sequent/Tait formulation with unbounded-fan-in disjunctions) such that $|\pi'| = O(|\pi|)$ (counted by total symbol length, with $O(m)$ lines). Hence $\mathrm{AC}^0$-Frege p-simulates general resolution.

**Proof sketch.** Represent each clause $C = (\ell_1 \vee \dots \vee \ell_r)$ directly as an unbounded-fan-in disjunction of literals (depth $1$, or depth $2$ including negations/implications). Each binary resolution step from $(A \vee x)$ and $(B \vee \neg x)$ to $(A \vee B)$ is simulated in $O(1)$ Frege/LK inferences (using cut on $x$, weakening, and contraction/associativity of $\vee$). Because DAG reuse of previously derived clauses is free in line-based Frege systems, the translated proof has $O(m)$ lines, total symbol size $O(|\pi|)$, and constant formula depth.

## Depends on

- [Bounded-depth Frege proofs](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/bounded-depth-frege-proofs.md)
- [Resolution refutation](../../../propositional-logic/resolution-size-and-width/is-resolution-refutation.md)
- [Polynomial-time translation of proofs](../../../propositional-logic/propositional-proof-complexity/polynomial-time-translation-of-proofs.md)

## Proof depends on

- [Bounded-depth Frege proofs](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/bounded-depth-frege-proofs.md)
- [Resolution refutation](../../../propositional-logic/resolution-size-and-width/is-resolution-refutation.md)

## Sources

- J. Krajíček, *Proof Complexity*, Encyclopedia of Mathematics and Its Applications 170, Cambridge University Press, 2019, [doi:10.1017/9781108242066](https://doi.org/10.1017/9781108242066) (Chapter 2 and Chapter 8: constant-depth Frege simulates resolution at depth $1$/$2$).
- S. Cook and P. Nguyen, *Logical Foundations of Proof Complexity*, Cambridge University Press, 2010, [doi:10.1017/CBO9780511676277](https://doi.org/10.1017/CBO9780511676277) (Chapter VII, Section VII.1: bounded-depth PK and resolution).
