# Lax–Hopf variational formula and inf-morphism property for Moskowitz traffic counts

The Barron–Jensen / Frankowska viscosity solution of the Moskowitz Hamilton–Jacobi equation with initial, boundary, and internal trajectory constraints is given explicitly by the Lax–Hopf infimum over the Legendre–Fenchel transform of the fundamental diagram.

Let $f : [0, \rho_{\max}] \to [0, f_{\max}]$ be continuous and concave with $f(0) = f(\rho_{\max}) = 0$, free-flow slope $v_{\mathrm{free}} = f'_+(0) > 0$, and jam wave speed $-w_{\mathrm{jam}} = f'_-(\rho_{\max}) < 0$. Define its concave Legendre–Fenchel transform (maximal relative passing rate along a path of speed $u$) for $u \in [-w_{\mathrm{jam}}, v_{\mathrm{free}}]$ by

$$
\varphi^*(u) = \sup_{\rho \in [0, \rho_{\max}]} \bigl(f(\rho) - u\, \rho\bigr),
$$

with $\varphi^*(u) = +\infty$ outside $[-w_{\mathrm{jam}}, v_{\mathrm{free}}]$. Let $\mathcal{D} \subseteq \mathbb{R} \times [0, T]$ be a closed value-condition domain carrying a lower semicontinuous data function $c : \mathcal{D} \to \mathbb{R} \cup \{+\infty\}$ (combining initial counts, upstream/downstream boundary counts, and internal probe-vehicle counts). Define the **Lax–Hopf candidate**

$$
N_c(x, t) = \inf_{\substack{(y, s) \in \mathcal{D},\; s \le t \\ (x - y) \in [-w_{\mathrm{jam}}(t - s),\, v_{\mathrm{free}}(t - s)]}} \left(c(y, s) + (t - s)\, \varphi^*\!\left(\frac{x - y}{t - s}\right)\right),
$$

where the $s = t$ term evaluates to $c(x, t)$ if $y = x$ and $+\infty$ otherwise. Then:

1. (**Variational representation.**) Whenever $c$ satisfies the compatibility condition $N_c \le c$ on $\mathcal{D}$ (no over-constrained data), $N_c$ is the unique Barron–Jensen / Frankowska viscosity solution of $\partial_t N - f(-\partial_x N) = 0$ attaining $c$ on $\mathcal{D}$ (Aubin–Bayen–Saint-Pierre 2008; Claudel–Bayen 2010).
2. (**Inf-morphism property.**) If $c = \min_{j \in J} c_j$ is the pointwise minimum of finitely or arbitrarily many data blocks (for instance, initial, upstream, downstream, and moving-sensor blocks), then the exact solution decomposes without re-solving as

$$
N_c(x, t) = \inf_{j \in J} N_{c_j}(x, t) \qquad \text{for all } (x, t).
$$

## Depends on

- [Moskowitz cumulative-count Hamilton–Jacobi formulation of LWR traffic](moskowitz-cumulative-count-hamilton-jacobi-formulation.md)
- [The Hopf–Lax formula](../../viscosity-solutions-of-hamilton-jacobi-equations/hopf-lax-is-viscosity-solution.md)
- [Fenchel conjugate](../../../convex-analysis-and-variations/fenchel-moreau-theorem/fenchel-conj.md)

## Proof depends on

- [Moskowitz cumulative-count Hamilton–Jacobi formulation of LWR traffic](moskowitz-cumulative-count-hamilton-jacobi-formulation.md)
- [The Hopf–Lax formula](../../viscosity-solutions-of-hamilton-jacobi-equations/hopf-lax-is-viscosity-solution.md)
- [Fenchel conjugate](../../../convex-analysis-and-variations/fenchel-moreau-theorem/fenchel-conj.md)

## Sources

- [C. F. Daganzo, A variational formulation of kinematic waves: basic theory and complex boundary conditions, *Transp. Res. Part B* 39 (2005), 187–196](https://doi.org/10.1016/j.trb.2004.04.003), Sections 2–3.
- [J.-P. Aubin, A. M. Bayen, and P. Saint-Pierre, Dirichlet problems for some Hamilton–Jacobi equations with inequality constraints, *SIAM J. Control Optim.* 47 (2008), 2348–2380](https://doi.org/10.1137/060659569), Sections 3–4, Theorem 4.2.
- [C. G. Claudel and A. M. Bayen, Lax–Hopf based incorporation of internal boundary conditions into Hamilton–Jacobi equation. Part I: Theory, *IEEE Trans. Automat. Control* 55 (2010), 1142–1157](https://doi.org/10.1109/TAC.2010.2041976), Theorems 3.1 and 4.1.
