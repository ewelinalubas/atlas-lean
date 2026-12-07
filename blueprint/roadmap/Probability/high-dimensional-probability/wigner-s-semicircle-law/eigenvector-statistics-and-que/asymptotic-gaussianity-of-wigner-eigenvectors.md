# Asymptotic Gaussianity of eigenvector entries of generalized Wigner matrices

For any generalized Wigner matrix, after assigning a uniform random sign or phase to each eigenvector, any fixed finite collection of normalized eigenvector projections $\sqrt{N}\langle \mathbf{q}, \mathbf{u}_{k_1} \rangle, \dots, \sqrt{N}\langle \mathbf{q}, \mathbf{u}_{k_m} \rangle$ converges jointly in distribution to independent standard Gaussians in both bulk and edge.

Let $H$ be an $N \times N$ generalized Wigner matrix ($N \ge 2$) of symmetry class $\beta \in \{1, 2\}$ with doubly stochastic variance profile $c_1 N^{-1} \le s_{ij} \le C_1 N^{-1}$ and uniform subexponential tails, and let $(\mathbf{u}_1, \dots, \mathbf{u}_N)$ be an orthonormal eigenbasis of $H$. Fix an integer $m \ge 1$, a real polynomial $P : \mathbb{R}^m \to \mathbb{R}$, and any deterministic unit vector $\mathbf{q} \in \mathbb{R}^N$ (for $\beta = 1$) or $\mathbf{q} \in \mathbb{C}^N$ (for $\beta = 2$). Let $(Z_1, \dots, Z_m)$ be i.i.d. standard real normal $\mathcal{N}(0, 1)$ (for $\beta = 1$) or standard complex normal $\mathcal{N}_{\mathbb{C}}(0, 1)$ (for $\beta = 2$, so $\mathbb{E}|Z_j|^2 = 1$). Then there exists $c > 0$ such that uniformly over all distinct index tuples $1 \le k_1 < \dots < k_m \le N$ and all unit vectors $\mathbf{q}$,

$$
\Bigl|\mathbb{E}\Bigl[P\bigl(N|\langle \mathbf{q}, \mathbf{u}_{k_1}\rangle|^2, \dots, N|\langle \mathbf{q}, \mathbf{u}_{k_m}\rangle|^2\bigr)\Bigr] - \mathbb{E}\Bigl[P\bigl(|Z_1|^2, \dots, |Z_m|^2\bigr)\Bigr]\Bigr| \le C N^{-c}.
$$

In particular, assigning an independent uniform random sign $\pm 1$ (for $\beta = 1$) or phase $e^{i\phi}$ (for $\beta = 2$) to each eigenvector yields joint convergence in distribution of $(\sqrt{N}\langle \mathbf{q}, \mathbf{u}_{k_1}\rangle, \dots, \sqrt{N}\langle \mathbf{q}, \mathbf{u}_{k_m}\rangle)$ to $(Z_1, \dots, Z_m)$, generalizing the four-moment matching results of Knowles–Yin and Tao–Vu to arbitrary generalized Wigner ensembles without moment matching.

## Depends on

- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)
- [The multivariate Gaussian density](../../../distributions/continuous/multivariate-normal-distribution/gaussian-density/multivariate-gaussian-eq-with-density.md)

## Proof depends on

- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)
- [Gaussian-divisible Wigner matrices and matrix Ornstein–Uhlenbeck flow](../dyson-bm-bulk-and-edge-universality/gaussian-divisible-matrix-and-ou-flow.md)
- [Green function comparison theorem for Wigner matrices](../dyson-bm-bulk-and-edge-universality/green-function-comparison-theorem.md)
- [Maximum principle and finite-speed relaxation of the eigenvector moment flow](emf-maximum-principle-and-finite-speed-propagation.md)

## Expansion

Decompose the asymptotic Gaussianity proof into two stages following Bourgade–Yau (2017), Section 5 and Appendix A:

1. **Gaussian-divisible eigenvector normality:** deduce convergence of all polynomial moments of $(N|\langle \mathbf{q}, \mathbf{u}_{k_1}(t)\rangle|^2, \dots, N|\langle \mathbf{q}, \mathbf{u}_{k_m}(t)\rangle|^2)$ to those of $(|Z_1|^2, \dots, |Z_m|^2)$ directly from the EMF relaxation estimate $|f_t(\boldsymbol{\eta}) - 1| \le N^{-c}$ at $t = N^{-1/4+\varepsilon}$ (globally) or $t = N^{-1+\omega}$ (in the bulk).
2. **Removal of the Gaussian component:** transfer eigenvector entry distributions from $H_t$ back to $H_0$ via a four-moment Green function comparison theorem for isotropic resolvent entries $\langle \mathbf{q}, G(z) \mathbf{q}\rangle$ (or, for $t \ll N^{-1/2}$ in the bulk, via the direct Itô continuity argument along Dyson Brownian motion).

## Sources

- P. Bourgade and H.-T. Yau, *The eigenvector moment flow and local quantum unique ergodicity*, Comm. Math. Phys. 350 (2017), no. 1, 231–278, [DOI](https://doi.org/10.1007/s00220-016-2627-6), Section 1, Theorem 1.2 and Corollary 1.4.
- A. Knowles and J. Yin, *Eigenvector distribution of Wigner matrices*, Probab. Theory Related Fields 155 (2013), no. 3–4, 543–582, [DOI](https://doi.org/10.1007/s00440-011-0407-y), Theorem 1.2 (under four-moment matching).
