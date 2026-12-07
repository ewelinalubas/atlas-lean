# Gaussian-divisible Wigner matrices and matrix Ornstein–Uhlenbeck flow

The **matrix Ornstein–Uhlenbeck flow** $H_t = e^{-t/2} H_0 + \sqrt{1 - e^{-t}}\, W^{\mathrm{G}}$ interpolates from an initial generalized Wigner matrix $H_0$ to a GOE or GUE matrix $W^{\mathrm{G}}$, defining a **Gaussian-divisible** matrix at every time $t > 0$ whose entry variances evolve smoothly along the flow.

Fix an integer $N \ge 2$, symmetry parameter $\beta \in \{1, 2\}$, and an initial $N \times N$ generalized Wigner matrix $H_0$ with doubly stochastic variance matrix $S_0 = (s_{ij}^{(0)})$. Let $W^{\mathrm{G}}$ be an independent $N \times N$ GOE ($\beta = 1$) or GUE ($\beta = 2$) matrix normalized so that $\mathbb{E}[|W_{ij}^{\mathrm{G}}|^2] = N^{-1}$ for $i \ne j$ and $\mathbb{E}[(W_{ii}^{\mathrm{G}})^2] = (2/\beta) N^{-1}$, and let $B(t)$ be the corresponding Hermitian matrix Brownian motion.

The **matrix Ornstein–Uhlenbeck process** $(H_t)_{t \ge 0}$ started at $H_0$ is defined as the unique strong solution of the linear SDE

$$
dH_t = dB(t) - \frac{1}{2} H_t\, dt, \qquad H_0 \text{ given}.
$$

At each fixed time $t > 0$, a random matrix with the one-time law of $H_t$ is called a **Gaussian-divisible** Wigner matrix, realized explicitly by

$$
H_t \stackrel{d}{=} e^{-t/2} H_0 + \sqrt{1 - e^{-t}}\, W^{\mathrm{G}},
$$

whose entry variances $s_{ij}(t) = e^{-t} s_{ij}^{(0)} + (1 - e^{-t}) \mathbb{E}[|W_{ij}^{\mathrm{G}}|^2]$ satisfy the exact row sum $\sum_{j=1}^N s_{ij}(t) = 1 + (1 - e^{-t})\frac{2/\beta - 1}{N}$ (identically $1$ for $\beta = 2$ and $1 + (1 - e^{-t})/N$ for $\beta = 1$, preserving every individual entry variance whenever $H_0$ itself has the standard GOE/GUE variance profile). An additive Gaussian perturbation $H^{(t)} := H_0 + \sqrt{t}\, W^{\mathrm{G}}$ ($t > 0$) likewise defines a Gaussian-divisible ensemble whose eigenvalues evolve by free Dyson Brownian motion.

## Depends on

- [Joint eigenvalue density of the Gaussian orthogonal and unitary ensembles](../spectral-laws-and-dyson-bm/gaussian-ensembles-joint-eigenvalue-density.md)
- [Dyson Brownian motion stochastic differential equation](../spectral-laws-and-dyson-bm/dyson-brownian-motion-sde.md)
- [Existence of the stationary Ornstein–Uhlenbeck process](../../../stochastic-calculus/ornstein-uhlenbeck-process/exists-is-stationary-ornstein-uhlenbeck.md)
- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)

## Proof depends on

- [Joint eigenvalue density of the Gaussian orthogonal and unitary ensembles](../spectral-laws-and-dyson-bm/gaussian-ensembles-joint-eigenvalue-density.md)
- [Dyson Brownian motion stochastic differential equation](../spectral-laws-and-dyson-bm/dyson-brownian-motion-sde.md)
- [Eigenvalues of matrix Brownian motion follow Dyson Brownian motion](../spectral-laws-and-dyson-bm/dyson-brownian-motion-of-matrix-eigenvalues.md)
- [Existence of the stationary Ornstein–Uhlenbeck process](../../../stochastic-calculus/ornstein-uhlenbeck-process/exists-is-stationary-ornstein-uhlenbeck.md)
- [Generalized Wigner matrices and stochastic domination](../local-laws-and-rigidity/generalized-wigner-matrix-and-stochastic-domination.md)

## Sources

- L. Erdős, H.-T. Yau, and J. Yin, *Bulk universality for generalized Wigner matrices*, Probab. Theory Related Fields 154 (2012), no. 1–2, 341–407, [DOI](https://doi.org/10.1007/s00440-011-0390-3), Section 2.
- L. Erdős and H.-T. Yau, *A Dynamical Approach to Random Matrix Theory*, Courant Lecture Notes in Mathematics 28, American Mathematical Society (2017), [AMS](https://doi.org/10.1090/cln/028).
