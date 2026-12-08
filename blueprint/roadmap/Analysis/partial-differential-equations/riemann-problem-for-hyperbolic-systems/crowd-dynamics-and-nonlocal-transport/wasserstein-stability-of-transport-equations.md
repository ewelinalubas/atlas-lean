# 1-Wasserstein stability estimate for measure-valued transport equations

For two measure-valued solutions of continuity equations driven by globally Lipschitz velocity fields $v_t$ and $w_t$, their 1-Wasserstein distance is controlled quantitatively by the initial distance and the time-integrated $L^\infty$ discrepancy of the velocity fields via Gronwall's inequality.

Let $d \ge 1$, $T > 0$, and let $v, w : [0, T] \times \mathbb{R}^d \to \mathbb{R}^d$ be bounded Borel vector fields such that $v_t$ is globally $L$-Lipschitz in $x$ uniformly for a.e. $t \in [0, T]$ ($\|v_t(x) - v_t(y)\|_2 \le L \|x - y\|_2$) and $w_t$ is globally Lipschitz in $x$ so that both characteristic flows $\Phi_t^v$ and $\Phi_t^w$ exist globally. Let $\mu_0, \nu_0 \in \mathcal{P}_1(\mathbb{R}^d)$ and let $\mu_t = (\Phi_t^v)_\# \mu_0$ and $\nu_t = (\Phi_t^w)_\# \nu_0$ be the unique measure-valued solutions of $\partial_t \mu_t + \operatorname{div}(v_t \mu_t) = 0$ and $\partial_t \nu_t + \operatorname{div}(w_t \nu_t) = 0$.

Then for every $t \in [0, T]$,

$$
W_1(\mu_t, \nu_t) \le e^{L t}\, W_1(\mu_0, \nu_0) + \int_0^t e^{L(t - s)}\, \|v_s - w_s\|_{L^\infty(\mathbb{R}^d)}\,ds.
$$

In particular, when $v = w$, the transport flow is $e^{Lt}$-Lipschitz in $W_1$: $W_1((\Phi_t^v)_\# \mu_0, (\Phi_t^v)_\# \nu_0) \le e^{Lt} W_1(\mu_0, \nu_0)$.

The proof pushes forward an optimal $W_1$-coupling $\pi_0$ between $\mu_0$ and $\nu_0$ by $(\Phi_t^v, \Phi_t^w)$ to form an admissible coupling of $(\mu_t, \nu_t)$ and applies Gronwall's inequality to the pointwise trajectory separation $\|\Phi_t^v(x) - \Phi_t^w(y)\|_2$, using the triangle inequality and Kantorovich–Rubinstein duality.

## Depends on

- [Measure-valued continuity equation and pushforward along characteristic flows](measure-valued-continuity-equation-and-pushforward.md)
- [Triangle inequality for the Wasserstein distance](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein-triangle.md)
- [Kantorovich–Rubinstein formula](../../../../MeasureTheory/optimal-transport/wasserstein-distances/kantorovich-rubinstein-formula/wasserstein-one-eq-i-sup-lipschitz.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Proof depends on

- [Measure-valued continuity equation and pushforward along characteristic flows](measure-valued-continuity-equation-and-pushforward.md)
- [Triangle inequality for the Wasserstein distance](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein-triangle.md)
- [Kantorovich–Rubinstein formula](../../../../MeasureTheory/optimal-transport/wasserstein-distances/kantorovich-rubinstein-formula/wasserstein-one-eq-i-sup-lipschitz.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Sources

- [B. Piccoli and F. Rossi, Transport equation with nonlocal velocity in Wasserstein spaces: convergence of numerical schemes, *Acta Appl. Math.* 124 (2013), 73–105](https://doi.org/10.1007/s10440-012-9771-6), Section 2, Proposition 2.4.
- [F. Santambrogio, *Optimal Transport for Applied Mathematicians*, Birkhäuser, 2015](https://doi.org/10.1007/978-3-319-20828-2), Chapter 4, Section 4.1.
