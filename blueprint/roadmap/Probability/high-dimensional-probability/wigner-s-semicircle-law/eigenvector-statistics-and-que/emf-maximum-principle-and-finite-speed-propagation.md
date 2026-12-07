# Maximum principle and finite-speed relaxation of the eigenvector moment flow

Using an $\ell^\infty$ maximum principle and optimal finite speed of propagation, the eigenvector moment flow $f_t(\boldsymbol{\eta})$ relaxes to its equilibrium constant $1$ globally (bulk and edge) on time scale $t \ge N^{-1/4+\varepsilon}$, and in the bulk on the optimal time scale $t \gg N^{-1}$.

Fix $N \ge 2$, $\beta \in \{1, 2\}$, a fixed particle count $n \ge 1$, and a deterministic unit vector $\mathbf{q}$. Let $H(t)$ evolve by matrix Ornstein–Uhlenbeck / Dyson Brownian motion from a generalized Wigner matrix $H(0)$ satisfying the isotropic local semicircle law and optimal eigenvalue rigidity, and let $f_t(\boldsymbol{\eta})$ be the associated eigenvector moment flow on $\Omega_n$.

1. **Global relaxation via maximum principle:** For any time $t$ with $N^{-1/4 + \varepsilon} \le t \le N^{-\varepsilon}$ (for fixed small $\varepsilon > 0$), there exists $c > 0$ such that with overwhelming probability,

    $$
    \sup_{\boldsymbol{\eta} \in \Omega_n} \bigl|f_t(\boldsymbol{\eta}) - 1\bigr| \le N^{-c}.
    $$

2. **Optimal-time bulk relaxation via finite speed of propagation:** Fix a bulk index interval $I_\kappa = [\kappa N, (1 - \kappa) N]$ ($\kappa \in (0, 1/2)$) and a time $t = N^{-1 + \omega}$ ($0 < \omega < 1/4$). Then there exists $c' > 0$ (depending on $n, \kappa, \omega$) such that with overwhelming probability, for every configuration $\boldsymbol{\eta} \in \Omega_n$ supported strictly inside $I_\kappa$,

    $$
    \bigl|f_t(\boldsymbol{\eta}) - 1\bigr| \le N^{-c'}.
    $$

## Depends on

- [Dyson eigenvector flow and the Bourgade–Yau eigenvector moment flow](dyson-eigenvector-flow-and-moment-flow.md)
- [Duality and reversibility of the eigenvector moment flow](eigenvector-moment-flow-duality-and-reversibility.md)

## Proof depends on

- [Isotropic local semicircle law](../local-laws-and-rigidity/isotropic-local-semicircle-law.md)
- [Optimal eigenvalue rigidity for generalized Wigner matrices](../local-laws-and-rigidity/optimal-eigenvalue-rigidity-wigner.md)
- [Isotropic eigenvector delocalization for generalized Wigner matrices](isotropic-eigenvector-delocalization.md)
- [Duality and reversibility of the eigenvector moment flow](eigenvector-moment-flow-duality-and-reversibility.md)

## Expansion

Decompose the EMF relaxation proof into three stages following Bourgade–Yau (2017), Sections 4, 6, and 7:

1. **Local spectral averaging from isotropic local law:** prove that for any $n$-particle configuration $\boldsymbol{\eta}$, the local average $\operatorname{Av}_\eta(f_t)$ over eigenvalues within window $\eta \gg N^{-1}$ is $1 + O(N^{-c})$ by expressing resolvent traces of $\langle \mathbf{q}, \operatorname{Im} G(z) \mathbf{q}\rangle$ in terms of $f_t$.
2. **Parabolic maximum principle:** evaluate $\partial_t f_t = \mathcal{B}(t) f_t$ at an extremal configuration $\boldsymbol{\eta}_*$ where $f_t$ achieves its maximum, splitting jumps into short-range ($|i - j| \le \ell$) and long-range terms to derive a quantitative contraction ODE for $\max_{\boldsymbol{\eta}} (f_t(\boldsymbol{\eta}) - 1)$ at time $t \gg N^{-1/4}$.
3. **Finite speed of propagation and bulk localization:** introduce an exponentially tilted barrier distance on $\Omega_n$ and show that the short-range EMF semigroup propagates probability mass across index distance $\gg N t$ with exponentially small error, reducing bulk equilibration time from $N^{-1/4}$ to the optimal scale $t \gg N^{-1}$.

## Sources

- P. Bourgade and H.-T. Yau, *The eigenvector moment flow and local quantum unique ergodicity*, Comm. Math. Phys. 350 (2017), no. 1, 231–278, [DOI](https://doi.org/10.1007/s00220-016-2627-6), Section 4, Theorem 4.1, Section 6, Theorem 6.1, and Section 7, Theorem 7.1.
