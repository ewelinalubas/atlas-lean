# Riemann solution for the concave LWR conservation law

For the LWR conservation law with strictly concave $C^2$ fundamental diagram $f$ on $[0, \rho_{\max}]$, every Riemann datum $(\rho_L, \rho_R) \in [0, \rho_{\max}]^2$ has a unique self-similar Kružkov entropy solution: a compressive shock when $\rho_L < \rho_R$ and a centered rarefaction fan when $\rho_L > \rho_R$.

Let $\rho_{\max} > 0$ and let $f \in C^2([0, \rho_{\max}])$ satisfy $f(0) = f(\rho_{\max}) = 0$ and $f''(\rho) < 0$ on $[0, \rho_{\max}]$. Consider the Riemann initial datum $\rho_0(x) = \rho_L$ for $x < 0$ and $\rho_0(x) = \rho_R$ for $x > 0$, with $\rho_L, \rho_R \in [0, \rho_{\max}]$. Then the unique Kružkov entropy solution $\rho \in L^\infty(\mathbb{R} \times (0, \infty); [0, \rho_{\max}])$ of $\partial_t \rho + \partial_x f(\rho) = 0$ is given explicitly by:

1. (**Constant state.**) If $\rho_L = \rho_R$, then $\rho(x, t) = \rho_L$ for all $(x, t) \in \mathbb{R} \times (0, \infty)$.
2. (**Shock wave.**) If $\rho_L < \rho_R$, then with Rankine–Hugoniot speed $s = (f(\rho_R) - f(\rho_L)) / (\rho_R - \rho_L)$, the solution is the single shock

$$
\rho(x, t) = \begin{cases} \rho_L, & x < s\, t, \\ \rho_R, & x > s\, t, \end{cases}
$$

which satisfies the strict Lax entropy inequality $f'(\rho_L) > s > f'(\rho_R)$ because $f'$ is strictly decreasing.
3. (**Centered rarefaction wave.**) If $\rho_L > \rho_R$, then $f'(\rho_L) < f'(\rho_R)$ and the strictly decreasing map $f' : [\rho_R, \rho_L] \to [f'(\rho_L), f'(\rho_R)]$ has a continuous inverse $(f')^{-1}$; the unique entropy solution is the continuous fan

$$
\rho(x, t) = \begin{cases} \rho_L, & x \le f'(\rho_L)\, t, \\ (f')^{-1}(x / t), & f'(\rho_L)\, t < x < f'(\rho_R)\, t, \\ \rho_R, & x \ge f'(\rho_R)\, t. \end{cases}
$$

In both cases $\rho(x, t)$ remains between $\min(\rho_L, \rho_R)$ and $\max(\rho_L, \rho_R)$ everywhere. Concavity reverses the jump ordering relative to strictly convex fluxes such as inviscid Burgers: lower density behind higher density forms a shock, while a dispersing queue ($\rho_L > \rho_R$) forms a rarefaction fan.

## Depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Rankine–Hugoniot jump condition across a smooth shock curve](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/rankine-hugoniot-jump-condition.md)
- [Lax entropy condition for scalar conservation laws](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/lax-entropy-condition-for-scalar-shocks.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)
- [Strict Lax ordering of the shock speed](../../../../Physics/not-yet-classified/part-08/shock-ordering/shock-speed-strict-between-of-strict-con.md)

## Proof depends on

- [Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram](lwr-traffic-flow-conservation-law.md)
- [Rankine–Hugoniot jump condition across a smooth shock curve](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/rankine-hugoniot-jump-condition.md)
- [Lax entropy condition for scalar conservation laws](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/lax-entropy-condition-for-scalar-shocks.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)
- [Strict Lax ordering of the shock speed](../../../../Physics/not-yet-classified/part-08/shock-ordering/shock-speed-strict-between-of-strict-con.md)

## Sources

- [P. I. Richards, Shock waves on the highway, *Oper. Res.* 4 (1956), 42–51](https://doi.org/10.1287/opre.4.1.42), Sections 2–3.
- [C. M. Dafermos, *Hyperbolic Conservation Laws in Continuum Physics*, 4th ed., Springer, 2016](https://doi.org/10.1007/978-3-662-49451-6), Chapter 6, Section 6.1.
- [L. C. Evans, *Partial Differential Equations*, 2nd ed., AMS, 2010](https://doi.org/10.1090/gsm/019), Section 3.4.4, pp. 152–157.
