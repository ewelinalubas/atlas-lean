# Nonlocal-to-local singular limit: failure for symmetric kernels and convergence for convex anisotropic kernels

As the sensing radius $\varepsilon \to 0^+$ in a 1D nonlocal conservation law $\partial_t \rho_\varepsilon + \partial_x(\rho_\varepsilon V(\rho_\varepsilon * \eta_\varepsilon)) = 0$, convergence to the local Kružkov entropy solution fails in general for symmetric kernels due to total-variation blowup, but holds for exponential and convex nonincreasing look-ahead kernels.

Let $\eta_\varepsilon(s) = \varepsilon^{-1} \eta(s / \varepsilon)$ ($\varepsilon > 0$) be a rescaled probability kernel and let $\rho_\varepsilon$ be the unique global solution of $\partial_t \rho_\varepsilon + \partial_x\bigl(\rho_\varepsilon\, V(\rho_\varepsilon * \eta_\varepsilon)\bigr) = 0$ (well-posed for smooth symmetric kernels by Aggarwal–Colombo–Goatin 2015 / Keimer–Pflug 2017 and for anisotropic kernels by Blandin–Goatin 2016) with initial datum $\rho_0 \in (L^1 \cap \mathrm{BV})(\mathbb{R}; [0, \rho_{\max}])$ and smooth strictly decreasing $V$ such that $f(\rho) = \rho V(\rho)$ is strictly concave.

1. (**Counterexample for symmetric kernels (Colombo–Crippa–Spinolo 2019).**) For smooth even (symmetric) nonnegative kernels $\eta$ and smooth compactly supported initial data $\rho_0$, the family $\{\rho_\varepsilon\}_{\varepsilon > 0}$ can lose uniform total-variation bounds as $\varepsilon \to 0^+$ and fail to converge to the local Kružkov entropy solution of $\partial_t \rho + \partial_x f(\rho) = 0$ (Colombo–Crippa–Spinolo 2019, Theorem 1.1).
2. (**Convergence for exponential look-ahead kernels (Bressan–Shen 2020; Coclite–Coron–De Nitti–Keimer–Pflug 2023).**) For the downstream-looking exponential kernel $\eta_\varepsilon(s) = \varepsilon^{-1} e^{-s/\varepsilon} \mathbf{1}_{[0, \infty)}(s)$ and initial data $\rho_0 \in \mathrm{BV}(\mathbb{R})$ bounded strictly away from zero ($\rho_0(x) \ge \delta_0 > 0$, Bressan–Shen 2020, Theorem 1; extended to general nonnegative $L^\infty$ data without positivity floor in Coclite et al. 2023), $\rho_\varepsilon$ converges strongly in $L^1_{\mathrm{loc}}(\mathbb{R} \times [0, T])$ as $\varepsilon \to 0^+$ to the unique Kružkov entropy solution of $\partial_t \rho + \partial_x(\rho V(\rho)) = 0$.
3. (**Convex nonincreasing look-ahead kernels (Colombo–Crippa–Marconi–Spinolo 2023).**) The same strong $L^1_{\mathrm{loc}}$ convergence to the unique Kružkov entropy solution extends to general nonincreasing convex look-ahead kernels supported on $[0, \infty)$ under bounded nonnegative BV initial data.

## Depends on

- [Nonlocal scalar conservation law with convolution-dependent velocity](nonlocal-scalar-conservation-law.md)
- [Global well-posedness and maximum principle for 1D anisotropic nonlocal conservation laws](well-posedness-of-nonlocal-conservation-laws.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Proof depends on

- [Nonlocal scalar conservation law with convolution-dependent velocity](nonlocal-scalar-conservation-law.md)
- [Global well-posedness and maximum principle for 1D anisotropic nonlocal conservation laws](well-posedness-of-nonlocal-conservation-laws.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Sources

- [A. Aggarwal, R. M. Colombo, and P. Goatin, Nonlocal systems of conservation laws in several space dimensions, *SIAM J. Numer. Anal.* 53 (2015), 963–983](https://doi.org/10.1137/140975255), Section 2.
- [S. Blandin and P. Goatin, Well-posedness of a conservation law with non-local flux arising in traffic flow modeling, *Numer. Math.* 132 (2016), 217–241](https://doi.org/10.1007/s00211-015-0717-6), Theorem 2.2.
- [A. Keimer and L. Pflug, Existence, uniqueness and regularity results on nonlocal balance laws, *J. Differential Equations* 263 (2017), 4023–4069](https://doi.org/10.1016/j.jde.2017.05.015), Theorem 2.20.
- [M. Colombo, G. Crippa, and L. V. Spinolo, On the singular local limit for conservation laws with nonlocal fluxes, *Arch. Ration. Mech. Anal.* 233 (2019), 1131–1167](https://doi.org/10.1007/s00205-019-01375-8), Section 1, Theorem 1.1.
- [A. Bressan and W. Shen, On traffic flow with nonlocal flux: a relaxation representation, *Arch. Ration. Mech. Anal.* 237 (2020), 1213–1236](https://doi.org/10.1007/s00205-020-01529-z), Theorem 1.
- [G. M. Coclite, J.-M. Coron, N. De Nitti, A. Keimer, and L. Pflug, A general result on the approximation of local conservation laws by nonlocal conservation laws: the singular limit problem for exponential kernels, *Ann. Inst. H. Poincaré C Anal. Non Linéaire* 40 (2023), 1205–1223](https://doi.org/10.4171/AIHPC/58), Theorem 1.2.
- [M. Colombo, G. Crippa, E. Marconi, and L. V. Spinolo, Nonlocal traffic models with general kernels: singular limit, entropy admissibility, and convergence rate, *Arch. Ration. Mech. Anal.* 247 (2023), Article 18](https://doi.org/10.1007/s00205-023-01845-0), Theorem 1.1.
