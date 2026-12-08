# Well-posedness of time-evolving measure crowd models in Wasserstein space

For bounded Lipschitz desired velocities and Lipschitz repulsive interaction kernels, the Piccoli–Tosin time-evolving measure crowd model admits a unique global measure-valued solution in $C^0([0, T]; (\mathcal{P}_1, W_1))$ that depends Lipschitz-continuously on the initial crowd distribution and preserves the multiscale decomposition.

Consider the multiscale measure-valued crowd continuity equation $\partial_t \mu_t + \operatorname{div}(v[\mu_t]\, \mu_t) = 0$ on $\mathbb{R}^d \times [0, T]$ with $v[\mu]\,(x) = v_{\mathrm{des}}(x) + (K * \mu)(x)$ (and its discrete-time pushforward iteration $\mu_{n+1} = (\mathrm{Id} + \Delta t\, v[\mu_n])_\# \mu_n$ in domains with obstacles). Assume:

1. $v_{\mathrm{des}} \in (L^\infty \cap \mathrm{Lip})(\mathbb{R}^d; \mathbb{R}^d)$ is bounded and globally Lipschitz;
2. the interaction kernel $K \in (L^\infty \cap \mathrm{Lip})(\mathbb{R}^d; \mathbb{R}^d)$ is bounded and globally Lipschitz (regularized smoothly at the boundary of the sensory cone when anisotropic).

Then for every initial probability measure $\mu_0 \in \mathcal{P}_1(\mathbb{R}^d)$ and every $T > 0$:

1. (**Existence, uniqueness, and discrete convergence.**) The discrete-time pushforward schemes $\mu^k$ converge in $C^0([0, T]; (\mathcal{P}_1(\mathbb{R}^d), W_1))$ as $\Delta t_k \to 0^+$ to the unique global measure-valued solution $\mu_t$ of $\partial_t \mu_t + \operatorname{div}(v[\mu_t]\, \mu_t) = 0$ (Piccoli–Tosin 2011, Theorem 4.4; Cristiani–Piccoli–Tosin 2014, Chapter 4).
2. (**$W_1$ continuous dependence and structure preservation.**) For any two solutions $\mu_t, \nu_t$, there exists a constant $C > 0$ depending only on $\|v_{\mathrm{des}}\|_{\mathrm{Lip}}$ and $\|K\|_{\mathrm{Lip}}$ such that $W_1(\mu_t, \nu_t) \le e^{C t} W_1(\mu_0, \nu_0)$ for all $t \in [0, T]$. Moreover, the atomic and absolutely continuous parts evolve invariantly under the homeomorphic characteristic flow $\Phi_t$.

## Depends on

- [Cristiani–Piccoli–Tosin multiscale measure-valued crowd model](multiscale-measure-valued-crowd-model.md)
- [1-Wasserstein stability estimate for measure-valued transport equations](wasserstein-stability-of-transport-equations.md)
- [The Wasserstein distance metrizes weak convergence in $P_p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-convergence/tendsto-wasserstein-iff.md)

## Proof depends on

- [Cristiani–Piccoli–Tosin multiscale measure-valued crowd model](multiscale-measure-valued-crowd-model.md)
- [1-Wasserstein stability estimate for measure-valued transport equations](wasserstein-stability-of-transport-equations.md)
- [The Wasserstein distance metrizes weak convergence in $P_p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-convergence/tendsto-wasserstein-iff.md)

## Sources

- [B. Piccoli and A. Tosin, Time-evolving measures and macroscopic modeling of pedestrian flow, *Arch. Ration. Mech. Anal.* 199 (2011), 707–738](https://doi.org/10.1007/s00205-010-0366-y), Sections 3–4, Theorems 3.3 and 4.4.
- [B. Piccoli and A. Tosin, Pedestrian flows in bounded domains with obstacles, *Contin. Mech. Thermodyn.* 21 (2009), 85–107](https://doi.org/10.1007/s00161-009-0100-x), Section 3.
- [E. Cristiani, B. Piccoli, and A. Tosin, *Multiscale Modeling of Pedestrian Dynamics*, MS&A 12, Springer, 2014](https://doi.org/10.1007/978-3-319-06620-2), Chapter 4.
