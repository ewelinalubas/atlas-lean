# Discrete maximum principle and total-variation bound for the Follow-the-Leader model

Solutions of the Follow-the-Leader ODE system exist globally without vehicle collisions, satisfy a discrete maximum principle $0 < R_i(t) \le \rho_{\max}$, and preserve a uniform spatial total-variation bound independent of $N$.

Let $N \ge 1$, $\ell > 0$, $\rho_{\max} > 0$, and let $v \in C^1([0, \rho_{\max}])$ be strictly decreasing with $v(0) = v_{\max} > 0$ and $v(\rho_{\max}) = 0$. Suppose initial positions $x_0^0 < \dots < x_N^0$ satisfy $x_{i+1}^0 - x_i^0 \ge \ell / \rho_{\max}$ for all $0 \le i \le N - 1$. Then:

1. (**Global collision-free existence and maximum principle.**) The Follow-the-Leader ODE admits a unique global $C^1$ solution $(x_0, \dots, x_N)$ on $[0, \infty)$ such that for every $t \ge 0$ and every $i \in \{0, \dots, N - 1\}$,

$$
x_{i+1}(t) - x_i(t) \ge \frac{\ell}{\rho_{\max}}, \qquad 0 < R_i(t) = \frac{\ell}{x_{i+1}(t) - x_i(t)} \le \rho_{\max}.
$$

2. (**Uniform BV bound.**) Setting $R_{-1}(t) = R_N(t) = 0$, the piecewise-constant density $\rho^N(\cdot, t)$ has nonincreasing spatial total variation:

$$
\mathrm{TV}\bigl(\rho^N(\cdot, t)\bigr) = \sum_{i=-1}^{N-1} |R_{i+1}(t) - R_i(t)| \le \mathrm{TV}\bigl(\rho^N(\cdot, 0)\bigr) \qquad \text{for all } t \ge 0.
$$

3. (**$L^1$ time equicontinuity.**) For all $0 \le s \le t$, $\|\rho^N(\cdot, t) - \rho^N(\cdot, s)\|_{L^1(\mathbb{R})} \le C\, \mathrm{TV}(\rho^N(\cdot, 0))\, (t - s)$ with a constant $C$ depending only on $v_{\max}$ and $\|v'\|_{L^\infty}$, independent of $N$.

The discrete maximum principle follows because the headway derivative $\frac{d}{dt}(x_{i+1} - x_i) = v(R_{i+1}) - v(R_i)$ is nonnegative whenever $R_i = \rho_{\max}$ (as $v(\rho_{\max}) = 0 \le v(R_{i+1})$). Differentiating $\sum_{i=-1}^{N-1} |R_{i+1} - R_i|$ along the monotone tridiagonal density ODE $\dot{R}_i = -\ell^{-1} R_i^2 (v(R_{i+1}) - v(R_i))$ yields nonpositive sign contributions at every local extremum of $i \mapsto R_i(t)$.

## Depends on

- [Follow-the-Leader microscopic traffic ODE model](follow-the-leader-microscopic-traffic-model.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Proof depends on

- [Follow-the-Leader microscopic traffic ODE model](follow-the-leader-microscopic-traffic-model.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Sources

- [M. Di Francesco and M. D. Rosini, Rigorous derivation of nonlinear scalar conservation laws from follow-the-leader type models via many particle limit, *Arch. Ration. Mech. Anal.* 217 (2015), 831–871](https://doi.org/10.1007/s00205-015-0843-4), Lemma 2 and Proposition 3.
- [H. Holden and N. H. Risebro, Follow-the-Leader models can be viewed as a numerical approximation to the Lighthill–Whitham–Richards model for traffic flow, *Netw. Heterog. Media* 13 (2018), 409–421](https://doi.org/10.3934/nhm.2018018), Lemmas 2.1–2.3.
