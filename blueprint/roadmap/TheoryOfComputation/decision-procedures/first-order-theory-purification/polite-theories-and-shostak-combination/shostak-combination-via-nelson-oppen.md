# Reduction of Shostak theory combination to Nelson–Oppen

Every Shostak theory (having no trivial $1$-element model) is convex and stably infinite, and combining multiple disjoint Shostak theories reduces cleanly to deterministic Nelson–Oppen combination while disjoint non-collapsing canonizers compose directly.

Let $T_1, \dots, T_k$ be pairwise signature-disjoint Shostak theories (each consistent, with no trivial $1$-element model, canonizer $\sigma_i$, and algebraic solver $\mathrm{solve}_i$).

**Theorem (Barrett–Dill–Stump; Shankar–Rueß; Krstić–Conchon).**

1. *Convexity and stable infiniteness:* Every Shostak theory $T_i$ is convex with respect to equations (if $T_i \models E \to \bigvee_{j=1}^m (x_j = y_j)$ for a finite conjunction $E$ of literals, then $T_i \models E \to (x_j = y_j)$ for some $j$), and because $T_i$ has no trivial $1$-element model, $T_i$ is stably infinite.
2. *Combination of canonizers (Shankar–Rueß; Krstić–Conchon):* If every $T_i$ is *non-collapsing* (no non-variable term $t$ is provably equal to a variable, or under Krstić–Conchon's explicit collapse-handling construction), the disjoint union $T = T_1 \cup \dots \cup T_k$ admits a computable combined canonizer $\sigma$ built by bottom-up interleaving of $\sigma_1, \dots, \sigma_k$.
3. *Reduction to Nelson–Oppen (Barrett–Dill–Stump; Shankar–Rueß):* Running each Shostak component inside the deterministic Nelson–Oppen framework (sharing entailed equalities between shared variables read off from syntactic identity $\sigma_i(S_i(x)) \equiv \sigma_i(S_i(y))$ in each component's canonized solved form) yields a sound, terminating, and complete decision procedure for quantifier-free satisfiability in $\mathrm{EUF} \cup T_1 \cup \dots \cup T_k$.

**Proof sketch.** For (1), solving all equations in $E$ produces a single idempotent solved-form substitution $S$ whose free-variable instantiations yield models falsifying all non-entailed disequations simultaneously, proving convexity; stable infiniteness then follows from the non-triviality hypothesis. For (2), Krstić and Conchon analyze variable-abstraction canonization and show how non-collapsingness (or explicit collapse elimination) guarantees confluence and completeness of interleaved canonization. For (3), convexity and stable infiniteness of each $T_i$ place $\mathrm{EUF} \cup T_1 \cup \dots \cup T_k$ directly inside deterministic Nelson–Oppen combination.

## Depends on

- [Shostak theories: canonizers and algebraic solvers](shostak-canonizer-and-algebraic-solver.md)
- [Deterministic Nelson–Oppen combination for convex theories](../../satisfiability-modulo-theories/nelson-oppen-for-convex-theories.md)

## Proof depends on

- [Ruess–Shankar soundness, termination and completeness of Shostak congruence closure](shostak-congruence-closure-completeness.md)
- [Deterministic Nelson–Oppen combination for convex theories](../../satisfiability-modulo-theories/nelson-oppen-for-convex-theories.md)
- [Convex theories without trivial models are stably infinite](../../satisfiability-modulo-theories/convex-theories-are-stably-infinite.md)

## Sources

- C. W. Barrett, D. L. Dill, and A. Stump, "A generalization of Shostak's method for combining decision procedures", in *FroCoS 2002*, LNCS 2309, Springer, 2002, pp. 132–147, [doi:10.1007/3-540-45988-X_11](https://doi.org/10.1007/3-540-45988-X_11) (Sections 3–5: Shostak combination as an instance of Nelson–Oppen).
- N. Shankar and H. Rueß, "Combining Shostak theories", in *RTA 2002*, LNCS 2378, Springer, 2002, pp. 1–18, [doi:10.1007/3-540-45610-4_1](https://doi.org/10.1007/3-540-45610-4_1) (Sections 3–5: combining Shostak canonizers and solvers).
- S. Krstić and S. Conchon, "Canonization for disjoint unions of theories", *Information and Computation* 199(1–2):87–106, 2005, [doi:10.1016/j.ic.2004.11.001](https://doi.org/10.1016/j.ic.2004.11.001) (Theorems 1 and 2: combined canonizers for non-collapsing and general disjoint unions).
