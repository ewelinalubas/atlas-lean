# Optimal eigenvalue rigidity for generalized Wigner matrices

The ordered eigenvalues $\lambda_1 \le \dots \le \lambda_N$ of a generalized Wigner matrix concentrate around the classical semicircle quantiles $\gamma_k$ with optimal error $|\lambda_k - \gamma_k| \le N^{-2/3+\varepsilon} \min(k, N + 1 - k)^{-1/3}$ with overwhelming probability.

Let $H$ be an $N \times N$ generalized Wigner matrix ($N \ge 2$) with doubly stochastic variance profile $c_1 N^{-1} \le s_{ij} \le C_1 N^{-1}$ and uniform finite moments $\mathbb{E}|\sqrt{N}\, h_{ij}|^p \le C_p$ for all $p \ge 1$ (in particular, subexponential tails suffice). Let $\lambda_1 \le \lambda_2 \le \dots \le \lambda_N$ be the ordered eigenvalues of $H$, let $\gamma_1 < \dots < \gamma_N$ be the classical semicircle locations, and set $\hat{k} := \min(k, N + 1 - k)$ for $1 \le k \le N$. Then:

1. **Eigenvalue counting bound:** uniformly over all $E \in \mathbb{R}$, the eigenvalue counting function $n_N(E) := N^{-1} \#\{k : \lambda_k \le E\}$ satisfies

    $$
    \sup_{E \in \mathbb{R}} \left|n_N(E) - \int_{-2}^E \rho_{\mathrm{sc}}(x)\, dx\right| \prec \frac{1}{N}.
    $$

2. **Optimal eigenvalue rigidity:** for every $\varepsilon > 0$ and every $D > 0$, there exists $N_0(\varepsilon, D)$ such that for all $N \ge N_0(\varepsilon, D)$,

    $$
    \mathbb{P}\Bigl(\exists\, k \in \{1, \dots, N\} : |\lambda_k - \gamma_k| > N^{-2/3 + \varepsilon}\, \hat{k}^{-1/3}\Bigr) \le N^{-D}.
    $$

    In stochastic domination notation, uniformly in $1 \le k \le N$, $|\lambda_k - \gamma_k| \prec N^{-2/3} \hat{k}^{-1/3}$. Thus eigenvalues deviate from their classical locations by at most $N^{-1+\varepsilon}$ in the bulk ($\hat{k} \asymp N$) and $N^{-2/3+\varepsilon}$ at the spectral edges ($\hat{k} = O(1)$).

## Depends on

- [Generalized Wigner matrices and stochastic domination](generalized-wigner-matrix-and-stochastic-domination.md)
- [Classical semicircle eigenvalue locations](classical-semicircle-eigenvalue-quantiles.md)

## Proof depends on

- [Generalized Wigner matrices and stochastic domination](generalized-wigner-matrix-and-stochastic-domination.md)
- [Entrywise and averaged local semicircle law](entrywise-and-averaged-local-semicircle-law.md)
- [Helffer–Sjöstrand functional calculus formula](helffer-sjostrand-functional-calculus-formula.md)
- [Classical semicircle eigenvalue locations](classical-semicircle-eigenvalue-quantiles.md)
- [Strong Bai–Yin theorem, upper bound](../../operator-norm-of-random-matrices/wigner-op-norm-le-two-add.md)

## Sources

- L. Erdős, H.-T. Yau, and J. Yin, *Rigidity of eigenvalues of generalized Wigner matrices*, Adv. Math. 229 (2012), no. 3, 1435–1515, [DOI](https://doi.org/10.1016/j.aim.2011.12.010), Section 2.2, Theorem 2.2.
- L. Erdős, A. Knowles, H.-T. Yau, and J. Yin, *The local semicircle law for a general class of random matrices*, Electron. J. Probab. 18 (2013), no. 59, 1–58, [DOI](https://doi.org/10.1214/EJP.v18-2473), Section 2.2, Theorem 2.13.
- L. Erdős and H.-T. Yau, *A Dynamical Approach to Random Matrix Theory*, Courant Lecture Notes in Mathematics 28, American Mathematical Society (2017), [AMS](https://doi.org/10.1090/cln/028).
