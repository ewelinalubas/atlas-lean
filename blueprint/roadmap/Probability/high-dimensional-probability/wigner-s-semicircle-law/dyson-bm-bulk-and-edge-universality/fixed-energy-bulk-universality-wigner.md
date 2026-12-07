# Fixed-energy bulk universality for generalized Wigner matrices

At every fixed energy $E \in (-2, 2)$ in the bulk of the semicircle law, without any energy averaging, the rescaled $k$-point eigenvalue correlation functions and single-gap distributions of a generalized Wigner matrix converge to the universal GOE ($\beta = 1$) or GUE ($\beta = 2$) limits.

Let $H$ be an $N \times N$ generalized Wigner matrix ($N \ge 2$) of symmetry class $\beta \in \{1, 2\}$ with doubly stochastic variance profile $c_1 N^{-1} \le s_{ij} \le C_1 N^{-1}$ and uniform finite moments $\mathbb{E}|\sqrt{N}\, h_{ij}|^p \le C_p$ for all $p \ge 1$. Fix a single energy $E \in (-2, 2)$ (strictly inside the bulk, so $\rho_{\mathrm{sc}}(E) = \frac{1}{2\pi}\sqrt{4 - E^2} > 0$), an integer $k \ge 1$, and a smooth compactly supported test function $O \in C_c^\infty(\mathbb{R}^k)$. Let $p_N^{(k)}$ and $p_{N,\mathrm{G}}^{(k)}$ denote the $k$-point correlation functions of $H$ and of the matching GOE/GUE ensemble. Then

$$
\lim_{N \to \infty} \int_{\mathbb{R}^k} O(\alpha_1, \dots, \alpha_k)\, \frac{1}{\rho_{\mathrm{sc}}(E)^k} \Bigl(p_N^{(k)} - p_{N,\mathrm{G}}^{(k)}\Bigr)\!\left(E + \frac{\alpha_1}{N \rho_{\mathrm{sc}}(E)}, \dots, E + \frac{\alpha_k}{N \rho_{\mathrm{sc}}(E)}\right) d\alpha_1 \cdots d\alpha_k = 0.
$$

In particular, for complex Hermitian generalized Wigner matrices ($\beta = 2$), the fixed-energy correlation functions converge weakly to $\det[K_{\mathrm{sine}}(\alpha_i, \alpha_j)]_{i,j=1}^k$, and for every bulk index sequence $i_N$ with $\gamma_{i_N} \to E \in (-2, 2)$ the normalized gap $N \rho_{\mathrm{sc}}(E)(\lambda_{i_N + 1} - \lambda_{i_N})$ converges in distribution to the universal GOE/GUE bulk spacing law.

## Depends on

- [Semicircle density](../semicircle-pdfreal.md)
- [Gaudin–Mehta sine-kernel limit of the GUE kernel at the origin](../../../point-processes/determinantal-spectral-processes/gaudin-mehta-sine-kernel-limit.md)
- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)

## Proof depends on

- [Optimal eigenvalue rigidity for generalized Wigner matrices](../local-laws-and-rigidity/optimal-eigenvalue-rigidity-wigner.md)
- [Gaussian-divisible Wigner matrices and matrix Ornstein–Uhlenbeck flow](gaussian-divisible-matrix-and-ou-flow.md)
- [Green function comparison theorem for Wigner matrices](green-function-comparison-theorem.md)
- [Homogenization of coupled Dyson Brownian motion](dyson-bm-homogenization-and-fixed-energy-relaxation.md)
- [Gaudin–Mehta sine-kernel limit of the GUE kernel at the origin](../../../point-processes/determinantal-spectral-processes/gaudin-mehta-sine-kernel-limit.md)

## Expansion

Decompose the fixed-energy universality proof into three stages following Bourgade–Erdős–Yau–Yin (2016):

1. **Gaussian-divisible fixed-energy universality:** apply homogenization of coupled Dyson Brownian motion at time $t_1 = N^{-1+\omega}$ together with a quantitative control of the macroscopic shift $\zeta_{i_0}(t_1)$ to establish fixed-energy correlation and single-gap universality for $H_{t_1}$.
2. **Matching-moment reverse flow construction:** construct an initial generalized Wigner matrix $\tilde{H}_0$ whose OU evolution $\tilde{H}_{t_1}$ matches the first three moments of $H$ exactly and the fourth moment up to $O(t_1) = O(N^{-1+\omega})$.
3. **Green function comparison at fixed energy:** transfer fixed-energy correlation functions and gap observables from $\tilde{H}_{t_1}$ to $H$ using the bulk Green function comparison theorem at scale $\eta = N^{-1-\varepsilon}$ and smoothed indicator approximations.

## Sources

- P. Bourgade, L. Erdős, H.-T. Yau, and J. Yin, *Fixed energy universality for generalized Wigner matrices*, Comm. Pure Appl. Math. 69 (2016), no. 10, 1815–1881, [DOI](https://doi.org/10.1002/cpa.21624), Section 2, Theorem 2.1 and Corollary 2.2.
- B. Landon, P. Sosoe, and H.-T. Yau, *Fixed energy universality of Dyson Brownian motion*, Adv. Math. 346 (2019), 1137–1332, [DOI](https://doi.org/10.1016/j.aim.2019.02.010), Section 2, Theorem 2.5.
