# Mean-field sparse optimal control problem in Wasserstein space

A mean-field sparse optimal control problem minimizes a state cost plus an $L^1$-sparsity control penalty over measure-valued trajectories governed by a controlled nonlocal continuity or Vlasov equation with spatially Lipschitz feedback controls in Wasserstein space.

Let $d \ge 1$, $T > 0$, $\gamma > 0$, $M > 0$, $L_u > 0$, and let $\mathcal{F}_{M, L_u}$ denote the compact convex class of spatially Lipschitz, uniformly bounded feedback control vector fields $f : \mathbb{R}^d \to \mathbb{R}^d$ satisfying $\|f\|_{L^\infty(\mathbb{R}^d)} \le M$ and $\|f\|_{\mathrm{Lip}} \le L_u$ (following Fornasier–Piccoli–Rossi 2014, Section 3). An admissible control is a measurable map $u \in L^\infty([0, T]; \mathcal{F}_{M, L_u})$ driving the **controlled nonlocal continuity equation** on $\mathbb{R}^d \times [0, T]$ (or phase space $\mathbb{R}^{2d}$ for kinetic Cucker–Smale)

$$
\partial_t \mu_t + \operatorname{div}_x\Bigl(\bigl(V[\mu_t]\,(x) + u(t, x)\bigr)\, \mu_t\Bigr) = 0, \qquad \mu_0 \in \mathcal{P}_c(\mathbb{R}^d),
$$

where $V[\mu]$ is a locally Lipschitz nonlocal interaction field so that every $u \in L^\infty([0, T]; \mathcal{F}_{M, L_u})$ generates a unique global measure-valued solution $\mu \in C^0([0, T]; (\mathcal{P}_1(\mathbb{R}^d), W_1))$. Given a continuous nonnegative running state cost $L : \mathcal{P}_1(\mathbb{R}^d) \to [0, \infty)$ and terminal cost $\Psi : \mathcal{P}_1(\mathbb{R}^d) \to \mathbb{R}$, the **mean-field sparse optimal control problem** is defined as minimizing the Bolza–$L^1$ functional

$$
\mathcal{J}(\mu, u) = \int_0^T \left( L(\mu_t) + \gamma \int_{\mathbb{R}^d} \|u(t, x)\|_2\, d\mu_t(x) \right) dt + \Psi(\mu_T)
$$

over all admissible pairs $(\mu, u)$ with $u \in L^\infty([0, T]; \mathcal{F}_{M, L_u})$. The $L^1(\mu_t)$ penalty is the continuum counterpart of the finite-agent $\ell^1$ sparsity penalty $\frac{\gamma}{N} \sum_{i=1}^N \|u_i(t)\|_2$.

## Depends on

- [Controlled Cucker–Smale multi-agent system with sparse ℓ¹ control budget](controlled-cucker-smale-system-with-sparse-budget.md)
- [Kinetic Vlasov-type Cucker–Smale alignment equation](kinetic-vlasov-cucker-smale-alignment-equation.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Proof depends on

- [Controlled Cucker–Smale multi-agent system with sparse ℓ¹ control budget](controlled-cucker-smale-system-with-sparse-budget.md)
- [Kinetic Vlasov-type Cucker–Smale alignment equation](kinetic-vlasov-cucker-smale-alignment-equation.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Sources

- [M. Fornasier, B. Piccoli, and F. Rossi, Mean-field sparse optimal control, *Philos. Trans. R. Soc. A* 372 (2014), 20130400](https://doi.org/10.1098/rsta.2013.0400), Section 3.
- [M. Fornasier, S. Lisini, C. Orrieri, and G. Savaré, Mean-field optimal control as $\Gamma$-limit of finite agent controls, *Eur. J. Appl. Math.* 30 (2019), 1153–1186](https://doi.org/10.1017/S0956792519000044), Section 2.
