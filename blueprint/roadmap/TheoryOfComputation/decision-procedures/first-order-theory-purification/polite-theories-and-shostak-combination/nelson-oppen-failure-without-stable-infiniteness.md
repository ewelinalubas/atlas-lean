# Failure of Nelson–Oppen combination without stable infiniteness

Dropping stable infiniteness invalidates the Nelson–Oppen combination theorem: over finite-domain theories sharing only equality, pure components can both be satisfiable under a common arrangement while their conjunction is unsatisfiable without cardinality sharing.

Let $\Sigma_1$ and $\Sigma_2$ be disjoint single-sorted first-order signatures sharing only the equality predicate $=$.

**Theorem (Tinelli–Zarba; Manna–Zarba).** The Nelson–Oppen arrangement criterion fails when stable infiniteness is omitted, both for an inconsistent union of incompatible finite-domain theories and for a consistent union with a stably-infinite theory:

1. *Two finite-domain theories (cardinalities $2$ vs. $3$):* Let $\Sigma_1 = \{a, b\}$ with $T_1 := \{a \ne b,\ \forall u\,(u = a \vee u = b)\}$ (forcing $|M| = 2$) and $\Sigma_2 = \{c, d, e\}$ with $T_2 := \{c \ne d \wedge c \ne e \wedge d \ne e,\ \forall u\,(u = c \vee u = d \vee u = e)\}$ (forcing $|M| = 3$). For the purified quantifier-free conjunctions $\varphi_1 := (x = a \wedge y = b)$ and $\varphi_2 := (x = c \wedge y = d)$ over shared variables $V = \{x, y\}$ and arrangement $\delta := (x \ne y)$:
   - $\varphi_1 \wedge \delta$ is $T_1$-satisfiable (in $\{0, 1\}$ with $a = x = 0, b = y = 1$);
   - $\varphi_2 \wedge \delta$ is $T_2$-satisfiable (in $\{0, 1, 2\}$ with $c = x = 0, d = y = 1, e = 2$);
   - yet $\varphi_1 \wedge \varphi_2$ is $(T_1 \cup T_2)$-unsatisfiable because no structure can simultaneously have cardinality $2$ and $3$.
2. *Consistent union (one non-stably-infinite theory plus $\mathrm{EUF}$):* Let $T'_1 := \{\forall u, v, w\,(u = v \vee u = w \vee v = w)\}$ (models of cardinality $\le 2$, consistent with $T'_2 = \mathrm{EUF}$ over a unary function symbol $f$, since $T'_1 \cup T'_2$ has $1$- and $2$-element models). Take $\varphi'_1 := (x \ne y)$ and $\varphi'_2 := (f(x) \ne f(y) \wedge f(x) \ne z \wedge f(y) \ne z)$ over shared variables $V = \{x, y\}$ (with $z$ local to $\varphi'_2$) and arrangement $\delta := (x \ne y)$: $\varphi'_1 \wedge \delta$ holds in a $2$-element model of $T'_1$, $\varphi'_2 \wedge \delta$ holds in a $3$-element model of $T'_2$, yet $\varphi'_1 \wedge \varphi'_2$ forces at least three distinct elements $\{f(x), f(y), z\}$ and is therefore $(T'_1 \cup T'_2)$-unsatisfiable.

**Proof.** Both parts follow directly from the exhibited finite interpretations for each pure component and the incompatible cardinality bounds ($2 = |M| = 3$ in part 1, and $3 \le |\{f(x), f(y), z\}| \le |M| \le 2$ in part 2).

## Depends on

- [Nelson–Oppen combination of decision procedures](../../satisfiability-modulo-theories/nelsonoppen-combination-of-decision-procedures.md)
- [Arrangements of shared variables in theory combination](../../satisfiability-modulo-theories/arrangements-of-shared-variables-in-theory.md)
- [Purification into separate form](../../satisfiability-modulo-theories/purification-into-separate-form.md)

## Proof depends on

- [Nelson–Oppen combination of decision procedures](../../satisfiability-modulo-theories/nelsonoppen-combination-of-decision-procedures.md)
- [Arrangements of shared variables in theory combination](../../satisfiability-modulo-theories/arrangements-of-shared-variables-in-theory.md)

## Sources

- C. Tinelli and C. G. Zarba, "Combining nonstably infinite theories", *Journal of Automated Reasoning* 34(3):209–238, 2005, [doi:10.1007/s10817-005-5204-9](https://doi.org/10.1007/s10817-005-5204-9) (Sections 1 and 2: failure of Nelson–Oppen without stable infiniteness).
- Z. Manna and C. G. Zarba, "Combining decision procedures", in *Formal Methods at the Crossroads: From Panacea to Foundational Support*, LNCS 2757, Springer, 2003, pp. 381–422, [doi:10.1007/978-3-540-40007-3_24](https://doi.org/10.1007/978-3-540-40007-3_24) (Section 3: necessity of stable infiniteness).
- D. Jovanović and C. Barrett, "Polite theories revisited", in *LPAR-17*, LNCS 6397, Springer, 2010, pp. 402–416, [doi:10.1007/978-3-642-16242-8_29](https://doi.org/10.1007/978-3-642-16242-8_29) (Section 3, Example 1: incompleteness of Nelson–Oppen with finite-domain theories).
