# Probabilistic quantum unique ergodicity and eigenstate thermalization for Wigner matrices

Each eigenvector $\mathbf{u}_k$ of a generalized Wigner matrix is asymptotically flat with probability $1 - o(1)$ on any deterministic subset $I$ with $|I| \to \infty$, and standard Wigner eigenvectors obey the eigenstate thermalization bound $|\langle \mathbf{u}_k, A \mathbf{u}_l \rangle| \prec N^{-1/2} \|A\|$ globally and $\prec N^{-1/2}\langle |A|^2 \rangle^{1/2}$ in the bulk.

Let $H$ be an $N \times N$ generalized Wigner matrix ($N \ge 2$) of symmetry class $\beta \in \{1, 2\}$ with doubly stochastic variance profile $c_1 N^{-1} \le s_{ij} \le C_1 N^{-1}$ and uniform subexponential tails, with orthonormal eigenbasis $(\mathbf{u}_1, \dots, \mathbf{u}_N)$.

1. **Probabilistic local Quantum Unique Ergodicity (QUE):** Let $I \subset \{1, \dots, N\}$ be any deterministic subset with $|I| \ge 1$, and let $a = (a_1, \dots, a_N) \in \mathbb{R}^N$ be deterministic weights with $\sum_{i=1}^N a_i = 0$ and $\max_i |a_i| \le 1$. Then there exists a constant $\delta > 0$ such that for every $\varepsilon > 0$ and uniformly in $1 \le k \le N$,

    $$
    \mathbb{P}\!\left(\left|\frac{N}{|I|} \sum_{i \in I} |u_k(i)|^2 - 1\right| > \varepsilon\right) \le \frac{C}{\varepsilon^2}\!\left(\frac{1}{|I|} + N^{-\delta}\right),
    $$

    and similarly $\mathbb{P}\bigl(|\sum_{i=1}^N a_i |u_k(i)|^2| > \varepsilon\bigr) \le C \varepsilon^{-2} (N^{-1} + N^{-\delta})$, so for each $k$ the eigenvector mass on any deterministic set $I$ with $|I| \to \infty$ concentrates around $|I|/N$ with probability $1 - o(1)$.

2. **Eigenstate Thermalization Hypothesis (ETH) for Wigner matrices:** For a standard Wigner matrix $H$ (uniform off-diagonal variances $s_{ij} = N^{-1}$) and any deterministic $N \times N$ matrix $A$ with $\operatorname{tr} A = 0$, writing $\|A\|$ for the operator norm and $\langle |A|^2 \rangle := N^{-1} \operatorname{tr}(A^* A)$, one has uniformly over the entire spectrum $1 \le k, l \le N$ (Cipolloni–Erdős–Schröder 2021, Theorem 2.2),

    $$
    \bigl|\langle \mathbf{u}_k, A \mathbf{u}_l \rangle\bigr| \prec \frac{\|A\|}{\sqrt{N}},
    $$

    and for any fixed bulk margin $\delta \in (0, 1/2)$, uniformly over bulk indices $k, l \in [\delta N, (1 - \delta) N]$ (Cipolloni–Erdős–Schröder 2022, Theorem 2.6), the rank-uniform sharpening

    $$
    \bigl|\langle \mathbf{u}_k, A \mathbf{u}_l \rangle\bigr| \prec \frac{\langle |A|^2 \rangle^{1/2}}{\sqrt{N}},
    $$

    establishing both diagonal QUE ($k = l$) and off-diagonal eigenvector overlap suppression ($k \ne l$) with optimal $N^{-1/2}$ fluctuation scale.

## Depends on

- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)

## Proof depends on

- [Isotropic local semicircle law](../local-laws-and-rigidity/isotropic-local-semicircle-law.md)
- [Isotropic eigenvector delocalization for generalized Wigner matrices](isotropic-eigenvector-delocalization.md)
- [Maximum principle and finite-speed relaxation of the eigenvector moment flow](emf-maximum-principle-and-finite-speed-propagation.md)
- [Asymptotic Gaussianity of eigenvector entries of generalized Wigner matrices](asymptotic-gaussianity-of-wigner-eigenvectors.md)

## Expansion

Decompose probabilistic QUE and ETH into three modular components following Bourgade–Yau (2017) and Cipolloni–Erdős–Schröder (2021, 2022):

1. **Second-moment QUE via two-coordinate eigenvector asymptotic independence:** evaluate $\mathbb{E}\bigl[\bigl(\sum_{i \in I} (N |u_k(i)|^2 - 1)\bigr)^2\bigr]$ using the $n = 2$ eigenvector moment flow and isotropic comparison to prove $\operatorname{Cov}(N|u_k(i)|^2, N|u_k(j)|^2) = O(N^{-\delta})$ for $i \ne j$.
2. **Multi-resolvent local law for traceless observables:** prove the global two-resolvent bound with $\|A\|^2$ across the spectrum, and in the bulk ($|\operatorname{Re} z_1|, |\operatorname{Re} z_2| \le 2 - \delta'$) the rank-uniform bound $\langle \operatorname{Im} G(z_1)\, A\, \operatorname{Im} G(z_2)\, A^* \rangle \prec \langle |A|^2 \rangle$ for $\operatorname{tr} A = 0$ down to $\eta_1, \eta_2 \ge N^{-1+\varepsilon}$ via cumulant expansion and self-consistent multi-resolvent equations.
3. **Extraction of eigenvector overlaps:** bound $|\langle \mathbf{u}_k, A \mathbf{u}_l \rangle|^2 \le N \eta^2 \langle \operatorname{Im} G(\lambda_k + i\eta)\, A\, \operatorname{Im} G(\lambda_l + i\eta)\, A^* \rangle$ at $\eta = N^{-1+\varepsilon}$ to deduce the global $N^{-1/2} \|A\|$ ETH bound for all $k, l$ and the rank-uniform $N^{-1/2} \langle |A|^2 \rangle^{1/2}$ bound in the bulk.

## Sources

- P. Bourgade and H.-T. Yau, *The eigenvector moment flow and local quantum unique ergodicity*, Comm. Math. Phys. 350 (2017), no. 1, 231–278, [DOI](https://doi.org/10.1007/s00220-016-2627-6), Section 1, Theorem 1.3 and Theorem 1.5.
- G. Cipolloni, L. Erdős, and D. Schröder, *Eigenstate thermalization hypothesis for Wigner matrices*, Comm. Math. Phys. 388 (2021), no. 2, 1005–1048, [DOI](https://doi.org/10.1007/s00220-021-04239-z), Section 2, Theorem 2.2 (operator norm bound).
- G. Cipolloni, L. Erdős, and D. Schröder, *Rank-uniform local law for Wigner matrices*, Forum Math. Sigma 10 (2022), e96, [DOI](https://doi.org/10.1017/fms.2022.86), Theorem 2.6 (bulk normalized Hilbert–Schmidt ETH bound).
