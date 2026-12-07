# Homogenization of coupled Dyson Brownian motion

At short times $t_1 = N^{-1+\omega}$, the difference $w_i(t_1) = \lambda_i(t_1) - \mu_i(t_1)$ between two coupled Dyson Brownian motions is well-approximated by an explicit continuum Poisson-type integral operator applied to the initial difference, yielding fixed-energy bulk relaxation without energy averaging.

Fix $\beta \ge 1$, a bulk index $i_0 \in [\kappa N, (1 - \kappa) N]$ with $\kappa \in (0, 1/2)$, and an initial configuration $\lambda(0)$ together with an equilibrium (GOE/GUE/Gaussian $\beta$-ensemble) initial configuration $\mu(0)$, coupled via the same driving Brownian motions in Dyson Brownian motion. Suppose that $\lambda(t)$ and $\mu(t)$ satisfy optimal bulk rigidity on $[0, t_1]$ where $t_1 = N^{-1+\omega}$ with $0 < \omega < c_0$ small. Define the explicit semicircular continuum homogenization kernel $p_t : (-2, 2) \times (-2, 2) \to (0, \infty)$ by

$$
p_t(x, y) := \frac{1}{\pi \rho_{\mathrm{sc}}(x)} \operatorname{Im} \frac{1}{\bigl(x - y - i \pi \rho_{\mathrm{sc}}(x)\, t\bigr)} = \frac{t}{(x - y)^2 + (\pi \rho_{\mathrm{sc}}(x)\, t)^2}
$$

(replacing $p_t$ by the global semicircular boundary-corrected kernel of Bourgade–Erdős–Yau–Yin, equation (3.15), changes $\zeta_{i_0}(t_1)$ in the bulk by $O(N^{-1 - \mathfrak{c}})$). Then there exists $\mathfrak{c} > 0$ depending on $\omega$ and $\kappa$ such that with overwhelming probability, for all indices $i$ with $|i - i_0| \le N^{\omega/2}$,

$$
\bigl|\lambda_i(t_1) - \mu_i(t_1) - \zeta_{i_0}(t_1)\bigr| \le N^{-1 - \mathfrak{c}},
$$

where

$$
\zeta_{i_0}(t_1) := \frac{1}{N} \sum_{j=1}^N p_{t_1}(\gamma_{i_0}, \gamma_j) \bigl(\lambda_j(0) - \mu_j(0)\bigr)
$$

is a random shift measurable with respect to the initial data $(\lambda(0), \mu(0))$ and independent of the fine index $i$ near $i_0$. When the initial spectral shift at $E = \gamma_{i_0}$ is matched (so $\zeta_{i_0}(t_1) = o(N^{-1})$), the local point process of $\lambda(t_1)$ around $E$ converges at fixed energy $E$ to the universal $\mathrm{sine}_\beta$ process.

## Depends on

- [Classical semicircle eigenvalue locations](../local-laws-and-rigidity/classical-semicircle-eigenvalue-quantiles.md)
- [Dyson Brownian motion coupling and discrete parabolic Hölder regularity](dyson-bm-coupling-and-parabolic-holder-regularity.md)

## Proof depends on

- [Optimal eigenvalue rigidity for generalized Wigner matrices](../local-laws-and-rigidity/optimal-eigenvalue-rigidity-wigner.md)
- [Dyson Brownian motion coupling and discrete parabolic Hölder regularity](dyson-bm-coupling-and-parabolic-holder-regularity.md)
- [Hydrodynamic limit of Dyson Brownian motion](../spectral-laws-and-dyson-bm/dyson-hydrodynamic-limit-and-free-convolution.md)

## Expansion

Decompose the homogenization theorem into four self-contained modules following Bourgade–Erdős–Yau–Yin (2016) and Landon–Sosoe–Yau (2019):

1. **Short-range cutoff approximation:** replace the singular all-to-all kernel $B_{ij}(t)$ with a short-range kernel restricted to $|i - j| \le \ell$ ($N t_1 \ll \ell \ll N$) and bound the truncation error via finite speed of propagation and rigidity.
2. **Parabolic energy and Nash / Hölder regularity:** prove $L^1 \to L^\infty$ ultracontractivity and Hölder regularity for the discrete short-range propagator $\mathcal{U}(s, t)$.
3. **Continuum homogenization via Stieltjes / Helffer–Sjöstrand:** compare the discrete evolution $\mathcal{U}(0, t_1)$ against the continuum semicircular Poisson kernel $p_{t_1}(\gamma_i, \gamma_j)$ by testing against macroscopic observables and using the discrete-to-continuum error estimate.
4. **Removal of the random shift $\zeta_{i_0}(t_1)$:** shift the initial spectral parameter or apply a fixed-energy matching argument so that $\lambda(t_1)$ and $\mu(t_1)$ coincide within $o(N^{-1})$ around a fixed energy $E$.

## Sources

- P. Bourgade, L. Erdős, H.-T. Yau, and J. Yin, *Fixed energy universality for generalized Wigner matrices*, Comm. Pure Appl. Math. 69 (2016), no. 10, 1815–1881, [DOI](https://doi.org/10.1002/cpa.21624), Section 3, Theorem 3.1 and equation (3.15).
- B. Landon, P. Sosoe, and H.-T. Yau, *Fixed energy universality of Dyson Brownian motion*, Adv. Math. 346 (2019), 1137–1332, [DOI](https://doi.org/10.1016/j.aim.2019.02.010), Section 2, Theorem 2.2 and Section 4.
