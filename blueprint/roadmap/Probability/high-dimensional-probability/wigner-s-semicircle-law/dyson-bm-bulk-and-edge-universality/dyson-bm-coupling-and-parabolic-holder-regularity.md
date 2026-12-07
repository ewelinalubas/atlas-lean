# Dyson Brownian motion coupling and discrete parabolic Hölder regularity

Coupling two Dyson Brownian motions $\lambda(t)$ and $\mu(t)$ with identical driving Brownian motions makes their difference $w_i(t) = \lambda_i(t) - \mu_i(t)$ solve a discrete nonlocal parabolic equation whose solutions satisfy a De Giorgi–Nash–Moser Hölder regularity estimate.

Fix $N \ge 2$ and $\beta \ge 1$, and let $\lambda(t) = (\lambda_1(t), \dots, \lambda_N(t))$ and $\mu(t) = (\mu_1(t), \dots, \mu_N(t))$ solve the free Dyson Brownian motion SDE

$$
d\lambda_i(t) = \sqrt{\frac{2}{\beta N}}\, dB_t^i + \frac{1}{N} \sum_{j \ne i} \frac{dt}{\lambda_i(t) - \lambda_j(t)}, \qquad 1 \le i \le N,
$$

driven by the **same** $N$-dimensional standard Brownian motion $(B_t^1, \dots, B_t^N)_{t \ge 0}$, started from initial configurations $\lambda(0), \mu(0) \in \Delta_N$ (or the Ornstein–Uhlenbeck version with drift $-\frac{1}{2}\lambda_i\,dt$, in which case one sets $w_i(t) := e^{t/2}(\lambda_i(t) - \mu_i(t))$). Define the coupled difference vector $w_i(t) := \lambda_i(t) - \mu_i(t)$ and the time-dependent discrete nonlocal operator $(\mathcal{B}(t) u)_i := \sum_{j \ne i} B_{ij}(t)(u_j - u_i)$.

1. **Discrete parabolic difference equation:** Almost surely for all $t > 0$ (where non-collision keeps $\lambda_1(t) < \dots < \lambda_N(t)$ and $\mu_1(t) < \dots < \mu_N(t)$), the Brownian noise cancels identically and $w(t)$ solves $\partial_t w(t) = \mathcal{B}(t) w(t)$ with symmetric positive conductances

    $$
    B_{ij}(t) := \frac{1}{N\bigl(\lambda_i(t) - \lambda_j(t)\bigr)\bigl(\mu_i(t) - \mu_j(t)\bigr)} > 0, \qquad i \ne j.
    $$

    In particular, the maximum principle holds: $\max_{1 \le i \le N} |w_i(t)|$ is nonincreasing in $t$.

2. **De Giorgi–Nash–Moser Hölder regularity:** Assume that on a time interval $[0, t_1]$ with $N^{-1+\omega} \le t_1 \le N^{-\omega}$ (for fixed $\omega > 0$) and a bulk index interval $I = [i_0 - K, i_0 + K]$ ($N t_1 \le K \le c N$), both $\lambda(t)$ and $\mu(t)$ satisfy optimal bulk rigidity $\max_{i \in I} (|\lambda_i(t) - \gamma_i| + |\mu_i(t) - \gamma_i|) \le N^{-1+\varepsilon}$ (for sufficiently small $\varepsilon > 0$) and regular local density bounds ensuring the discrete energy form of $\mathcal{B}(t)$ is uniformly comparable across dyadic scales to the $1$D fractional kernel $N / (i - j)^2$. Then there exist constants $\mathfrak{a} \in (0, 1)$ and $C > 0$ such that every solution $u$ of $\partial_t u = \mathcal{B}(t) u$ satisfies

    $$
    \sup_{|i - i_0| + |j - i_0| \le r} \bigl|u_i(t_1) - u_j(t_1)\bigr| \le C \left(\frac{r}{R}\right)^{\mathfrak{a}} \sup_{t \in [0, t_1]} \sup_{|k - i_0| \le R} |u_k(t)|,
    $$

    for all $1 \le r \le R \le N t_1$, giving quantitative local gap matching $|(\lambda_i(t_1) - \lambda_j(t_1)) - (\mu_i(t_1) - \mu_j(t_1))| \le C N^{-1 - \mathfrak{c}}$ for $|i - j| = O(1)$ near $i_0$, for an exponent $\mathfrak{c} = \mathfrak{c}(\omega, \mathfrak{a}, \varepsilon) > 0$ when $\varepsilon$ is sufficiently small relative to $\omega \mathfrak{a}$.

## Depends on

- [Dyson Brownian motion stochastic differential equation](../spectral-laws-and-dyson-bm/dyson-brownian-motion-sde.md)
- [Strong well-posedness and non-collision of Dyson Brownian motion](../spectral-laws-and-dyson-bm/dyson-non-collision-and-matrix-brownian-motion.md)
- [Classical semicircle eigenvalue locations](../local-laws-and-rigidity/classical-semicircle-eigenvalue-quantiles.md)

## Proof depends on

- [Dyson Brownian motion stochastic differential equation](../spectral-laws-and-dyson-bm/dyson-brownian-motion-sde.md)
- [Strong well-posedness and non-collision of Dyson Brownian motion](../spectral-laws-and-dyson-bm/dyson-non-collision-and-matrix-brownian-motion.md)
- [Classical semicircle eigenvalue locations](../local-laws-and-rigidity/classical-semicircle-eigenvalue-quantiles.md)
- [Optimal eigenvalue rigidity for generalized Wigner matrices](../local-laws-and-rigidity/optimal-eigenvalue-rigidity-wigner.md)

## Sources

- P. Bourgade, L. Erdős, H.-T. Yau, and J. Yin, *Fixed energy universality for generalized Wigner matrices*, Comm. Pure Appl. Math. 69 (2016), no. 10, 1815–1881, [DOI](https://doi.org/10.1002/cpa.21624), Section 3 and Section 9, Theorem 9.6.
- L. Erdős and H.-T. Yau, *A Dynamical Approach to Random Matrix Theory*, Courant Lecture Notes in Mathematics 28, American Mathematical Society (2017), [AMS](https://doi.org/10.1090/cln/028).
