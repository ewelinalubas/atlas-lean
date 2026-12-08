# Direct-method existence of optimal controls for nonlocal continuity equations

Under compact control sets, Filippov-type convexity of admissible velocities and costs, uniform Lipschitz and at-most-linear growth of the nonlocal vector field, and lower semicontinuity of the cost functional in $W_p$, the mean-field optimal control problem admits at least one optimal trajectory–control pair.

Let $d \ge 1$, $p \in [1, \infty)$, $T > 0$, let $U$ be a compact metric space of controls, and consider the controlled nonlocal continuity equation $\partial_t \mu_t + \operatorname{div}_x(v(t, \mu_t, u(t))\, \mu_t) = 0$ on $\mathbb{R}^d \times [0, T]$ with initial datum $\mu_0 \in \mathcal{P}_c(\mathbb{R}^d)$ (compactly supported). Assume:

1. (**Uniform Lipschitz and linear-growth bounds.**) The velocity $(t, \mu, u, x) \mapsto v(t, \mu, u)(x)$ is measurable in $t$, continuous in $(\mu, u)$, uniformly $L$-Lipschitz in $(x, \mu)$ on bounded balls with respect to $W_1$, and satisfies $\|v(t, \mu, u)(x)\|_2 \le m(t)(1 + \|x\|_2 + M_1(\mu))$ for an $L^1(0, T)$ function $m$;
2. (**Convexity of the augmented velocity–cost set.**) For every $(t, \mu)$, the epigraph set $\{(v(t, \mu, u), \lambda) : u \in U,\; \lambda \ge L(t, \mu, u)\}$ is convex (automatically satisfied for control-affine dynamics $v(t, \mu, u) = V[\mu] + B u$ with convex compact $U$ and convex running cost $u \mapsto L(t, \mu, u)$);
3. (**Lower semicontinuity.**) The running cost $L$ and terminal cost $\Psi$ are bounded below and lower semicontinuous with respect to $W_p$.

Then the infimum of $\int_0^T L(t, \mu_t, u(t))\,dt + \Psi(\mu_T)$ is finite and attained by at least one admissible pair $(\mu^*, u^*)$ with $\mu^* \in \mathrm{AC}([0, T]; (\mathcal{P}_p(\mathbb{R}^d), W_p))$. The proof extracts a uniformly convergent minimizing sequence of measure curves via the Ascoli–Arzelà theorem in $(\mathcal{P}_p, W_p)$ and passes to the limit in the controlled velocity–cost pairing via Mazur's lemma / Filippov's selection theorem.

## Depends on

- [Mean-field sparse optimal control problem in Wasserstein space](mean-field-sparse-optimal-control-problem.md)
- [Dobrushin 1-Wasserstein stability theorem for Vlasov-type kinetic equations](dobrushin-wasserstein-stability-for-vlasov-equations.md)
- [The Wasserstein distance metrizes weak convergence in $P_p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-convergence/tendsto-wasserstein-iff.md)

## Proof depends on

- [Mean-field sparse optimal control problem in Wasserstein space](mean-field-sparse-optimal-control-problem.md)
- [Dobrushin 1-Wasserstein stability theorem for Vlasov-type kinetic equations](dobrushin-wasserstein-stability-for-vlasov-equations.md)
- [The Wasserstein distance metrizes weak convergence in $P_p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-convergence/tendsto-wasserstein-iff.md)

## Sources

- [B. Bonnet and H. Frankowska, Differential inclusions in Wasserstein spaces: the Cauchy–Lipschitz framework, *J. Differential Equations* 271 (2021), 594–637](https://doi.org/10.1016/j.jde.2020.08.031), Section 4, Theorem 3.
- [M. Fornasier, S. Lisini, C. Orrieri, and G. Savaré, Mean-field optimal control as $\Gamma$-limit of finite agent controls, *Eur. J. Appl. Math.* 30 (2019), 1153–1186](https://doi.org/10.1017/S0956792519000044), Section 3, Theorem 3.6.
