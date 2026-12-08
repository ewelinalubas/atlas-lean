# Jovanović–de Moura NLSAT for nonlinear real arithmetic

NLSAT instantiates MCSAT over the real field by explaining infeasible univariate real constraints via CAD projection cells and extended polynomial-root lemmas, yielding a sound, terminating, and complete decision procedure for quantifier-free nonlinear real arithmetic ($\mathrm{QF\_NRA}$).

Let $F$ be a finite set of quantifier-free clauses whose atoms are polynomial sign constraints $p(x_1, \dots, x_n) \bowtie 0$ ($\bowtie \in \{=, <, \le, >, \ge, \ne\}$) with $p \in \mathbb{Q}[x_1, \dots, x_n]$.

In the *NLSAT* algorithm (Jovanović–de Moura 2012), the solver incrementally constructs a real assignment $(a_1, \dots, a_n) \in \mathbb{R}^n$ variable-by-variable (assigning $x_k \mapsto a_k$ to a real algebraic number outside the infeasible regions determined by the asserted constraints univariate in $x_k$ at $\bar{a} = (a_1, \dots, a_{k-1})$). Whenever the asserted constraints univariate in $x_k$ leave no feasible value in $\mathbb{R}$ at $\bar{a}$:

- Let $Q \subset \mathbb{Q}[x_1, \dots, x_k]$ be the finite subset of polynomials participating in a minimal conflicting core of univariate constraints in $x_k$;
- Project $Q$ down to $\mathbb{Q}[x_1, \dots, x_{k-1}]$ using a valid CAD projection operator (Collins's projection, or McCallum's projection wherever $Q$ is well-oriented, or Lazard's unconditionally valid projection) to characterize a sign-invariant cell $C \subseteq \mathbb{R}^{k-1}$ containing $\bar{a}$;
- Emit the $T_{\mathbb{R}}$-valid *explanation lemma* ruling out the combination of the conflicting constraints and the cell $C$ (expressed over polynomial sign constraints and indexed root comparisons $x_j \bowtie \mathrm{root}_i(p)$), and resolve/backjump in MCSAT.

**Theorem (Jovanović–de Moura).** Using a sound and complete CAD projection operator (generating a finite closure basis $\mathcal{B}$ from the input polynomials of $F$, such as Collins's projection or Lazard's projection, or McCallum's projection with Collins fallback upon nullification), NLSAT:

1. *Terminates* on every quantifier-free nonlinear real arithmetic formula $F$;
2. Is *sound and complete*: it returns a real algebraic model $(a_1, \dots, a_n) \in \mathbb{R}^n$ if $F$ is satisfiable over $\mathbb{R}$, and returns $\mathrm{UNSAT}$ if and only if $F$ is unsatisfiable over $\mathbb{R}$.

**Proof sketch.** Soundness of every explanation lemma follows from delineability of $Q$ over the cell $C \ni \bar{a}$: because the real root ordering of $Q$ is invariant throughout $C$, the conflicting constraints remain unsatisfiable over $C$, making the learned clause valid in $\mathrm{Th}(\mathbb{R})$. Termination follows from the finite basis theorem of MCSAT because all polynomials and indexed root literals appearing in learned lemmas lie inside the finite iterative projection closure of the input polynomials of $F$. Completeness follows because every infeasible partial assignment produces a valid blocking lemma, while every conflict-free complete trail yields a real model of $F$.

## Depends on

- [Model-Constructing Satisfiability Calculus (MCSAT)](mcsat-transition-system.md)
- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)
- [Thom's lemma and real algebraic root encoding](thom-lemma-and-real-algebraic-isolation.md)

## Proof depends on

- [Model-Constructing Satisfiability Calculus (MCSAT)](mcsat-transition-system.md)
- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)
- [Lazard projection and McCallum–Parusiński–Paunescu validity theorem](lazard-projection-completeness-for-cad.md)

## Sources

- D. Jovanović and L. de Moura, "Solving non-linear arithmetic", in *IJCAR 2012*, LNCS 7364, Springer, 2012, pp. 339–354, [doi:10.1007/978-3-642-31365-3_27](https://doi.org/10.1007/978-3-642-31365-3_27) (Sections 3–5, Theorems 1–3: NLSAT algorithm, projection explanation lemmas, soundness, completeness, and termination).
- L. de Moura and D. Jovanović, "A model-constructing satisfiability calculus", in *VMCAI 2013*, LNCS 7737, Springer, 2013, pp. 1–16, [doi:10.1007/978-3-642-35873-9_1](https://doi.org/10.1007/978-3-642-35873-9_1) (Section 5: NLSAT as an MCSAT instantiation).
