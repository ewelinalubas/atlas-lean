# Lazard projection and McCallum–Parusiński–Paunescu validity theorem

Lazard's projection operator shrinks Collins's projection set to leading and lowest-nonzero coefficients, discriminants, and pairwise resultants, and is unconditionally valid for constructing sign-invariant CADs via Lazard lexicographic valuation without nullification failures.

Let $n \ge 2$ and let $P \subset \mathbb{R}[x_1, \dots, x_n]$ be a finite squarefree basis of irreducible primitive polynomials in $\mathbb{R}[x_1, \dots, x_{n-1}][x_n]$ of positive degree in $x_n$.

Define *Lazard's projection set* $\mathrm{Proj}_L(P) \subset \mathbb{R}[x_1, \dots, x_{n-1}]$ to consist of:

- the leading coefficient $\mathrm{ldcf}(f)$ and the trailing coefficient $\mathrm{trcf}(f)$ (the coefficient of the lowest-degree nonzero power of $x_n$ in $f$) of every $f \in P$;
- the discriminant $\mathrm{disc}_{x_n}(f)$ of every $f \in P$; and
- the resultant $\mathrm{res}_{x_n}(f, g)$ of every pair of distinct $f, g \in P$.

For a nonzero polynomial $f \in \mathbb{R}[x_1, \dots, x_n]$ and a point $a \in \mathbb{R}^{n-1}$, the *Lazard valuation* $\nu_a(f) = (v_1, \dots, v_{n-1}) \in \mathbb{N}^{n-1}$ is the lexicographically least exponent multi-index appearing with a nonzero coefficient polynomial in $x_n$ in the Taylor expansion of $f(a + u, x_n)$ around $u = 0$; the *Lazard evaluation* $f_a(x_n) \in \mathbb{R}[x_n]$ is the corresponding nonzero univariate coefficient polynomial at multi-index $\nu_a(f)$. A polynomial $f$ is *Lazard valuation-invariant* on a subset $S \subseteq \mathbb{R}^{n-1}$ if $\nu_a(f)$ is constant for all $a \in S$.

**Theorem (Lazard; McCallum–Parusiński–Paunescu).** Let $S \subseteq \mathbb{R}^{n-1}$ be a connected analytic submanifold on which every polynomial in $\mathrm{Proj}_L(P)$ is Lazard valuation-invariant. Then every $f \in P$ is *Lazard delineable* over $S$: the real roots of the pointwise Lazard evaluations $\{f_a(x_n) : f \in P\}$ as $a$ varies over $S$ form finitely many continuous, non-crossing analytic sections partitioning $S \times \mathbb{R}$ into cells on which every $f \in P$ is both sign-invariant and Lazard valuation-invariant. Inducting from $k = 1$ to $n$ therefore produces a valid $P$-sign-invariant CAD in every dimension $n \ge 1$ without McCallum's well-orientedness / non-nullification restriction.

**Proof sketch.** McCallum, Parusiński, and Paunescu (2019) prove the key valuation-invariance lifting theorem (closing the gap in Lazard's 1994 paper): constancy of the pointwise lexicographic valuation $\nu_a$ of $\mathrm{ldcf}(f)$, $\mathrm{trcf}(f)$, $\mathrm{disc}(f)$, and $\mathrm{res}(f, g)$ for all $a \in S$ guarantees that the complex roots of $f_a(x_n)$ remain bounded, nonzero, and distinct in constant multiplicity over $S$ (preventing vertical blow-up or root coalescence), so the sections and sectors above $S$ inherit both sign-invariance and Lazard valuation-invariance.

## Depends on

- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)
- [Collins's CAD algorithm and quantifier elimination for real closed fields](collins-cad-existence-and-quantifier-elimination.md)

## Proof depends on

- [Delineability and Collins's projection theorem](delineability-and-collins-projection-operator.md)

## Sources

- D. Lazard, "An improved projection for cylindrical algebraic decomposition", in *Algebraic Geometry and Its Applications*, Springer, 1994, pp. 467–476, [doi:10.1007/978-1-4612-2628-4_29](https://doi.org/10.1007/978-1-4612-2628-4_29) (definition of Lazard projection and lexicographic valuation).
- S. McCallum, A. Parusiński, and L. Paunescu, "Validity proof of Lazard's method for CAD construction", *Journal of Symbolic Computation* 92:52–69, 2019, [doi:10.1016/j.jsc.2017.12.002](https://doi.org/10.1016/j.jsc.2017.12.002) (Theorem 4.3 and Section 5: complete validity proof of Lazard's CAD projection and lifting).
