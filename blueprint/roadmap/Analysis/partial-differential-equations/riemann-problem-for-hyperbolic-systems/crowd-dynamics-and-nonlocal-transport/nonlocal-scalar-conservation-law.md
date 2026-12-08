# Nonlocal scalar conservation law with convolution-dependent velocity

A nonlocal scalar conservation law replaces pointwise flux dependence by a velocity evaluated on a spatial convolution $\rho * \eta$, modeling agents whose speed depends on average density observed across a finite sensing neighborhood.

Let $d \ge 1$, $T > 0$, let $\eta \in (L^1 \cap \mathrm{BV} \cap L^\infty)(\mathbb{R}^d; [0, \infty))$ be a nonnegative **sensing kernel** normalized by $\int_{\mathbb{R}^d} \eta(y)\,dy = 1$ (for instance, a $C^1 \cap W^{1,1}$ radial kernel in $d \ge 1$ or a compactly supported nonincreasing look-ahead kernel on $[0, \delta]$ in $d = 1$), and let $V \in C^2(\mathbb{R}; \mathbb{R}^d)$ be a macroscopic velocity map. Given initial density $\rho_0 \in (L^1 \cap L^\infty)(\mathbb{R}^d; [0, \infty))$, the **nonlocal scalar conservation law** is defined as the Cauchy problem

$$
\partial_t \rho + \operatorname{div}_x\Bigl(\rho\, V\bigl(\rho * \eta\bigr)\Bigr) = 0 \quad \text{in } \mathbb{R}^d \times (0, T), \qquad \rho(\cdot, 0) = \rho_0 \quad \text{on } \mathbb{R}^d,
$$

where $(\rho * \eta)(x, t) = \int_{\mathbb{R}^d} \rho(y, t)\, \eta(x - y)\,dy$ (or $\int_x^{x+\delta} \rho(y, t)\, \eta(y - x)\,dy$ in 1D look-ahead convention). A function $\rho \in C^0([0, T]; L^1(\mathbb{R}^d)) \cap L^\infty(\mathbb{R}^d \times (0, T))$ is defined to be a **weak solution** if for every $\varphi \in C_c^\infty(\mathbb{R}^d \times [0, T))$,

$$
\int_0^T \int_{\mathbb{R}^d} \Bigl(\rho\, \partial_t \varphi + \rho\, V(\rho * \eta) \cdot \nabla_x \varphi\Bigr)\,dx\,dt + \int_{\mathbb{R}^d} \rho_0(x)\, \varphi(x, 0)\,dx = 0.
$$

Under $W^{1,\infty}$ regularity of $\eta$ and $V$ (Aggarwal–Colombo–Goatin 2015; Keimer–Pflug 2017, Theorem 2.20), weak solutions coincide with unique characteristic pushforward solutions without an additional entropy selection condition.

## Depends on

- [Integral weak solution of a scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)

## Proof depends on

- [Integral weak solution of a scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)

## Sources

- [A. Aggarwal, R. M. Colombo, and P. Goatin, Nonlocal systems of conservation laws in several space dimensions, *SIAM J. Numer. Anal.* 53 (2015), 963–983](https://doi.org/10.1137/140975255), Section 2, Definition 2.1.
- [S. Blandin and P. Goatin, Well-posedness of a conservation law with non-local flux arising in traffic flow modeling, *Numer. Math.* 132 (2016), 217–241](https://doi.org/10.1007/s00211-015-0717-6), Section 2, Definition 2.1.
- [A. Keimer and L. Pflug, Existence, uniqueness and regularity results on nonlocal balance laws, *J. Differential Equations* 263 (2017), 4023–4069](https://doi.org/10.1016/j.jde.2017.05.015), Section 2, Theorem 2.20.
