# Exact hyperbolic-secant solution and half-time scaling of Oosawa–Asakura kinetics

For unseeded initial conditions ($P(0) = 0, M(0) = 0, m(0) = m_0 > 0$), the Oosawa–Asakura nucleated polymerization ODEs integrate in closed form to $m(t) = m_0 \operatorname{sech}^{2/n_c}(\omega t)$ with $\omega = \sqrt{n_c k_+ k_n m_0^{n_c}}$, yielding an exact half-time scaling $t_{1/2} \propto m_0^{-n_c/2}$ and quadratic early-time growth.

**Theorem (Oosawa–Kasai).** Let $n_c \ge 2$, $k_n > 0$, $k_+ > 0$, and $m_0 = m_{\mathrm{tot}} > 0$, and consider the unseeded initial-value problem for the Oosawa–Asakura ODEs $\dot P = k_n m^{n_c}$, $\dot m = -2 k_+ m P$ with $P(0) = 0$ and $m(0) = m_0$. Define the characteristic inverse timescale

$$
\omega = \sqrt{n_c k_+ k_n m_0^{n_c}} > 0.
$$

Then for all $t \ge 0$, the unique global solution is given explicitly by

$$
m(t) = m_0\, \operatorname{sech}^{2/n_c}(\omega t), \qquad M(t) = m_0\Bigl(1 - \operatorname{sech}^{2/n_c}(\omega t)\Bigr),
$$

$$
P(t) = \sqrt{\frac{k_n m_0^{n_c}}{k_+ n_c}}\, \tanh(\omega t).
$$

Consequently:

**1. (Exact half-time scaling.)** The unique time $t_{1/2} > 0$ at which $M(t_{1/2}) = m_0 / 2$ (equivalently $m(t_{1/2}) = m_0 / 2$) is

$$
t_{1/2} = \frac{\operatorname{arcosh}\bigl(2^{n_c / 2}\bigr)}{\sqrt{n_c k_+ k_n}}\, m_0^{-n_c / 2}.
$$

**2. (Quadratic early-time lag growth.)** As $t \downarrow 0$, the polymerized mass satisfies $M(t) = k_+ k_n m_0^{n_c + 1} t^2 + O(t^4)$.

## Depends on

- [Oosawa–Asakura nucleated polymerization moment ODEs](oosawa-asakura-nucleated-polymerization-odes.md)

## Proof depends on

- [Oosawa–Asakura nucleated polymerization moment ODEs](oosawa-asakura-nucleated-polymerization-odes.md)

## Sources

- F. Oosawa and M. Kasai, "A theory of linear and helical aggregations of macromolecules", *Journal of Molecular Biology* 4 (1962), 10–21, Section 4, Eqs. (32)–(35), [doi:10.1016/S0022-2836(62)80112-0](https://doi.org/10.1016/S0022-2836(62)80112-0).
- S. I. A. Cohen, M. Vendruscolo, M. E. Welland, C. M. Dobson, E. M. Terentjev, and T. P. J. Knowles, "Nucleated polymerization with secondary pathways. I. Time evolution of the principal moments", *The Journal of Chemical Physics* 135 (2011), 065105, Section III, [doi:10.1063/1.3608916](https://doi.org/10.1063/1.3608916).
