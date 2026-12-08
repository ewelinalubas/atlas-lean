# Γ-convergence of finite-agent optimal control to mean-field optimal control

As the number of agents $N \to \infty$, the finite-dimensional $N$-agent optimal control functionals with uniformly bounded, spatially Lipschitz controls (or $L^p$-bounded controls with coercive $p > 1$ cost) $\Gamma$-converge to the mean-field optimal control functional in Wasserstein space, so optimal trajectories and optimal values converge to mean-field minimizers.

Consider a sequence of $N$-agent controlled alignment systems with empirical initial measures $\mu_0^N = \frac{1}{N} \sum_{i=1}^N \delta_{z_i^{N,0}}$ supported in a common compact ball $B_{R_0}$ satisfying $W_1(\mu_0^N, \mu_0) \to 0$ as $N \to \infty$. Minimize the finite-agent cost functional

$$
\mathcal{J}_N(z^N, u) = \int_0^T \left( L(\mu_t^N) + \frac{\gamma}{N} \sum_{i=1}^N \|u(t, z_i^N(t))\|_2 \right) dt + \Psi(\mu_T^N)
$$

over admissible spatially Lipschitz controls $u \in L^\infty([0, T]; \mathcal{F}_{M, L_u})$ with uniform amplitude bound $M$ and uniform spatial Lipschitz bound $L_u$ (Fornasier–Piccoli–Rossi 2014, Section 4; see also the open-loop $L^p$ flux-measure formulation for $p > 1$ in Fornasier–Lisini–Orrieri–Savaré 2019, Theorem 5.1). Suppose $L$ and $\Psi$ are continuous with respect to $W_1$ on compactly supported probability measures and the nonlocal interaction kernel is locally Lipschitz with at-most-linear growth.

Then as $N \to \infty$:

1. (**$\Gamma$-convergence of functionals.**) The lifted functionals $\mathcal{J}_N$ $\Gamma$-converge (with respect to uniform-in-time $W_1$ convergence of state measures and weak-$*$ convergence in $L^\infty([0, T]; \mathcal{F}_{M, L_u})$) to the mean-field sparse optimal control functional $\mathcal{J}$.
2. (**Convergence of minimizers and optimal values.**) For every sequence of $N$-agent optimal pairs $(\mu^{N,*}, u^{N,*})$, the minimal costs converge to the mean-field optimum, $\lim_{N \to \infty} \min \mathcal{J}_N = \min \mathcal{J}$, and every cluster point in $C^0([0, T]; (\mathcal{P}_1, W_1))$ is an optimal trajectory of the mean-field optimal control problem.

## Depends on

- [Mean-field sparse optimal control problem in Wasserstein space](mean-field-sparse-optimal-control-problem.md)
- [Mean-field limit of the Cucker–Smale flocking model to the kinetic Vlasov equation](mean-field-limit-of-cucker-smale-system.md)
- [The Wasserstein distance metrizes weak convergence in $P_p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-convergence/tendsto-wasserstein-iff.md)

## Proof depends on

- [Mean-field sparse optimal control problem in Wasserstein space](mean-field-sparse-optimal-control-problem.md)
- [Mean-field limit of the Cucker–Smale flocking model to the kinetic Vlasov equation](mean-field-limit-of-cucker-smale-system.md)
- [The Wasserstein distance metrizes weak convergence in $P_p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-convergence/tendsto-wasserstein-iff.md)

## Sources

- [M. Fornasier, B. Piccoli, and F. Rossi, Mean-field sparse optimal control, *Philos. Trans. R. Soc. A* 372 (2014), 20130400](https://doi.org/10.1098/rsta.2013.0400), Section 4, Theorem 4.3.
- [M. Fornasier, S. Lisini, C. Orrieri, and G. Savaré, Mean-field optimal control as $\Gamma$-limit of finite agent controls, *Eur. J. Appl. Math.* 30 (2019), 1153–1186](https://doi.org/10.1017/S0956792519000044), Sections 4–5, Theorem 5.1.
