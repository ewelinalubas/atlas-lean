# Global well-posedness and maximum principle for 1D anisotropic nonlocal conservation laws

For a one-dimensional nonlocal traffic conservation law with a nonincreasing forward-looking kernel $\eta$ supported on $[0, \delta]$ and a nonincreasing nonnegative velocity $V$, bounded nonnegative BV initial data generate a unique global weak entropy solution preserving $0 \le \rho \le \rho_{\max}$ with $L^1$ Lipschitz dependence on initial data.

Let $\delta > 0$, $\rho_{\max} > 0$, let $V \in C^2([0, \rho_{\max}]; [0, \infty))$ be nonincreasing with $V(\rho_{\max}) = 0$, and let $\eta \in (C^1 \cap W^{1,\infty})([0, \delta]; [0, \infty))$ be nonincreasing on $[0, \delta]$ with $\int_0^\delta \eta(s)\,ds = 1$ (an **anisotropic look-ahead kernel** weighting downstream density via $(\rho * \eta)(x, t) = \int_x^{x+\delta} \rho(y, t)\, \eta(y - x)\,dy$).

Then for every initial datum $\rho_0 \in (L^1 \cap \mathrm{BV})(\mathbb{R}; [0, \rho_{\max}])$ and every $T > 0$ (Blandin–Goatin 2016, Theorem 2.2; Chiarello–Goatin 2018, Theorem 2.2):

1. (**Global existence and uniqueness.**) There exists a unique global weak solution $\rho \in C^0([0, T]; L^1(\mathbb{R})) \cap L^\infty((0, T); \mathrm{BV}(\mathbb{R}))$ of $\partial_t \rho + \partial_x\bigl(\rho\, V(\rho * \eta)\bigr) = 0$ satisfying the Kružkov entropy inequalities with the nonlocal velocity frozen.
2. (**Maximum principle.**) The solution preserves the physical density bounds $0 \le \rho(x, t) \le \rho_{\max}$ for a.e. $(x, t) \in \mathbb{R} \times [0, T]$.
3. (**$L^1$ Lipschitz stability.**) Any two solutions $\rho, \tilde{\rho}$ with initial data $\rho_0, \tilde{\rho}_0 \in (L^1 \cap \mathrm{BV})(\mathbb{R}; [0, \rho_{\max}])$ satisfy

$$
\|\rho(\cdot, t) - \tilde{\rho}(\cdot, t)\|_{L^1(\mathbb{R})} \le C\, \|\rho_0 - \tilde{\rho}_0\|_{L^1(\mathbb{R})} \qquad \text{for all } t \in [0, T],
$$

where the stability constant $C$ depends on $T$, $V$, $\eta$, and the uniform $L^\infty$ and $\mathrm{BV}$ bounds of the initial data.

## Depends on

- [Nonlocal scalar conservation law with convolution-dependent velocity](nonlocal-scalar-conservation-law.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Proof depends on

- [Nonlocal scalar conservation law with convolution-dependent velocity](nonlocal-scalar-conservation-law.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Sources

- [S. Blandin and P. Goatin, Well-posedness of a conservation law with non-local flux arising in traffic flow modeling, *Numer. Math.* 132 (2016), 217–241](https://doi.org/10.1007/s00211-015-0717-6), Theorem 2.2.
- [F. A. Chiarello and P. Goatin, Global entropy weak solutions for general non-local traffic flow models with anisotropic kernel, *ESAIM Math. Model. Numer. Anal.* 52 (2018), 163–180](https://doi.org/10.1051/m2an/2017066), Theorem 2.2.
- [A. Keimer and L. Pflug, Existence, uniqueness and regularity results on nonlocal balance laws, *J. Differential Equations* 263 (2017), 4023–4069](https://doi.org/10.1016/j.jde.2017.05.015), Theorems 2.20 and 3.2.
