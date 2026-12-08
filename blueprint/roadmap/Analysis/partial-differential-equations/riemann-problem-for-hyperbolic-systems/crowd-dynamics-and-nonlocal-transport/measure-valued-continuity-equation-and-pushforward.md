# Measure-valued continuity equation and pushforward along characteristic flows

A weakly continuous curve of probability measures $\mu_t$ solves the continuity equation $\partial_t \mu_t + \operatorname{div}(v_t \mu_t) = 0$ distributionally, and for globally Lipschitz velocity fields it is uniquely given by the pushforward of $\mu_0$ along the characteristic ODE flow.

Let $d \ge 1$, $T > 0$, and let $v : [0, T] \times \mathbb{R}^d \to \mathbb{R}^d$ be a Borel vector field satisfying $\int_0^T \int_{\mathbb{R}^d} \|v_t(x)\|_2\, d\mu_t(x)\,dt < \infty$. A narrowly continuous curve $t \mapsto \mu_t \in \mathcal{P}_1(\mathbb{R}^d)$ is defined to be a **distributional (measure-valued) solution of the continuity equation** $\partial_t \mu_t + \operatorname{div}(v_t \mu_t) = 0$ with initial measure $\mu_0 \in \mathcal{P}_1(\mathbb{R}^d)$ if for every test function $\varphi \in C_c^\infty([0, T) \times \mathbb{R}^d)$,

$$
\int_0^T \int_{\mathbb{R}^d} \bigl(\partial_t \varphi(t, x) + \nabla_x \varphi(t, x) \cdot v_t(x)\bigr)\, d\mu_t(x)\,dt + \int_{\mathbb{R}^d} \varphi(0, x)\, d\mu_0(x) = 0.
$$

When $v$ is Carathéodory (measurable in $t$, globally Lipschitz in $x$ with $L^1(0, T)$ Lipschitz constant and at-most-linear growth $\|v_t(x)\|_2 \le C(t)(1 + \|x\|_2)$), the characteristic ODE $\dot{\Phi}_t(x) = v_t(\Phi_t(x))$, $\Phi_0(x) = x$, generates a unique global flow of homeomorphisms $\Phi_t : \mathbb{R}^d \to \mathbb{R}^d$, and the **pushforward curve** $\mu_t = (\Phi_t)_\# \mu_0$ defined by $\int \psi\, d\mu_t = \int \psi(\Phi_t(x))\, d\mu_0(x)$ is the unique narrowly continuous solution of the continuity equation in $\mathcal{P}_1(\mathbb{R}^d)$.

## Depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)
- [Global existence and uniqueness for globally Lipschitz ODEs](../../../ordinary-differential-equations/maximal-solutions-and-global-existence/ode-global-exists-of-global-lipschitz.md)

## Proof depends on

- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)
- [Global existence and uniqueness for globally Lipschitz ODEs](../../../ordinary-differential-equations/maximal-solutions-and-global-existence/ode-global-exists-of-global-lipschitz.md)

## Sources

- [L. Ambrosio, N. Gigli, and G. Savaré, *Gradient Flows in Metric Spaces and in the Space of Probability Measures*, 2nd ed., Birkhäuser, 2008](https://doi.org/10.1007/978-3-7643-8722-8), Chapter 8, Section 8.1, Proposition 8.1.8.
- [F. Santambrogio, *Optimal Transport for Applied Mathematicians*, Birkhäuser, 2015](https://doi.org/10.1007/978-3-319-20828-2), Chapter 4, Section 4.1.
- [B. Piccoli and F. Rossi, Transport equation with nonlocal velocity in Wasserstein spaces: convergence of numerical schemes, *Acta Appl. Math.* 124 (2013), 73–105](https://doi.org/10.1007/s10440-012-9771-6), Section 2.
