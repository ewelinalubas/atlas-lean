# Ruess–Shankar soundness, termination and completeness of Shostak congruence closure

Integrating a Shostak canonizer and solver with ground congruence closure over uninterpreted functions yields a sound, terminating, and complete decision procedure for $\mathrm{EUF} \cup T$ once congruence propagation and full-canonization invariants are enforced.

Let $T$ be a Shostak theory over signature $\Sigma_T$ with canonizer $\sigma$ and solver $\mathrm{solve}$, and let $\Sigma_U$ be a disjoint signature of uninterpreted function symbols (giving the combined theory $\mathrm{EUF} \cup T$). Consider the Ruess–Shankar inference system acting on states $(S, U, D)$ where $S$ is an idempotent $T$-solved-form substitution (mapping variables and uninterpreted terms abstracted as variables to $\sigma$-canonical terms), $U$ is an equation set, and $D$ is a set of disequations, with rules for:

- *Solving:* selecting an equation $s = t$ from $U$, normalizing via $S$ and $\sigma$, calling $\mathrm{solve}$, and composing the resulting solved form into $S$ (re-canonizing the range of $S$, or halting with $\bot$);
- *Congruence closure:* whenever two uninterpreted terms $f(a_1, \dots, a_m)$ and $f(b_1, \dots, b_m)$ occurring in the state satisfy $\sigma(S(a_i)) \equiv \sigma(S(b_i))$ for all $1 \le i \le m$, adding $f(a_1, \dots, a_m) = f(b_1, \dots, b_m)$ to $U$;
- *Disequality refutation:* halting with $\bot$ if some $s \ne t \in D$ satisfies $\sigma(S(s)) \equiv \sigma(S(t))$.

**Theorem (Ruess–Shankar; Ganzinger).** For every Shostak theory $T$ (with canonizer $\sigma$ and solver $\mathrm{solve}$ satisfying the Ruess–Shankar axioms), the inference system above:

1. *Terminates* on every finite conjunction of ground $(\Sigma_U \cup \Sigma_T)$-literals (even when $\mathrm{solve}$ introduces fresh variables $\bar{z}$);
2. Is *sound and complete*: it reaches $\bot$ if and only if the input conjunction is unsatisfiable in $\mathrm{EUF} \cup T$.

This resolves the nontermination and incompleteness counterexamples of Shostak's original 1984 algorithm (which omitted full recursive canonization and certain congruence steps).

**Proof sketch.** Soundness holds because every solve and congruence step preserves $(\mathrm{EUF} \cup T)$-equivalence. For termination (Ruess–Shankar 2001, Section 4), note that solving a pure $T$-equation never creates new uninterpreted function terms, and every congruence merge identifies two distinct equivalence classes among the finitely many input uninterpreted subterms while each non-trivial solve step moves at least one original variable or uninterpreted subterm permanently into $\mathrm{dom}(S)$ (where it never re-enters the range of $S$). Thus only finitely many congruence merges and non-trivial solve steps can occur, after which the remaining equations in $U$ reduce trivially to identities in finitely many steps. Completeness follows by constructing a canonical amalgamated model from any irreducible non-$\bot$ state $(S, \emptyset, D)$ using convexity and stable infiniteness (both implied by the existence of a Shostak solver with no trivial $1$-element model).

## Depends on

- [Shostak theories: canonizers and algebraic solvers](shostak-canonizer-and-algebraic-solver.md)
- [Congruence closure by union-find](../../satisfiability-modulo-theories/congruence-closure-by-union-find.md)
- [Congruence closure on a term set](../../../../Logic/proof-theory/congruence-closure/cong-closure-on.md)

## Proof depends on

- [Shostak theories: canonizers and algebraic solvers](shostak-canonizer-and-algebraic-solver.md)
- [Congruence closure decides conjunctions of ground equalities](../../satisfiability-modulo-theories/congruence-closure-decides-conjunctions-of.md)
- [Convex theories without trivial models are stably infinite](../../satisfiability-modulo-theories/convex-theories-are-stably-infinite.md)

## Sources

- H. Ruess and N. Shankar, "Deconstructing Shostak", in *LICS 2001*, IEEE, 2001, pp. 19–28, [doi:10.1109/LICS.2001.932479](https://doi.org/10.1109/LICS.2001.932479) (Theorems 1–3: termination measure, soundness, and completeness of corrected Shostak congruence closure).
- H. Ganzinger, "Shostak light", in *CADE-18*, LNCS 2392, Springer, 2002, pp. 332–346, [doi:10.1007/3-540-45620-1_28](https://doi.org/10.1007/3-540-45620-1_28) (abstract inference-system reconstruction of Shostak's method).
