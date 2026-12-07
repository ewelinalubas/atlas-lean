# Micro-to-macro convergence of Follow-the-Leader dynamics to the LWR equation

As $N \to \infty$ with per-interval mass $\ell_N = L / N \to 0$, the piecewise-constant empirical density of the Follow-the-Leader model converges strongly in $L^1_{\mathrm{loc}}$ to the unique Kružkov entropy solution of the LWR conservation law.

Let $\rho_{\max} > 0$ and let $v \in C^2([0, \rho_{\max}])$ be strictly decreasing with $v(0) = v_{\max} > 0$, $v(\rho_{\max}) = 0$, and $f(\rho) = \rho\, v(\rho)$ strictly concave on $[0, \rho_{\max}]$. Let $\rho_0 \in (L^1 \cap \mathrm{BV})(\mathbb{R}; [0, \rho_{\max}])$ have compact support $[x_{\min}, x_{\max}]$ and total mass $L = \int_{\mathbb{R}} \rho_0(x)\,dx > 0$. For each integer $N \ge 1$, set $\ell_N = L / N$ and define $N + 1$ initial vehicle positions $x_0^{N,0} < x_1^{N,0} < \dots < x_N^{N,0}$ by $x_0^{N,0} = x_{\min}$, $x_N^{N,0} = x_{\max}$, and the cumulative-mass quantiles

$$
x_i^{N,0} = \inf\left\{ x \in \mathbb{R} : \int_{-\infty}^x \rho_0(y)\,dy \ge i\, \ell_N \right\} \qquad (1 \le i \le N - 1),
$$

so that $\int_{x_i^{N,0}}^{x_{i+1}^{N,0}} \rho_0(y)\,dy = \ell_N$ and $x_{i+1}^{N,0} - x_i^{N,0} \ge \ell_N / \rho_{\max}$ for every $0 \le i \le N - 1$. Let $\rho^N$ be the empirical density of the corresponding Follow-the-Leader solution. Then for every $T > 0$, as $N \to \infty$:

1. (**Strong $L^1$ convergence.**) The entire sequence $\rho^N$ converges in $L^1(\mathbb{R} \times (0, T))$ (and in $C^0([0, T]; (\mathcal{P}_1(\mathbb{R}), W_1))$ after mass normalization by $L$) to the unique Kružkov entropy solution $\rho$ of $\partial_t \rho + \partial_x f(\rho) = 0$ with initial datum $\rho_0$.
2. (**Kružkov entropy limit.**) Every $L^1_{\mathrm{loc}}$ cluster point extracted by Helly compactness satisfies the Kružkov entropy inequalities against all constant levels $k \in [0, \rho_{\max}]$, so Kružkov $L^1$ uniqueness forces convergence of the full sequence.

## Depends on

- [Discrete maximum principle and total-variation bound for the Follow-the-Leader model](ftl-discrete-maximum-principle-and-bv-bounds.md)
- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Proof depends on

- [Discrete maximum principle and total-variation bound for the Follow-the-Leader model](ftl-discrete-maximum-principle-and-bv-bounds.md)
- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)
- [Wasserstein distance of order $p$](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein.md)

## Sources

- [M. Di Francesco and M. D. Rosini, Rigorous derivation of nonlinear scalar conservation laws from follow-the-leader type models via many particle limit, *Arch. Ration. Mech. Anal.* 217 (2015), 831–871](https://doi.org/10.1007/s00205-015-0843-4), Theorem 1.
- [H. Holden and N. H. Risebro, Follow-the-Leader models can be viewed as a numerical approximation to the Lighthill–Whitham–Richards model for traffic flow, *Netw. Heterog. Media* 13 (2018), 409–421](https://doi.org/10.3934/nhm.2018018), Theorem 1.1.
