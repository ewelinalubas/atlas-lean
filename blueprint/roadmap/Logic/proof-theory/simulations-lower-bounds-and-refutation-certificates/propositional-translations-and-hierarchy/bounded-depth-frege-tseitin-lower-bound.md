# Exponential bounded-depth Frege lower bounds for Tseitin contradictions

Constant-depth Frege refutations of Tseitin contradictions require exponential size on constant-degree expanders (Ben-Sasson) and size $\exp(\Omega(n^{1/(58(d+1))}))$ on the $n \times n$ grid (Håstad), pushing the polynomial-size depth threshold to $\Omega(\log n / \log \log n)$.

Let $\mathrm{Tseitin}(G, f)$ denote the unsatisfiable Tseitin contradiction on an undirected graph $G = (V, E)$ with odd total vertex charge.

**Theorem (Ben-Sasson; Håstad).**

1. *Constant-degree expanders (Ben-Sasson 2002):* On constant-degree expander graphs $G$ on $n$ vertices, every depth-$d$ Frege refutation of $\mathrm{Tseitin}(G, f)$ requires size $\exp(\Omega(n^{c^{-d}}))$ for an absolute constant $c > 1$, showing that polynomial-size Frege proofs require depth $\Omega(\log \log n)$.
2. *Two-dimensional $n \times n$ grids (Håstad 2020/2021):* On the $n \times n$ toroidal/planar grid graph $G_n$, every depth-$d$ Frege refutation of $\mathrm{Tseitin}(G_n, f)$ requires size

$$
\exp\Bigl(\Omega\bigl(n^{1 / (58(d+1))}\bigr)\Bigr).
$$

Consequently, any polynomial-size Frege refutation of $\mathrm{Tseitin}(G_n, f)$ requires formula depth at least $\Omega(\log n / \log \log n)$, nearly matching the $O(\log n)$ depth of balanced-tree Frege proofs.
3. In particular, constant-depth Frege cannot refute Tseitin contradictions on grids or constant-degree expanders in subexponential size, whereas $\mathrm{AC}^0[2]$-Frege and unrestricted Frege refute them in polynomial size.

**Proof sketch.** Ben-Sasson reduces Tseitin contradictions on expanders via random graph restrictions to bounded-depth lower bounds for parity / PHP-type principles. Håstad (2020/2021) introduces a specialized multi-switching lemma for structured random edge restrictions on the $n \times n$ grid that preserve grid connectivity and parity constraints across $d$ depth-reduction rounds while shrinking the grid side length only polynomially per round (factor $n^{-O(1/d)}$), yielding the $\exp(\Omega(n^{1/(58(d+1))}))$ size bound and the $\Omega(\log n / \log \log n)$ depth bound.

## Depends on

- [Bounded-depth Frege proofs](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/bounded-depth-frege-proofs.md)
- [Polynomial-size Frege and AC^0[2]-Frege proofs of Tseitin contradictions](tseitin-contradictions-polynomial-frege-upper-bound.md)

## Proof depends on

- [PHP switching lemma and k-evaluations for bounded-depth Frege](php-switching-lemma-and-k-evaluations.md)
- [Polynomial-size Frege and AC^0[2]-Frege proofs of Tseitin contradictions](tseitin-contradictions-polynomial-frege-upper-bound.md)

## Sources

- E. Ben-Sasson, "Hard examples for the bounded depth Frege proof system", *Computational Complexity* 11(3–4):109–136, 2002, [doi:10.1007/s00037-002-0172-5](https://doi.org/10.1007/s00037-002-0172-5) (Theorem 1.1: exponential depth-$d$ Frege lower bound for Tseitin on expanders).
- J. Håstad, "On small-depth Frege proofs for Tseitin for grids", *Journal of the ACM* 68(1), Article 1, 2020/2021, [doi:10.1145/3425606](https://doi.org/10.1145/3425606) (Theorem 1.1: $\exp(\Omega(n^{1/(58(d+1))}))$ size bound and $\Omega(\log n / \log \log n)$ depth bound on $n \times n$ grids).
