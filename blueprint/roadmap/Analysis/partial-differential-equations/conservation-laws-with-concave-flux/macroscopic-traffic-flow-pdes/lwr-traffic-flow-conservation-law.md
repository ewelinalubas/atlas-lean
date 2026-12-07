# Lighthill–Whitham–Richards traffic conservation law with concave fundamental diagram

The Lighthill–Whitham–Richards (LWR) model describes macroscopic vehicular traffic density $\rho(x, t) \in [0, \rho_{\max}]$ on a homogeneous road by a one-dimensional scalar conservation law with a concave flux–density fundamental diagram.

Let $\rho_{\max} > 0$ denote the maximal (jam) density and let $v : [0, \rho_{\max}] \to [0, v_{\max}]$ be a $C^2$ strictly decreasing equilibrium velocity function with $v(0) = v_{\max} > 0$ and $v(\rho_{\max}) = 0$. The **fundamental diagram** (macroscopic traffic flux) is defined by $f(\rho) = \rho\, v(\rho)$ on $[0, \rho_{\max}]$. Under the **strict concavity** assumption $f''(\rho) < 0$ for all $\rho \in [0, \rho_{\max}]$ (with $f(0) = f(\rho_{\max}) = 0$), there exists a unique critical density $\rho_c \in (0, \rho_{\max})$ where $f'(\rho_c) = 0$ and the road achieves its **capacity** $f_{\max} = f(\rho_c) > 0$.

Given $T > 0$ and initial density $\rho_0 \in L^\infty(\mathbb{R}; [0, \rho_{\max}])$, the **LWR traffic conservation law** is defined as the Cauchy problem

$$
\partial_t \rho + \partial_x f(\rho) = 0 \quad \text{in } \mathbb{R} \times (0, T), \qquad \rho(\cdot, 0) = \rho_0 \quad \text{on } \mathbb{R},
$$

interpreted in the Kružkov entropy sense. Densities $\rho \in [0, \rho_c)$ represent the **free-flow regime** where characteristic speeds $f'(\rho) > 0$ propagate downstream, whereas densities $\rho \in (\rho_c, \rho_{\max}]$ represent the **congested regime** where $f'(\rho) < 0$ propagates upstream despite nonnegative vehicle speed $v(\rho) \ge 0$. A canonical quadratic instance is the normalized Greenshields flux $f(\rho) = \rho(1 - \rho)$ on $[0, 1]$ with $\rho_c = 1/2$ and $f_{\max} = 1/4$ (see [Greenshields Flux](../../../../Physics/not-yet-classified/part-04/fundamental-diagram/greenshields-flux.md)).

## Depends on

- [Integral weak solution of a scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Proof depends on

- [Integral weak solution of a scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/weak-solution-of-scalar-conservation-law.md)
- [Kružkov entropy solution of a multidimensional scalar conservation law](../../riemann-problem-for-hyperbolic-systems/scalar-conservation-laws-and-entropy-solutions/kruzkov-entropy-solution.md)

## Sources

- [M. J. Lighthill and G. B. Whitham, On kinematic waves II. A theory of traffic flow on long crowded roads, *Proc. R. Soc. Lond. A* 229 (1955), 317–345](https://doi.org/10.1098/rspa.1955.0089), Section 1.
- [P. I. Richards, Shock waves on the highway, *Oper. Res.* 4 (1956), 42–51](https://doi.org/10.1287/opre.4.1.42), Section 1.
- [A. Bressan, S. Čanić, M. Garavello, M. Herty, and B. Piccoli, Flows on networks: recent results and perspectives, *EMS Surv. Math. Sci.* 1 (2014), 47–111](https://doi.org/10.4171/EMSS/2), Section 2.1.
