# Short-time edge relaxation of Dyson Brownian motion and Tracy–Widom universality

Along Dyson Brownian motion started from an initial configuration with regular square-root edge profile and optimal edge rigidity, the rescaled extreme eigenvalues relax to the universal Tracy–Widom $\beta$-edge process on the short time scale $t \gg N^{-1/3}$.

Fix $\beta \ge 1$, an integer $k \ge 1$, and a smooth bounded test function $O : \mathbb{R}^k \to \mathbb{R}$. Let $\lambda(t) = (\lambda_1(t), \dots, \lambda_N(t))$ solve Dyson Brownian motion of parameter $\beta$ (with confining potential $V$ or free drift) started from an initial configuration $\lambda(0) \in \Delta_N$ whose empirical spectral measure has a regular square-root upper spectral edge at $E_+(0)$ (matching $\rho(x) \sim c_0 \sqrt{(E_+ - x)_+}$ near $E_+$) and obeys optimal edge rigidity on scales down to $N^{-2/3+\varepsilon}$. Let $E_+(t)$ and $\gamma_0(t) > 0$ denote the deterministic equilibrium-measure upper edge and edge scaling parameter at time $t$ (given by the free-convolution edge for free Dyson Brownian motion), and let $(\xi_1^{(\beta)} > \xi_2^{(\beta)} > \dots)$ be the extreme eigenvalues of the limiting $\mathrm{Airy}_\beta$ point process (whose rightmost-particle laws for $\beta = 1, 2$ are the Tracy–Widom distributions $F_1$ and $F_2$). Then for any time $t$ satisfying $N^{-1/3 + \omega} \le t \le N^{-\omega}$ (for fixed small $\omega > 0$),

$$
\lim_{N \to \infty} \mathbb{E}\Bigl[O\Bigl(\gamma_0(t)\, N^{2/3}\bigl(\lambda_N(t) - E_+(t)\bigr), \dots, \gamma_0(t)\, N^{2/3}\bigl(\lambda_{N-k+1}(t) - E_+(t)\bigr)\Bigr)\Bigr] = \mathbb{E}\bigl[O\bigl(\xi_1^{(\beta)}, \dots, \xi_k^{(\beta)}\bigr)\bigr].
$$

Combined with two-moment edge Green function comparison (for $\beta = 1, 2$) or equilibrium-measure matching (for general $\beta$-ensembles), this yields edge Tracy–Widom universality for generalized Wigner matrices and general one-cut regular $\beta$-ensembles.

## Depends on

- [Dyson Brownian motion stochastic differential equation](../spectral-laws-and-dyson-bm/dyson-brownian-motion-sde.md)
- [Tracy–Widom edge scaling limit for the Gaussian unitary ensemble](../../../point-processes/determinantal-spectral-processes/gue-edge-scaling-tracy-widom-limit.md)
- [Edge universality for Wigner matrices (Tracy–Widom $F_1$ and $F_2$)](../../../point-processes/determinantal-spectral-processes/wigner-edge-universality-tracy-widom.md)

## Proof depends on

- [Dyson Brownian motion stochastic differential equation](../spectral-laws-and-dyson-bm/dyson-brownian-motion-sde.md)
- [Strong well-posedness and non-collision of Dyson Brownian motion](../spectral-laws-and-dyson-bm/dyson-non-collision-and-matrix-brownian-motion.md)
- [Hydrodynamic limit of Dyson Brownian motion](../spectral-laws-and-dyson-bm/dyson-hydrodynamic-limit-and-free-convolution.md)
- [Optimal eigenvalue rigidity for generalized Wigner matrices](../local-laws-and-rigidity/optimal-eigenvalue-rigidity-wigner.md)
- [Dyson Brownian motion coupling and discrete parabolic Hölder regularity](dyson-bm-coupling-and-parabolic-holder-regularity.md)
- [Green function comparison theorem for Wigner matrices](green-function-comparison-theorem.md)
- [Tracy–Widom edge scaling limit for the Gaussian unitary ensemble](../../../point-processes/determinantal-spectral-processes/gue-edge-scaling-tracy-widom-limit.md)

## Expansion

Decompose the dynamical edge relaxation theorem into three components following Adhikari–Huang (2020) and Bourgade–Erdős–Yau (2014):

1. **Edge free-convolution profile:** track the deterministic edge $E_+(t)$ and curvature $\gamma_0(t)$ of $\mu_0 \boxplus \sigma_t$ via the complex Burgers equation and verify square-root behavior at scale $t$.
2. **Edge coupling and energy estimate:** couple $\lambda(t)$ with a Gaussian $\beta$-ensemble Dyson Brownian motion $\mu(t)$ rescaled to match $E_+(t)$ and $\gamma_0(t)$, localize the difference equation near the spectral edge using finite speed of propagation, and prove an $L^2 \to L^\infty$ Nash / energy decay bound showing $\gamma_0(t)|(\lambda_{N-j}(t) - E_+(t)) - (\mu_{N-j}(t) - E_+(t))| \ll N^{-2/3}$ for $t \gg N^{-1/3}$.
3. **Transfer to general ensembles:** combine with two-moment edge Green function comparison for generalized Wigner matrices and with local equilibrium relaxation for general $\beta$-ensembles.

## Sources

- A. Adhikari and J. Huang, *Dyson Brownian motion for general $\beta$ and potential at the edge*, Probab. Theory Related Fields 178 (2020), no. 3–4, 893–950, [DOI](https://doi.org/10.1007/s00440-020-00992-9), Section 1, Theorem 1.2 and Section 3.
- P. Bourgade, L. Erdős, and H.-T. Yau, *Edge universality of beta ensembles*, Comm. Math. Phys. 332 (2014), no. 1, 261–353, [DOI](https://doi.org/10.1007/s00220-014-2120-z), Section 2, Theorem 2.1 and Theorem 2.4.
- L. Erdős and H.-T. Yau, *A Dynamical Approach to Random Matrix Theory*, Courant Lecture Notes in Mathematics 28, American Mathematical Society (2017), [AMS](https://doi.org/10.1090/cln/028).
