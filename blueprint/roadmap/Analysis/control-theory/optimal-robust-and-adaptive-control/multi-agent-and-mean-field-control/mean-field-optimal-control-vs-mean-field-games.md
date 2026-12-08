# Potential equivalence and adjoint divergence between mean-field optimal control and mean-field games

In mean-field optimal control, internalizing how controls reshape the population measure $\mu_t$ adds a distributional coupling term to the adjoint equation that is absent in mean-field games; a potential mean-field game equilibrium coincides with the optimality system of the auxiliary potential control problem $\int L_0\,d\mu + \mathcal{F}(\mu)$.

Consider a continuum population evolving under distribution-independent dynamics $\partial_t \mu_t + \operatorname{div}_x(v(t, x, u_t(x))\, \mu_t) = 0$ (or general controlled dynamics $v(t, \mu_t, u_t)$) with individual running cost $L_0(x, u) + f(x, \mu)$ and terminal cost $g(x, \mu)$.

**Theorem (Bensoussan–Frehse–Yam 2013; Carmona–Delarue 2018).**

1. (**Adjoint distributional externality in mean-field optimal control.**) In a mean-field game (Nash equilibrium), each agent takes the flow $\mu_t$ as fixed, so the individual adjoint/HJB equation contains no distributional variation with respect to $\mu_t$. In mean-field optimal control minimizing $\int_0^T \int L(x, \mu_t, u_t(x))\,d\mu_t(x)\,dt + \Psi(\mu_T)$ subject to $\partial_t \mu_t + \operatorname{div}(v(t, \mu_t, u_t)\,\mu_t) = 0$, the Wasserstein Pontryagin adjoint equation acquires the additional distributional variation term

$$
\int_{\mathbb{R}^d} \Bigl(\nabla_\mu L(y, \mu_t, u_t(y))(x) - D_\mu v(t, \mu_t, u_t(y))(y)(x)^\top r(t, y)\Bigr)\, d\mu_t(y).
$$

2. (**Potential mean-field game equivalence.**) When the dynamics $v(t, x, u)$ do not depend on $\mu$ and the coupling functions derive as linear functional derivatives $f(x, \mu) = \frac{\delta \mathcal{F}}{\delta \mu}(x)$ and $g(x, \mu) = \frac{\delta \mathcal{G}}{\delta \mu}(x)$ of smooth potential functionals $\mathcal{F}, \mathcal{G}$ on $\mathcal{P}_2(\mathbb{R}^d)$, the mean-field game optimality system coincides with the first-order optimality system of the **potential mean-field optimal control problem** minimizing

$$
\int_0^T \left( \int_{\mathbb{R}^d} L_0\bigl(x, u_t(x)\bigr)\, d\mu_t(x) + \mathcal{F}(\mu_t) \right) dt + \mathcal{G}(\mu_T),
$$

which in general differs from minimizing the aggregate social cost $\int_0^T \int (L_0(x, u_t(x)) + f(x, \mu_t))\,d\mu_t(x)\,dt + \int g(x, \mu_T)\,d\mu_T(x)$ unless $\mathcal{F}$ and $\mathcal{G}$ are linear in $\mu$.

## Depends on

- [Pontryagin maximum principle for mean-field optimal control in Wasserstein space](pontryagin-maximum-principle-in-wasserstein-space.md)
- [The mean field game system](../../../../GameTheory/noncooperative-games/mean-field-games/mean-field-game-system.md)

## Proof depends on

- [Pontryagin maximum principle for mean-field optimal control in Wasserstein space](pontryagin-maximum-principle-in-wasserstein-space.md)
- [The mean field game system](../../../../GameTheory/noncooperative-games/mean-field-games/mean-field-game-system.md)

## Sources

- [A. Bensoussan, J. Frehse, and P. Yam, *Mean Field Games and Mean Field Type Control Theory*, SpringerBriefs in Mathematics, Springer, 2013](https://doi.org/10.1007/978-1-4614-8508-7), Chapters 4–5.
- [R. Carmona and F. Delarue, *Probabilistic Theory of Mean Field Games with Applications I*, Springer, 2018](https://doi.org/10.1007/978-3-319-58920-6), Chapter 6, Sections 6.1–6.2 and Section 6.7.
