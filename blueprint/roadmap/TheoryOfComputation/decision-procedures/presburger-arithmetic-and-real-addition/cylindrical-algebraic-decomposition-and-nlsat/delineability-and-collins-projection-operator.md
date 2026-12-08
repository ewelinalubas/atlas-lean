# Delineability and Collins's projection theorem

If a finite set of polynomials $P \subset \mathbb{R}[x_1, \dots, x_n]$ has sign-invariant Collins projection $\mathrm{Proj}(P) \subset \mathbb{R}[x_1, \dots, x_{n-1}]$ on a connected semialgebraic cell $C \subseteq \mathbb{R}^{n-1}$, then the real roots of $P$ over $C$ are delineable: continuous, non-crossing analytic functions partitioning $C \times \mathbb{R}$ into sign-invariant sections and sectors.

Let $n \ge 2$ and let $P \subset \mathbb{R}[x_1, \dots, x_n]$ be a finite set of nonconstant polynomials viewed as univariate polynomials in $x_n$ over $\mathbb{R}[x_1, \dots, x_{n-1}]$. For a polynomial $f \in \mathbb{R}[x_1, \dots, x_{n-1}][x_n]$, write $\mathrm{red}^k(f)$ for its $k$-th reductum (dropping the $k$ highest-degree terms in $x_n$), $\mathrm{ldcf}(f)$ for its leading coefficient in $x_n$, and $\mathrm{psc}_j(f, g)$ for the $j$-th principal subresultant coefficient of $f$ and $g$ with respect to $x_n$.

Collins's projection set $\mathrm{Proj}(P) \subset \mathbb{R}[x_1, \dots, x_{n-1}]$ consists of:

- all coefficients $\mathrm{ldcf}(\mathrm{red}^k(f))$ of every $f \in P$;
- all principal subresultant coefficients $\mathrm{psc}_j(\mathrm{red}^k(f), \partial_{x_n} \mathrm{red}^k(f))$ for every $f \in P$ and every valid $k, j$;
- all principal subresultant coefficients $\mathrm{psc}_j(\mathrm{red}^k(f), \mathrm{red}^\ell(g))$ for distinct $f, g \in P$ and valid $k, \ell, j$.

**Theorem (Collins).** Let $C \subseteq \mathbb{R}^{n-1}$ be a connected semialgebraic region on which every polynomial in $\mathrm{Proj}(P)$ is sign-invariant. Then:

1. For every $f \in P$, the degree of $f(a, x_n)$ and the number of distinct real and complex roots of $f(a, x_n)$ (and their multiplicities) are constant over all $a \in C$.
2. For every pair $f, g \in P$, the number of common complex roots of $f(a, x_n)$ and $g(a, x_n)$ is constant over all $a \in C$.
3. Consequently, the combined real roots of all non-identically-vanishing $f \in P$ over $C$ form finitely many continuous, pairwise disjoint semialgebraic functions $r_1 < r_2 < \dots < r_m : C \to \mathbb{R}$ (*delineability*), so the cylinder $C \times \mathbb{R}$ decomposes into $2m + 1$ connected $P$-sign-invariant sections and sectors.

**Proof sketch.** Sign-invariance of the leading coefficients of all reducta fixes the exact active degree of each $f \in P$ on $C$ (or forces $f \equiv 0$ on $C$). Sign-invariance of $\mathrm{psc}_j(f, f')$ fixes the degree of $\gcd(f, f')$ and thus the number of distinct complex roots of $f(a, x_n)$ throughout $C$. By continuity of polynomial roots (Ostrowski's theorem) and connectedness of $C$, complex roots cannot coalesce or split, nor can non-real conjugate pairs enter or leave $\mathbb{R}$; sign-invariance of $\mathrm{psc}_j(f, g)$ similarly prevents root crossings between distinct $f, g \in P$. Hence the real roots form smooth non-crossing sections over $C$, on which each $p \in P$ keeps constant sign.

## Depends on

- [Cylindrical Algebraic Decomposition (CAD) and sign-invariance](cylindrical-algebraic-decomposition-definition.md)

## Proof depends on

- [Cylindrical Algebraic Decomposition (CAD) and sign-invariance](cylindrical-algebraic-decomposition-definition.md)
- [Thom's lemma and real algebraic root encoding](thom-lemma-and-real-algebraic-isolation.md)

## Sources

- G. E. Collins, "Quantifier elimination for real closed fields by cylindrical algebraic decomposition", in *Automata Theory and Formal Languages*, LNCS 33, Springer, 1975, pp. 134–183, [doi:10.1007/3-540-07407-4_17](https://doi.org/10.1007/3-540-07407-4_17) (Theorems 4 and 5: delineability from Collins's projection operator).
- S. Basu, R. Pollack, and M.-F. Roy, *Algorithms in Real Algebraic Geometry* (2nd ed.), Springer, 2006, [doi:10.1007/3-540-33099-2](https://doi.org/10.1007/3-540-33099-2) (Chapter 5, Theorem 5.16: delineability theorem).
