# Garside super and ultra summit set attacks on braid CSP

Cycling and decycling in the Artin braid group $B_n$ conjugate any braid into its finite Super Summit Set in polynomial time and characterize conjugacy via the Ultra Summit Set, forming the foundation of practical summit-set attacks on braid CSP.

Let $B_n$ ($n \ge 3$) be the Artin braid group equipped with the Garside fundamental braid $\Delta_n$ and left-canonical normal form $x = \Delta_n^p A_1 \cdots A_k$ ($p = \inf(x) \in \mathbb{Z}$, $k = \ell(x) \ge 0$, $\sup(x) = p + k$). Define the *cycling* map $\mathbf{c}(x) = \Delta_n^p A_2 \cdots A_k (\tau^{-p}(A_1))$ and *decycling* map $\mathbf{d}(x) = \Delta_n^p (\tau^{p}(A_k)) A_1 \cdots A_{k-1}$ (where $\tau(z) = \Delta_n^{-1} z \Delta_n$), both conjugating $x$ without decreasing $\inf$ or increasing $\sup$.

**Theorem (Elrifai–Morton, 1994; Gebhardt, 2005).** For any braid $x \in B_n$, define its *Super Summit Set* $\mathrm{SSS}(x)$ as the set of conjugates of $x$ attaining minimal canonical length $\ell_{\min}(x)$, and its *Ultra Summit Set* $\mathrm{USS}(x) = \{ y \in \mathrm{SSS}(x) : \mathbf{c}^m(y) = y \text{ for some } m \ge 1 \}$. Then:

1. Both $\mathrm{SSS}(x)$ and $\mathrm{USS}(x)$ are finite, nonempty conjugacy invariants of $x$, and two braids $x, y \in B_n$ are conjugate if and only if $\mathrm{USS}(x) = \mathrm{USS}(y)$ (equivalently any $y' \in \mathrm{USS}(y)$ lies in $\mathrm{USS}(x)$).
2. Repeated cycling and decycling conjugates any input braid into $\mathrm{SSS}(x)$ in time polynomial in its canonical length and $n$. Iterating cycling from an element of $\mathrm{SSS}(x)$ reaches a periodic element in $\mathrm{USS}(x)$ in finitely many steps (bounded by $|\mathrm{SSS}(x)|$, with no general polynomial worst-case bound known).
3. Every two elements of $\mathrm{USS}(x)$ are connected by a chain of *minimal simple conjugations* (transport and pullback edges), so traversing the finite connected graph on $\mathrm{USS}(x)$ computes a conjugator $s \in B_n$ with $s x s^{-1} = y$.

In cryptographic practice, $|\mathrm{USS}(x)|$ is empirically small on generic pseudo-Anosov braids; combined with subgroup-restriction heuristics (Hofheinz–Steinwandt, 2003) to obtain a conjugator in $LB_m$ (or solve the associated decomposition problem), summit-set algorithms break proposed Ko–Lee parameter sets.

## Proof sketch

Elrifai and Morton proved that $\mathrm{SSS}(x)$ is finite and connected under simple conjugations by permutation braids, and that bounded iterations of cycling and decycling strictly increase $\inf$ or decrease $\sup$ until reaching $\mathrm{SSS}(x)$ in polynomial time. Because cycling maps the finite set $\mathrm{SSS}(x)$ into itself, every orbit eventually enters a cycle, forming the nonempty finite subset $\mathrm{USS}(x)$. Gebhardt's convexity theorem shows that minimal simple conjugators preserve $\mathrm{USS}(x)$ and connect every pair of elements in $\mathrm{USS}(x)$, allowing breadth-first search over $\mathrm{USS}(x)$ to recover an explicit conjugator word.

## Depends on

- [Braid group on n strands](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/endomorphisms-of-braid-groups/braid-group.md)
- [Garside's solution of the conjugacy problem in braid groups](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/conjugacy-problem-in-braid-groups/braid-conjugacy-problem-solvable-holds.md)
- [Braid groups have polynomially short conjugators](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/conjugators-in-braid-groups/braid-polynomial-conjugator-length-holds.md)
- [Conjugacy Search Problem in a finitely generated group](conjugacy-search-problem.md)

## Proof depends on

- [Braid group on n strands](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/endomorphisms-of-braid-groups/braid-group.md)
- [Garside's solution of the conjugacy problem in braid groups](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/conjugacy-problem-in-braid-groups/braid-conjugacy-problem-solvable-holds.md)
- [Braid groups have polynomially short conjugators](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/conjugators-in-braid-groups/braid-polynomial-conjugator-length-holds.md)

## Sources

- E. A. Elrifai and H. R. Morton, "Algorithms for Positive Braids", *The Quarterly Journal of Mathematics* 45(4), 1994, Sections 2–4 ([DOI 10.1093/qmath/45.4.479](https://doi.org/10.1093/qmath/45.4.479)).
- V. Gebhardt, "A new approach to the conjugacy problem in Garside groups", *Journal of Algebra* 292(1), 2005, Theorems 1.12 and 2.8 ([DOI 10.1016/j.jalgebra.2005.02.002](https://doi.org/10.1016/j.jalgebra.2005.02.002)).
- D. Hofheinz and R. Steinwandt, "A Practical Attack on Some Braid Group Based Cryptographic Primitives", *PKC 2003*, LNCS 2567, Springer, 2003, Sections 3–4 ([DOI 10.1007/3-540-36288-6_14](https://doi.org/10.1007/3-540-36288-6_14)).
