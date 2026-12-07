# Tao–Vu four-moment theorem

If two Wigner matrices $M_N$ and $M'_N$ of the same symmetry class have entries whose first four moments agree, then the joint distributions of any fixed number of rescaled eigenvalues in the bulk (and, with the edge extension, near the spectral edge) are asymptotically identical.

Let $M_N = N^{-1/2}(X_{ij})$ and $M'_N = N^{-1/2}(X'_{ij})$ be two $N \times N$ real symmetric ($\beta = 1$) or complex Hermitian ($\beta = 2$) Wigner matrices with independent upper-triangular entries satisfying uniform exponential tail decay $\mathbb{P}(|X_{ij}| > t) \le C e^{-c t^\alpha}$ and $\mathbb{P}(|X'_{ij}| > t) \le C e^{-c t^\alpha}$ for fixed constants $C, c, \alpha > 0$. Suppose that $X_{ij}$ and $X'_{ij}$ **match to order $4$** for all $1 \le i < j \le N$ (that is, $\mathbb{E}[(\operatorname{Re} X_{ij})^a (\operatorname{Im} X_{ij})^b] = \mathbb{E}[(\operatorname{Re} X'_{ij})^a (\operatorname{Im} X'_{ij})^b]$ for all integers $a, b \ge 0$ with $a + b \le 4$) and match to order $2$ on the diagonal $i = j$.

Let $\lambda_1(M_N) \le \dots \le \lambda_N(M_N)$ and $\lambda_1(M'_N) \le \dots \le \lambda_N(M'_N)$ be the ordered eigenvalues.

1. **Bulk four-moment theorem (Tao–Vu 2011):** Fix an integer $k \ge 1$ and a bulk margin $\varepsilon \in (0, 1/2)$. There exists a sufficiently small constant $c_0 > 0$ (depending only on $k$, $\varepsilon$, and the tail parameters) such that for every smooth function $G : \mathbb{R}^k \to \mathbb{R}$ satisfying $\|\nabla^j G\|_\infty \le N^{c_0}$ for $0 \le j \le 5$, and every tuple of bulk indices $\varepsilon N \le i_1 < \dots < i_k \le (1 - \varepsilon) N$,

    $$
    \Bigl|\mathbb{E}\bigl[G\bigl(N\lambda_{i_1}(M_N), \dots, N\lambda_{i_k}(M_N)\bigr)\bigr] - \mathbb{E}\bigl[G\bigl(N\lambda_{i_1}(M'_N), \dots, N\lambda_{i_k}(M'_N)\bigr)\bigr]\Bigr| \le C N^{-c_0},
    $$

    for all sufficiently large $N$.

2. **Edge four-moment comparison (Tao–Vu 2010):** Under the same four-moment matching hypotheses (matching to order $4$ off the diagonal and to order $2$ on the diagonal), for any fixed $k \ge 1$ and smooth bounded test function $G : \mathbb{R}^k \to \mathbb{R}$ with bounded derivatives up to order $5$, the rescaled edge eigenvalues $\bigl(N^{2/3}(\lambda_{N - j + 1}(M_N) - 2)\bigr)_{j=1}^k$ and $\bigl(N^{2/3}(\lambda_{N - j + 1}(M'_N) - 2)\bigr)_{j=1}^k$ have expectations under $G$ differing by $O(N^{-c_0})$ for sufficiently small $c_0 > 0$.

## Depends on

- [Normalised real Wigner matrix](../wigner-matrix-real.md)
- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)

## Proof depends on

- [Normalised real Wigner matrix](../wigner-matrix-real.md)
- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)
- [Entrywise and averaged local semicircle law](../local-laws-and-rigidity/entrywise-and-averaged-local-semicircle-law.md)
- [Optimal eigenvalue rigidity for generalized Wigner matrices](../local-laws-and-rigidity/optimal-eigenvalue-rigidity-wigner.md)
- [Isotropic eigenvector delocalization for generalized Wigner matrices](../eigenvector-statistics-and-que/isotropic-eigenvector-delocalization.md)

## Sources

- T. Tao and V. Vu, *Random matrices: Universality of local eigenvalue statistics*, Acta Math. 206 (2011), no. 1, 127–204, [DOI](https://doi.org/10.1007/s11511-011-0061-3), Section 1, Theorem 15 (bulk indices).
- T. Tao and V. Vu, *Random matrices: Universality of local eigenvalue statistics up to the edge*, Comm. Math. Phys. 298 (2010), no. 2, 549–572, [DOI](https://doi.org/10.1007/s00220-010-1044-5), Section 1, Theorem 1.13 (edge indices).
