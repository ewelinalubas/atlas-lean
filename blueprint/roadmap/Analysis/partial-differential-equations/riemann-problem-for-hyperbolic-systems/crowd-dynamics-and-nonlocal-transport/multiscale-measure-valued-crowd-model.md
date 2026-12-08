# Cristiani–Piccoli–Tosin multiscale measure-valued crowd model

The Cristiani–Piccoli–Tosin multiscale crowd model unifies discrete agents (such as crowd leaders) and continuous macroscopic density in a single positive Radon measure $\mu_t = \theta \mu_t^{\mathrm{micro}} + (1 - \theta)\mu_t^{\mathrm{macro}}$ transported by a nonlocal vision-cone velocity field.

Let $d \ge 2$, let $\Omega \subseteq \mathbb{R}^d$ be a walking domain, and fix a scale-coupling parameter $\theta \in [0, 1]$. At time $t \ge 0$, we define the **multiscale crowd distribution** as a convex combination of an atomic microscopic measure and an absolutely continuous macroscopic measure:

$$
\mu_t = \theta\, \varepsilon_t + (1 - \theta)\, \rho_t\, \mathcal{L}^d, \qquad \varepsilon_t = \frac{1}{N} \sum_{k=1}^N \delta_{x_k(t)},
$$

where $x_1(t), \dots, x_N(t) \in \Omega$ are discrete individual positions and $\rho_t \in L^1(\Omega; [0, \infty))$ is a continuum crowd density. Given a desired velocity field $v_{\mathrm{des}} : \Omega \to \mathbb{R}^d$ and an anisotropic interaction kernel $K : \mathbb{R}^d \to \mathbb{R}^d$ supported in a forward sensory cone $S(x) \subset \mathbb{R}^d$ around each pedestrian, the **nonlocal multiscale velocity** is defined by

$$
v[\mu_t]\,(x) = v_{\mathrm{des}}(x) + \int_{S(x)} K(y - x)\, d\mu_t(y).
$$

The **Cristiani–Piccoli–Tosin multiscale crowd model** evolves $\mu_t$ via the single measure-valued continuity equation $\partial_t \mu_t + \operatorname{div}(v[\mu_t]\, \mu_t) = 0$ (coupling the particle ODEs $\dot{x}_k = v[\mu_t]\,(x_k)$ with the macroscopic transport PDE $\partial_t \rho_t + \operatorname{div}(v[\mu_t]\, \rho_t) = 0$). Taking $\theta = 1$ recovers purely microscopic particle dynamics, whereas $\theta = 0$ recovers purely macroscopic nonlocal crowd flow.

## Depends on

- [Measure-valued continuity equation and pushforward along characteristic flows](measure-valued-continuity-equation-and-pushforward.md)
- [1-Wasserstein stability estimate for measure-valued transport equations](wasserstein-stability-of-transport-equations.md)

## Proof depends on

- [Measure-valued continuity equation and pushforward along characteristic flows](measure-valued-continuity-equation-and-pushforward.md)
- [1-Wasserstein stability estimate for measure-valued transport equations](wasserstein-stability-of-transport-equations.md)

## Sources

- [E. Cristiani, B. Piccoli, and A. Tosin, Multiscale modeling of granular flows with application to crowd dynamics, *Multiscale Model. Simul.* 9 (2011), 155–182](https://doi.org/10.1137/100797515), Sections 2–3.
- [E. Cristiani, B. Piccoli, and A. Tosin, *Multiscale Modeling of Pedestrian Dynamics*, MS&A 12, Springer, 2014](https://doi.org/10.1007/978-3-319-06620-2), Chapter 5.
