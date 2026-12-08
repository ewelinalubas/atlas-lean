# Delayed Theory Combination in DPLL(T)

Delayed Theory Combination (DTC) integrates Nelson–Oppen combination into $\mathrm{DPLL}(T)$ by delegating arrangement search over interface equalities $x = y$ to the propositional SAT engine, avoiding eager theory-to-theory equality deduction while remaining sound, terminating, and complete.

Let $T_1$ and $T_2$ be signature-disjoint stably-infinite theories with sound, complete, and terminating quantifier-free literal-conjunction theory solvers $\mathrm{TS}_1$ and $\mathrm{TS}_2$, and let $\varphi$ be a quantifier-free $(\Sigma_1 \cup \Sigma_2)$-formula purified into a CNF formula $F$ whose atoms are either $1$-pure or $2$-pure, with finite set of shared interface variables $V$. Let $E_V := \{(x = y) : x, y \in V,\ x \ne y\}$ be the finite set of interface equalities.

**Theorem (Bozzano–Bruttomesso–Cimatti–Junttila–Ranise–van Rossum–Sebastiani).** Consider the $\mathrm{DPLL}(T_1 \cup T_2)$ transition system operating on the propositional abstraction of $F$ augmented with Boolean decision atoms for $E_V$, where:

- the SAT engine branches and learns clauses over both original atoms and interface equalities $E_V$;
- each theory solver $\mathrm{TS}_i$ ($i \in \{1, 2\}$) is queried only on the $i$-pure literals plus the currently assigned interface literals from $E_V$, returning theory conflict clauses (lemmas) over those literals whenever inconsistent;
- whenever a full propositional assignment $M$ satisfies $F$ and assigns every interface equality in $E_V$, $M$ induces a complete equivalence-relation arrangement $\delta_V$ checked by both $\mathrm{TS}_1$ and $\mathrm{TS}_2$.

Then Delayed Theory Combination terminates on every input $\varphi$, and reports SAT if and only if $\varphi$ is $(T_1 \cup T_2)$-satisfiable, even for non-convex theories without requiring explicit deduction of disjunctions of interface equalities inside $\mathrm{TS}_1$ or $\mathrm{TS}_2$.

**Proof sketch.** Termination follows from the finiteness of the set of atoms (original atoms plus the $\binom{|V|}{2}$ interface equalities $E_V$) and the $\mathrm{DPLL}(T)$ termination theorem (each theory conflict clause learned is implied by $T_1 \cup T_2$ and blocks at least one partial assignment). Soundness follows because every learned theory conflict clause is valid in $T_1$ or $T_2$, hence in $T_1 \cup T_2$. Completeness holds because any final model state $M$ satisfies $F$ propositionally and assigns all interface equalities consistently with both $T_1$ and $T_2$ (enforcing reflexivity, symmetry, and transitivity via $\mathrm{TS}_i$ checks), so the induced arrangement $\delta_V$ satisfies the Nelson–Oppen combination criterion.

## Depends on

- [DPLL modulo theories transition system](../../satisfiability-modulo-theories/dpll-modulo-theories-transition-system.md)
- [Nelson–Oppen combination of decision procedures](../../satisfiability-modulo-theories/nelsonoppen-combination-of-decision-procedures.md)
- [Theory solvers for DPLL(T)](../../satisfiability-modulo-theories/theory-solvers-for-dpll-t.md)

## Proof depends on

- [Final states of DPLL modulo theories](../../satisfiability-modulo-theories/final-states-of-dpll-modulo-theories.md)
- [Nelson–Oppen combination of decision procedures](../../satisfiability-modulo-theories/nelsonoppen-combination-of-decision-procedures.md)
- [Purification into separate form](../../satisfiability-modulo-theories/purification-into-separate-form.md)

## Sources

- M. Bozzano, R. Bruttomesso, A. Cimatti, T. Junttila, S. Ranise, P. van Rossum, and R. Sebastiani, "Efficient theory combination via Boolean search", *Information and Computation* 204(10):1493–1525, 2006, [doi:10.1016/j.ic.2005.05.011](https://doi.org/10.1016/j.ic.2005.05.011) (Sections 3–5: Delayed Theory Combination architecture, soundness, completeness, and termination).
- R. Bruttomesso, A. Cimatti, A. Franzén, A. Griggio, and R. Sebastiani, "Delayed theory combination vs. Nelson–Oppen for satisfiability modulo theories: a comparative analysis", *Annals of Mathematics and Artificial Intelligence* 55(1–2):63–99, 2009, [doi:10.1007/s10472-009-9156-3](https://doi.org/10.1007/s10472-009-9156-3) (Section 3: formal correctness of DTC in $\mathrm{DPLL}(T)$).
