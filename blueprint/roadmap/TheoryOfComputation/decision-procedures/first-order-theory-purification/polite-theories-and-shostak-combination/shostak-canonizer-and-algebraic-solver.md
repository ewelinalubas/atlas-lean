# Shostak theories: canonizers and algebraic solvers

A Shostak theory is a consistent equational theory without non-trivial predicate symbols, equipped with a computable canonizer (normalizing terms modulo the theory) and an algebraic solver (converting single equations into canonical triangular solved forms or $\bot$).

Let $\Sigma$ be a first-order signature containing only function symbols (with equality $=$ as the sole predicate), and let $T$ be a consistent $\Sigma$-theory with no trivial $1$-element model.

**Definition (Shostak; Ruess–Shankar; Krstić–Conchon).**

1. A *canonizer* for $T$ is a computable function $\sigma$ on $\Sigma$-terms such that for all $\Sigma$-terms $s, t$:
   - *Soundness:* $T \models \forall\, (s = \sigma(s))$;
   - *Completeness:* $T \models \forall\, (s = t) \iff \sigma(s) \equiv \sigma(t)$ (syntactic identity);
   - *Idempotence, variable discipline, and subterm canonicity:* $\sigma(\sigma(s)) \equiv \sigma(s)$, $\mathrm{vars}(\sigma(s)) \subseteq \mathrm{vars}(s)$, and if $\sigma(s)$ is a compound term $f(u_1, \dots, u_n)$ then every proper subterm $u_i$ is already canonical ($\sigma(u_i) \equiv u_i$).
2. An *algebraic solver* for $T$ is a computable function $\mathrm{solve}$ mapping any $\Sigma$-equation $s = t$ either to $\bot$ or to a finite idempotent substitution $S = \{x_1 \mapsto u_1, \dots, x_k \mapsto u_k\}$ in *canonical solved form* (each $x_i \in \mathrm{vars}(s, t)$ is distinct, occurs in no $u_j$, every $u_j$ is $\sigma$-canonical, and $u_j$ may introduce fresh variables $\bar{z}$ disjoint from $\mathrm{vars}(s, t)$) such that:
   - $\mathrm{solve}(s = t) = \bot$ if and only if $T \models \neg \exists\, (s = t)$; and
   - otherwise $T \models \forall\, \bigl((s = t) \leftrightarrow \exists \bar{z}\, \bigwedge_{i=1}^k (x_i = u_i)\bigr)$.
3. A theory $T$ is a *Shostak theory* if it is consistent without $1$-element models, admits a canonizer $\sigma$, and admits an algebraic solver $\mathrm{solve}$ as above (for instance, linear rational arithmetic $\mathrm{LRA}$ over $\{+, -, 0, c \cdot\}$).

## Depends on

- [Congruence closure decides conjunctions of ground equalities](../../satisfiability-modulo-theories/congruence-closure-decides-conjunctions-of.md)

## Proof depends on

- [Congruence closure decides conjunctions of ground equalities](../../satisfiability-modulo-theories/congruence-closure-decides-conjunctions-of.md)

## Sources

- R. E. Shostak, "Deciding combinations of theories", *Journal of the ACM* 31(1):1–12, 1984, [doi:10.1145/2422.322411](https://doi.org/10.1145/2422.322411) (Sections 2 and 3: canonizers and algebraic solvers).
- H. Ruess and N. Shankar, "Deconstructing Shostak", in *LICS 2001*, IEEE, 2001, pp. 19–28, [doi:10.1109/LICS.2001.932479](https://doi.org/10.1109/LICS.2001.932479) (Section 2: precise axiomatization of Shostak canonizers and solvers).
- S. Krstić and S. Conchon, "Canonization for disjoint unions of theories", *Information and Computation* 199(1–2):87–106, 2005, [doi:10.1016/j.ic.2004.11.001](https://doi.org/10.1016/j.ic.2004.11.001) (Section 2: formal canonizer axioms).
