# Cylindrical Algebraic Decomposition (CAD) and sign-invariance

A Cylindrical Algebraic Decomposition of $\mathbb{R}^n$ partitions $\mathbb{R}^n$ into finitely many connected semialgebraic cells arranged in cylinders above a CAD of $\mathbb{R}^{n-1}$, such that every polynomial in a given finite set $P \subset \mathbb{R}[x_1, \dots, x_n]$ has constant sign on each cell.

Fix an integer $n \ge 1$ and an ordered tuple of real variables $(x_1, \dots, x_n)$.

**Definition (Collins).** A *Cylindrical Algebraic Decomposition* (CAD) $\mathcal{D}$ of $\mathbb{R}^n$ (with respect to the variable ordering $x_1, \dots, x_n$) is a finite partition of $\mathbb{R}^n$ into nonempty connected semialgebraic sets called *cells*, defined recursively on $n$:

- For $n = 1$, $\mathcal{D}$ consists of finitely many alternating points $r_1 < r_2 < \dots < r_k$ ($0$-cells, with $r_j \in \mathbb{R}$) and open intervals $(-\infty, r_1), (r_1, r_2), \dots, (r_k, +\infty)$ ($1$-cells; or for $k = 0$, the single cell $\mathbb{R}$).
- For $n \ge 2$, there is a CAD $\mathcal{D}'$ of $\mathbb{R}^{n-1}$ such that for every cell $C \in \mathcal{D}'$, there exist $m_C \ge 0$ continuous semialgebraic functions $f_{C,1} < f_{C,2} < \dots < f_{C,m_C} : C \to \mathbb{R}$ (with no crossings on $C$) partitioning the cylinder $C \times \mathbb{R}$ into:
  - *sections:* the graphs $\{(a, f_{C,j}(a)) : a \in C\}$ ($1 \le j \le m_C$); and
  - *sectors:* the open bands $\{(a, y) : a \in C,\ f_{C,j}(a) < y < f_{C,j+1}(a)\}$ ($0 \le j \le m_C$, with $f_{C,0} = -\infty$ and $f_{C,m_C+1} = +\infty$).

Given a finite set of polynomials $P \subset \mathbb{R}[x_1, \dots, x_n]$, the CAD $\mathcal{D}$ is *$P$-sign-invariant* if for every cell $C \in \mathcal{D}$ and every $p \in P$, the sign $\mathrm{sgn}(p(x)) \in \{-1, 0, +1\}$ is constant for all $x \in C$. When $P \subset \mathbb{Q}[x_1, \dots, x_n]$ (polynomials with rational coefficients), the defining points $r_j$ and cell sample points $s_C \in C$ can be chosen to have real algebraic coordinates.

## Depends on

- [Semialgebraic set](../../../../Logic/model-theory/wilkie-s-conjecture/is-semialgebraic.md)

## Proof depends on

- [Semialgebraic set](../../../../Logic/model-theory/wilkie-s-conjecture/is-semialgebraic.md)

## Sources

- G. E. Collins, "Quantifier elimination for real closed fields by cylindrical algebraic decomposition", in *Automata Theory and Formal Languages*, LNCS 33, Springer, 1975, pp. 134–183, [doi:10.1007/3-540-07407-4_17](https://doi.org/10.1007/3-540-07407-4_17) (Section 2: definition of CAD, sections, sectors, and sign-invariance).
- S. Basu, R. Pollack, and M.-F. Roy, *Algorithms in Real Algebraic Geometry* (2nd ed.), Algorithms and Computation in Mathematics 10, Springer, 2006, [doi:10.1007/3-540-33099-2](https://doi.org/10.1007/3-540-33099-2) (Chapter 5, Section 5.1: cylindrical algebraic decompositions).
