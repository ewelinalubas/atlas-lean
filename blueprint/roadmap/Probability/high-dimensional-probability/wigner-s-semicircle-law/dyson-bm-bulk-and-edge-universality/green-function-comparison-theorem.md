# Green function comparison theorem for Wigner matrices

If two generalized Wigner matrices $H^{(v)}$ and $H^{(w)}$ match in their first three moments and agree up to $O(N^{-\delta})$ in their fourth moments, then smooth functions of their Stieltjes transforms have asymptotically identical expectations down to sub-microscopic scales $\eta = N^{-1-\varepsilon}$ in the bulk and $\eta = N^{-2/3-\varepsilon}$ at the edge.

Let $H^{(v)} = (v_{ij})$ and $H^{(w)} = (w_{ij})$ be two $N \times N$ generalized Wigner matrices ($N \ge 2$) of the same symmetry class $\beta \in \{1, 2\}$ with subexponential tails and matching first four moments (or, in the approximate version, matching moments of order $1, 2, 3$ and fourth-moment discrepancy $\bigl|\mathbb{E}[(\sqrt{N}\, v_{ij})^a (\sqrt{N}\, \overline{v_{ij}})^b] - \mathbb{E}[(\sqrt{N}\, w_{ij})^a (\sqrt{N}\, \overline{w_{ij}})^b]\bigr| \le N^{-\delta}$ for all $a + b = 4$ and some fixed $\delta > 0$). Let $m^{(v)}(z) = N^{-1} \operatorname{tr}(H^{(v)} - zI)^{-1}$ and $m^{(w)}(z) = N^{-1} \operatorname{tr}(H^{(w)} - zI)^{-1}$.

1. **Bulk Green function comparison:** Fix $\kappa > 0$, an integer $n \ge 1$, and a smooth function $F : \mathbb{R}^n \to \mathbb{R}$ with derivatives up to order $5$ bounded by polynomial growth. There exists $\varepsilon_0 > 0$ such that for all $\varepsilon \in (0, \varepsilon_0)$, all energies $E_1, \dots, E_n \in [-2 + \kappa, 2 - \kappa]$, and $\eta = N^{-1 - \varepsilon}$,

    $$
    \lim_{N \to \infty} \Bigl|\mathbb{E}\bigl[F\bigl(\operatorname{Im} m^{(v)}(E_1 + i\eta), \dots, \operatorname{Im} m^{(v)}(E_n + i\eta)\bigr)\bigr] - \mathbb{E}\bigl[F\bigl(\operatorname{Im} m^{(w)}(E_1 + i\eta), \dots, \operatorname{Im} m^{(w)}(E_n + i\eta)\bigr)\bigr]\Bigr| = 0.
    $$

2. **Edge Green function comparison (two-moment matching):** If $H^{(v)}$ and $H^{(w)}$ match only their first two moments ($\mathbb{E}[|v_{ij}|^2] = \mathbb{E}[|w_{ij}|^2]$ and $\mathbb{E}[v_{ij}^2] = \mathbb{E}[w_{ij}^2]$), then for $\eta = N^{-2/3 - \varepsilon}$ and energies $E$ within $O(N^{-2/3 + \varepsilon})$ of $\pm 2$, the expectations of smooth functions of $N \int_{E_1}^{E_2} \operatorname{Im} m(y + i\eta)\, dy$ agree up to $o(1)$ as $N \to \infty$.

## Depends on

- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)
- [Entrywise and averaged local semicircle law](../local-laws-and-rigidity/entrywise-and-averaged-local-semicircle-law.md)

## Proof depends on

- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)
- [Resolvent Schur complement formula and Ward identity](../local-laws-and-rigidity/resolvent-schur-complement-and-ward-identity.md)
- [Entrywise and averaged local semicircle law](../local-laws-and-rigidity/entrywise-and-averaged-local-semicircle-law.md)

## Sources

- L. Erdős, H.-T. Yau, and J. Yin, *Bulk universality for generalized Wigner matrices*, Probab. Theory Related Fields 154 (2012), no. 1–2, 341–407, [DOI](https://doi.org/10.1007/s00440-011-0390-3), Section 2.3, Theorem 2.3.
- L. Erdős, H.-T. Yau, and J. Yin, *Rigidity of eigenvalues of generalized Wigner matrices*, Adv. Math. 229 (2012), no. 3, 1435–1515, [DOI](https://doi.org/10.1016/j.aim.2011.12.010), Section 6, Theorem 6.3 (edge two-moment comparison).
- L. Erdős and H.-T. Yau, *A Dynamical Approach to Random Matrix Theory*, Courant Lecture Notes in Mathematics 28, American Mathematical Society (2017), [AMS](https://doi.org/10.1090/cln/028).
