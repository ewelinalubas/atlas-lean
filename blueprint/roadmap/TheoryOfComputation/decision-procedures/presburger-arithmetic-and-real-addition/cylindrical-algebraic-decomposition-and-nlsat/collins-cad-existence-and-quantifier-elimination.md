# Collins's CAD algorithm and quantifier elimination for real closed fields

Given any finite polynomial set $P \subset \mathbb{Q}[x_1, \dots, x_n]$, Collins's two-phase projection-and-lifting CAD algorithm computes a $P$-sign-invariant cylindrical algebraic decomposition with real algebraic sample points, deciding and eliminating quantifiers for $\mathrm{Th}(\mathbb{R}, +, \cdot, 0, 1, <)$.

Let $n \ge 1$ and let $P \subset \mathbb{Q}[x_1, \dots, x_n]$ be a finite set of polynomials with rational (or integer) coefficients.

**Theorem (Collins).**

1. *Existence and computability of CAD:* Iterating Collins's projection operator down from $x_n$ to $x_1$ produces polynomial sets $P_n = P, P_{n-1} = \mathrm{Proj}(P_n), \dots, P_1 = \mathrm{Proj}(P_2) \subset \mathbb{Q}[x_1]$, and recursively lifting from $k = 1$ to $n$ (isolating real roots of $P_k(s_C, x_k)$ at each algebraic sample point $s_C$ of each $(k-1)$-cell $C$ and selecting sample points on every section and in every open sector) constructs a $P$-sign-invariant CAD $\mathcal{D}$ of $\mathbb{R}^n$ together with exact real algebraic sample points and cell-defining formulas.
2. *Quantifier elimination and decision procedure:* For every first-order formula $\Phi(x_1, \dots, x_r) = Q_{r+1} x_{r+1} \cdots Q_n x_n\, \psi(x_1, \dots, x_n)$ ($Q_j \in \{\forall, \exists\}$) whose polynomial atoms belong to $P$, the truth value of $\psi$ is constant on every cell of $\mathcal{D}$; evaluating $\psi$ at the sample points and propagating the quantifiers $Q_n, \dots, Q_{r+1}$ down the cylinder tree decides $\Phi$ (when $r = 0$) and produces a quantifier-free equivalent of $\Phi$ (when $r \ge 1$).
3. *Complexity upper bound:* If $|P| = m$, each polynomial has total degree at most $d$, and coefficients have bit-length at most $L$, Collins's algorithm runs in time polynomial in $(m d)^{2^{O(n)}} L^{O(1)}$ (doubly exponential in the number of variables $n$).

**Proof sketch.** Correctness of the projection-and-lifting recursion follows immediately by induction on $n$ from Collins's delineability theorem (over every $P_{k-1}$-sign-invariant cell $C \subset \mathbb{R}^{k-1}$, the roots of $P_k(a, x_k)$ are delineable, so the roots at a single sample point $s_C \in C$ determine the exact number of sections and sectors above $C$ and their polynomial signs). Sample-point isolation and exact sign evaluation over real algebraic numbers are computable via Thom encodings or isolating intervals.

## Depends on

- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)
- [Thom's lemma and real algebraic root encoding](thom-lemma-and-real-algebraic-isolation.md)
- [Quantifier elimination preserves truth](../../../../Logic/model-theory/quantifier-elimination-for-real-closed-fields/holds-qe.md)

## Proof depends on

- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)
- [Thom's lemma and real algebraic root encoding](thom-lemma-and-real-algebraic-isolation.md)

## Sources

- G. E. Collins, "Quantifier elimination for real closed fields by cylindrical algebraic decomposition", in *Automata Theory and Formal Languages*, LNCS 33, Springer, 1975, pp. 134–183, [doi:10.1007/3-540-07407-4_17](https://doi.org/10.1007/3-540-07407-4_17) (Sections 3–5: base phase, lifting phase, quantifier elimination, and doubly-exponential time bound).
- S. Basu, R. Pollack, and M.-F. Roy, *Algorithms in Real Algebraic Geometry* (2nd ed.), Springer, 2006, [doi:10.1007/3-540-33099-2](https://doi.org/10.1007/3-540-33099-2) (Chapter 11, Section 11.2: CAD algorithm and complexity).
