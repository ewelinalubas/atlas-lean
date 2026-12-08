# SC^2 Cylindrical Algebraic Coverings for nonlinear real arithmetic

The $\mathrm{SC}^2$ Cylindrical Algebraic Coverings algorithm decides conjunctions of nonlinear polynomial constraints over $\mathbb{R}$ by constructing a conflict-driven finite covering of $\mathbb{R}^n$ from failed sample points using single-cell projection, without building a full sign-invariant CAD.

In the $\mathrm{SC}^2$ (*Satisfiability Checking and Symbolic Computation*) paradigm (Ábrahám et al. 2016), computer algebra projection operators are invoked lazily inside SMT search to build *coverings* rather than complete disjoint decompositions.

Let $P \subset \mathbb{Q}[x_1, \dots, x_n]$ be a finite set of polynomial constraints (a conjunction of $p \bowtie 0$ literals for a $\mathrm{CDCL}(T)$ theory solver). At each partial sample point $s = (s_1, \dots, s_{k-1}) \in \mathbb{R}^{k-1}$, the *Cylindrical Algebraic Coverings* (CAlC) procedure computes the infeasible intervals in $\mathbb{R}$ for $x_k$ induced by evaluating $P$ at $s$:

- If a feasible value $s_k \in \mathbb{R}$ exists outside all infeasible intervals, recurse to dimension $k + 1$ (returning SAT with sample $(s_1, \dots, s_n)$ when $k = n$);
- If the infeasible intervals cover all of $\mathbb{R}$, select a minimal finite subcovering $I_1, \dots, I_r$ of $\mathbb{R}$, project only the defining polynomials of the endpoints of $I_1, \dots, I_r$ (and their pairwise adjacencies via Collins or Lazard projection) to generalize $s$ into an infeasible cell/interval around $s_{k-1}$ in $\mathbb{R}^{k-1}$, and backtrack.

**Theorem (Ábrahám–Davenport–England–Kremer).** Equipped with a valid projection operator (such as Collins's or Lazard's projection), the Cylindrical Algebraic Coverings algorithm:

1. *Terminates* on every finite conjunction of polynomial constraints in $\mathbb{Q}[x_1, \dots, x_n]$;
2. Is *sound and complete*: it returns SAT with a real algebraic witness $s \in \mathbb{R}^n$ if and only if the conjunction is satisfiable over $\mathbb{R}$, and otherwise returns UNSAT together with an unsatisfiable covering of $\mathbb{R}^n$ (and an unsatisfiable core of constraints for $\mathrm{CDCL}(T)$ conflict analysis).

**Proof sketch.** Every generalized infeasible interval computed at level $k - 1$ is guaranteed to remain covered at level $k$ by delineability of the projected endpoint-defining polynomials (no root of a covering boundary polynomial crosses or disappears over the generalized cell, so the union of the corresponding intervals continues to cover $\mathbb{R}$). Termination holds because all boundary endpoints come from the finite closure of $P$ under the projection operator, so only finitely many distinct covering intervals can ever be generated at each level. Completeness follows because every uncovered point is explored until either a full $n$-dimensional model is constructed or level $1$ becomes completely covered by infeasible intervals.

## Depends on

- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)
- [Lazard projection and McCallum–Parusiński–Paunescu validity theorem](lazard-projection-completeness-for-cad.md)
- [Jovanović–de Moura NLSAT for nonlinear real arithmetic](nlsat-for-nonlinear-real-arithmetic.md)

## Proof depends on

- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)
- [Lazard projection and McCallum–Parusiński–Paunescu validity theorem](lazard-projection-completeness-for-cad.md)
- [Thom's lemma and real algebraic root encoding](thom-lemma-and-real-algebraic-isolation.md)

## Sources

- E. Ábrahám, J. H. Davenport, M. England, and G. Kremer, "Deciding the consistency of non-linear real arithmetic constraints with a conflict driven search using cylindrical algebraic coverings", *Journal of Logical and Algebraic Methods in Programming* 119:100633, 2021, [doi:10.1016/j.jlamp.2020.100633](https://doi.org/10.1016/j.jlamp.2020.100633), author's copy [https://gereon-kremer.de/static/2021-jlamp-coverings.pdf](https://gereon-kremer.de/static/2021-jlamp-coverings.pdf) (Sections 3–5, Theorems 1–3: CAlC soundness, termination, and completeness).
- E. Ábrahám, J. Abbott, B. Becker, A. M. Bigatti, M. Brain, B. Buchberger, A. Cimatti, J. H. Davenport, M. England, P. Fontaine, S. Forrest, A. Griggio, D. Kroening, W. M. Seiler, and T. Sturm, "SC^2: Satisfiability Checking meets Symbolic Computation", in *CICM 2016*, LNCS 9791, Springer, 2016, pp. 28–43, [doi:10.1007/978-3-319-42547-4_3](https://doi.org/10.1007/978-3-319-42547-4_3) (Section 2: the $\mathrm{SC}^2$ program).
