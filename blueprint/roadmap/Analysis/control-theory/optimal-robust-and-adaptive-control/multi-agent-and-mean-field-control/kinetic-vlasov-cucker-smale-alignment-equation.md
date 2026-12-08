# Kinetic Vlasov-type Cucker–Smale alignment equation

The kinetic Vlasov-type Cucker–Smale equation evolves a phase-space probability measure $\mu_t(x, v)$ on $\mathbb{R}^d \times \mathbb{R}^d$ under free spatial transport and nonlocal pairwise velocity alignment, recovering the finite-agent Cucker–Smale ODE for empirical measures.

Let $d \ge 1$, $T > 0$, $\lambda > 0$, and let $\psi : [0, \infty) \to (0, \infty)$ be a bounded, nonincreasing, locally Lipschitz communication weight (such as $\psi(r) = (1 + r^2)^{-\beta / 2}$ with $\beta \ge 0$). For a Borel probability measure $\mu \in \mathcal{P}_1(\mathbb{R}^d \times \mathbb{R}^d)$, we define the **nonlocal alignment acceleration field** $\mathcal{H}[\mu] : \mathbb{R}^d \times \mathbb{R}^d \to \mathbb{R}^d$ by

$$
\mathcal{H}[\mu]\,(x, v) = \lambda \iint_{\mathbb{R}^d \times \mathbb{R}^d} \psi\bigl(\|x - y\|_2\bigr)\, (w - v)\, d\mu(y, w).
$$

A narrowly continuous curve $t \mapsto \mu_t \in \mathcal{P}_1(\mathbb{R}^{2d})$ is defined to be a **measure-valued weak solution of the kinetic Vlasov-type Cucker–Smale equation**

$$
\partial_t \mu_t + v \cdot \nabla_x \mu_t + \operatorname{div}_v\bigl(\mathcal{H}[\mu_t]\, \mu_t\bigr) = 0 \qquad \text{in } \mathbb{R}^{2d} \times (0, T)
$$

with initial measure $\mu_0 \in \mathcal{P}_1(\mathbb{R}^{2d})$ if for every test function $\varphi \in C_c^\infty([0, T) \times \mathbb{R}^{2d})$,

$$
\int_0^T \iint_{\mathbb{R}^{2d}} \bigl(\partial_t \varphi + v \cdot \nabla_x \varphi + \mathcal{H}[\mu_t]\,(x, v) \cdot \nabla_v \varphi\bigr)\, d\mu_t(x, v)\,dt + \iint_{\mathbb{R}^{2d}} \varphi(0, x, v)\, d\mu_0(x, v) = 0.
$$

For any $N \ge 2$, every solution $(x_1(t), v_1(t), \dots, x_N(t), v_N(t))$ of the $N$-agent Cucker–Smale ODE defines a measure-valued weak solution of the kinetic Vlasov-type Cucker–Smale equation via its **empirical measure** $\mu_t^N = \frac{1}{N} \sum_{i=1}^N \delta_{(x_i(t), v_i(t))}$ (and conversely for atomic solutions with $N$ distinct initial states, up to permutation of particle labels).

## Depends on

- [Cucker–Smale flocking model](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/cucker-smale-flocking-model.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Proof depends on

- [Cucker–Smale flocking model](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/cucker-smale-flocking-model.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Sources

- [S.-Y. Ha and E. Tadmor, From particle to kinetic and hydrodynamic descriptions of flocking, *Kinet. Relat. Models* 1 (2008), 415–435](https://doi.org/10.3934/krm.2008.1.415), Sections 2–3, eq. (3.1).
- [J. A. Cañizo, J. A. Carrillo, and J. Rosado, A well-posedness theory in measures for some kinetic models of collective motion, *Math. Models Methods Appl. Sci.* 21 (2011), 515–539](https://doi.org/10.1142/S0218202511005131), Section 2.
