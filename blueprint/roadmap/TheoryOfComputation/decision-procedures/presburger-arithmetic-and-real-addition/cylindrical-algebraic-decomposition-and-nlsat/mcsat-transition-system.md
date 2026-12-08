# Model-Constructing Satisfiability Calculus (MCSAT)

The Model-Constructing Satisfiability Calculus (MCSAT) generalizes CDCL to trails mixing Boolean literal assignments and first-order variable-to-value assignments, invoking a theory explanation procedure to learn valid lemmas from a finite basis whenever the partial trail becomes infeasible.

Let $T$ be a first-order theory with domain $D_T$ and let $F$ be a finite set of quantifier-free $T$-clauses built from Boolean variables and first-order variables $x_1, \dots, x_n$. Fix a finite *basis* $\mathcal{B}$ of literals (containing all input literals of $F$ and closed under negation) from which every learned clause is drawn.

**Definition (de Moura–Jovanović).** An *MCSAT state* is either $\mathrm{UNSAT}$, a search state $\langle M; C \rangle$, or a conflict state $\langle M; C; D \rangle$, where:

- $M$ is a *trail* consisting of a sequence of:
  - *decided Boolean/theory literals* $\ell$ (drawn from $\mathcal{B}$),
  - *propagated literals* $\ell$ annotated either with a justifying clause $C_r \in C$ (Boolean unit propagation) or as a theory propagation ($\mathrm{T\text{-}Propagate}$), and
  - *decided semantic assignments* $x \mapsto v$ ($v \in D_T$) assigning a first-order variable $x$ to a concrete domain value consistent with all trail constraints whose sole unassigned variable is $x$;
- $C$ is the current clause set (initially $F$), where every learned clause is a $T$-valid clause over the finite basis $\mathcal{B}$;
- $D$ (in conflict mode) is a conflict clause falsified by the partial interpretation induced by $M$.

The core MCSAT transition rules (de Moura–Jovanović 2013) are:

- *Decide / Propagate / Conflict (Boolean):* decide any unassigned literal $\ell \in \mathcal{B}$, unit-propagate a literal from a clause in $C$, or enter conflict $\langle M; C; D \rangle$ when a clause $D \in C$ evaluates to false under $M$;
- *T-Decide:* assign an unassigned first-order variable $x \mapsto v$ ($v \in D_T$) consistent with all asserted constraints in $M$ univariate in $x$;
- *T-Propagate:* propagate a literal $\ell \in \mathcal{B}$ implied by $M$ in $T$ (with a finite justifying set of trail elements);
- *T-Conflict:* when the trail $M$ cannot be consistently extended (for instance, no feasible value exists for an unassigned variable $x$ under the current trail constraints), call $E := \mathrm{explain}(\mathit{false}, M)$ to produce a $T$-valid lemma $E$ over $\mathcal{B}$ all of whose literals evaluate to false under $M$ (entering conflict state $\langle M; C; E \rangle$);
- *Resolve / Consume / Backjump:* resolve $D$ against clause reasons or semantic explanations along $M$, consume decided semantic assignments when their conflict is explained, learn asserting $T$-valid clauses over $\mathcal{B}$, and backjump non-chronologically (returning $\mathrm{UNSAT}$ upon a level-$0$ conflict).

## Depends on

- [DPLL modulo theories transition system](../../satisfiability-modulo-theories/dpll-modulo-theories-transition-system.md)

## Proof depends on

- [DPLL modulo theories transition system](../../satisfiability-modulo-theories/dpll-modulo-theories-transition-system.md)

## Sources

- L. de Moura and D. Jovanović, "A model-constructing satisfiability calculus", in *VMCAI 2013*, LNCS 7737, Springer, 2013, pp. 1–16, [doi:10.1007/978-3-642-35873-9_1](https://doi.org/10.1007/978-3-642-35873-9_1) (Sections 3 and 4: MCSAT states, mixed trails, finite basis condition, T-Decide, T-Propagate, T-Conflict, and conflict-resolution rules).
