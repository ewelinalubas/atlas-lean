# Incomparability of Cutting Planes and Polynomial Calculus with Resolution

Cutting Planes ($\mathrm{CP}$) and Polynomial Calculus with Resolution ($\mathrm{PCR}(\mathbb{F})$) are incomparable under p-simulation over every field $\mathbb{F}$: $\mathrm{PCR}$ cannot p-simulate $\mathrm{CP}$ on $\mathrm{PHP}^{n+1}_n$, and $\mathrm{CP}$ cannot p-simulate Nullstellensatz or $\mathrm{PCR}(\mathbb{F})$ over any field.

Compare the Cutting Planes proof system $\mathrm{CP}$ and Polynomial Calculus with Resolution $\mathrm{PCR}(\mathbb{F})$ over any field $\mathbb{F}$.

**Theorem (Razborov; Mikša–Nordström; Göös–Kamath–Robere–Sokolov).**

1. *$\mathrm{PCR}(\mathbb{F})$ does not p-simulate $\mathrm{CP}$:* For every field $\mathbb{F}$, Cutting Planes refutes the pigeonhole principle $\mathrm{PHP}^{n+1}_n$ (and its bounded-degree graph-restricted / sparse variants $G\text{-}\mathrm{PHP}$) in polynomial size (Cook–Coullard–Turán 1987), whereas every Polynomial Calculus / $\mathrm{PCR}(\mathbb{F})$ refutation of $\mathrm{PHP}^{n+1}_n$ requires degree $\Omega(n)$ (Razborov 1998) and every $\mathrm{PCR}(\mathbb{F})$ refutation of sparse graph-restricted $\mathrm{PHP}$ on constant-degree bipartite expanders requires degree $\Omega(n)$ over $O(n)$ variables and hence exponential size $\exp(\Omega(n))$ (Mikša–Nordström 2015).
2. *$\mathrm{CP}$ does not p-simulate $\mathrm{PCR}(\mathbb{F})$:* Over every field $\mathbb{F}$, there exists an explicit family of unsatisfiable CNF formulas (derived via monotone-circuit / query-to-communication lifting from small-degree Nullstellensatz refutations) that admits polynomial-size constant-degree Nullstellensatz (and hence $\mathrm{PCR}(\mathbb{F})$) refutations while requiring exponential-size Cutting Planes refutations (Göös–Kamath–Robere–Sokolov 2019).

Consequently, $\mathrm{CP}$ and $\mathrm{PCR}(\mathbb{F})$ sit in incomparable branches between general resolution and stronger systems in the propositional p-simulation partial order.

**Proof sketch.** Direction (1) combines Cook–Coullard–Turán's polynomial-size $\mathrm{CP}$ refutation of $\mathrm{PHP}$ (and graph-restricted $\mathrm{PHP}$) with Razborov's $\Omega(n)$ degree lower bound and Mikša–Nordström's $\Omega(n)$ degree and $\exp(\Omega(n))$ size lower bound for $\mathrm{PCR}(\mathbb{F})$ on sparse bipartite-expander $\mathrm{PHP}$ (where the number of variables is $O(n)$, making the size-degree relation yield exponential size). Direction (2) applies Göös–Kamath–Robere–Sokolov's separation of Nullstellensatz over any field $\mathbb{F}$ from Cutting Planes via lifted search problems and monotone real circuit lower bounds.

## Depends on

- [Polynomial Calculus proof system](../../bounded-depth-frege-and-resk/linear-algebra-in-proof-complexity/polynomial-calculus-resolution.md)
- [Nullstellensatz proof system](../../algebraic-and-semialgebraic-proof-systems/nullstellensatz-proof-system.md)
- [Cutting planes equals facelike stabbing planes](../../resolution-tradeoffs-lifting-and-qbf/lifting-and-branch-and-cut/cutting-planes-equal-facelike-stabbing-planes.md)
- [Polynomial-time translation of proofs](../../../propositional-logic/propositional-proof-complexity/polynomial-time-translation-of-proofs.md)

## Proof depends on

- [Polynomial Calculus proof system](../../bounded-depth-frege-and-resk/linear-algebra-in-proof-complexity/polynomial-calculus-resolution.md)
- [Nullstellensatz proof system](../../algebraic-and-semialgebraic-proof-systems/nullstellensatz-proof-system.md)
- [Haken's lower bound for the pigeonhole principle](../../../propositional-logic/propositional-proof-complexity/haken-s-lower-bound-for-the-pigeonhole-principle.md)

## Sources

- A. A. Razborov, "Lower bounds for the polynomial calculus", *Computational Complexity* 7(4):291–324, 1998, [doi:10.1007/s000370050013](https://doi.org/10.1007/s000370050013) (Theorem 4.1: $\Omega(n)$ degree lower bound for $\mathrm{PC}$ on $\mathrm{PHP}$).
- M. Mikša and J. Nordström, "A generalized method for proving polynomial calculus degree lower bounds", in *CCC 2015*, LIPIcs 33, Schloss Dagstuhl, 2015, pp. 467–487, [doi:10.4230/LIPIcs.CCC.2015.467](https://doi.org/10.4230/LIPIcs.CCC.2015.467) (exponential $\mathrm{PCR}(\mathbb{F})$ size lower bound on sparse graph-restricted $\mathrm{PHP}$).
- W. Cook, C. R. Coullard, and G. Turán, "On the complexity of cutting-plane proofs", *Discrete Applied Mathematics* 18(1):25–38, 1987, [doi:10.1016/0166-218X(87)90039-4](https://doi.org/10.1016/0166-218X(87)90039-4) (Section 2: polynomial-size $\mathrm{CP}$ refutation of $\mathrm{PHP}^{n+1}_n$).
- M. Göös, P. Kamath, R. Robere, and D. Sokolov, "Adventures in monotone complexity and TFNP", in *ITCS 2019*, LIPIcs 124, Schloss Dagstuhl, 2019, pp. 38:1–38:19, [doi:10.4230/LIPIcs.ITCS.2019.38](https://doi.org/10.4230/LIPIcs.ITCS.2019.38) (Theorem 2 / Corollary 3: Nullstellensatz over any field $\mathbb{F}$ is exponentially stronger than Cutting Planes).
