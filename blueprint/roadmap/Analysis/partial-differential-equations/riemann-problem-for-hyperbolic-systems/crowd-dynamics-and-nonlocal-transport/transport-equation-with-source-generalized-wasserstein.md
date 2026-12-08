# Well-posedness of nonlocal transport equations with source in generalized Wasserstein space

A nonlocal continuity equation with a nonnegative absolutely continuous mass-creating source term $\partial_t \mu_t + \operatorname{div}(v[\mu_t]\, \mu_t) = h[\mu_t]$ is globally well-posed and continuously dependent on absolutely continuous initial data in the Piccoli–Rossi generalized Wasserstein distance $W_1^{a,b}$.

Let $d \ge 1$, $T > 0$, $a, b > 0$, let $\mathcal{M}_0$ denote the space of finite nonnegative Borel measures on $\mathbb{R}^d$ with compact support, and let $\mathcal{M}_0^{\mathrm{ac}} \subset \mathcal{M}_0$ denote the subspace of compactly supported nonnegative measures that are absolutely continuous with respect to Lebesgue measure, endowed with the generalized Wasserstein distance $W_1^{a,b}$ (where the 1-sum definition of Piccoli–Rossi 2014 and the $p$-norm definition at $p = 1$ coincide identically). Consider the **nonlocal transport equation with source** on $\mathbb{R}^d \times [0, T]$:

$$
\partial_t \mu_t + \operatorname{div}_x\bigl(v[\mu_t]\, \mu_t\bigr) = h[\mu_t], \qquad \mu_0 \in \mathcal{M}_0^{\mathrm{ac}}.
$$

Assume Hypotheses (H) of Piccoli–Rossi (2014, Introduction):

1. (**Velocity regularity.**) The map $\mu \mapsto v[\mu] \in C^1(\mathbb{R}^d; \mathbb{R}^d) \cap L^\infty(\mathbb{R}^d; \mathbb{R}^d)$ satisfies uniform spatial Lipschitz and sup bounds $\|v[\mu]\,(x) - v[\mu]\,(y)\|_2 \le L \|x - y\|_2$ and $\|v[\mu]\,(x)\|_2 \le M$ for all $\mu \in \mathcal{M}_0$ and $x, y \in \mathbb{R}^d$, together with global Lipschitz dependence $\|v[\mu] - v[\nu]\|_{C^0(\mathbb{R}^d)} \le N\, W_1^{a,b}(\mu, \nu)$ for all $\mu, \nu \in \mathcal{M}_0$.
2. (**Absolutely continuous nonnegative source regularity.**) The map $\mu \mapsto h[\mu] \in \mathcal{M}_0^{\mathrm{ac}}$ produces compactly supported absolutely continuous nonnegative measures with uniformly bounded total mass $h[\mu]\,(\mathbb{R}^d) \le P$, uniformly bounded support $\operatorname{supp}(h[\mu]) \subseteq B_R(0)$, and global $W_1^{a,b}$-Lipschitz continuity $W_1^{a,b}(h[\mu], h[\nu]) \le Q\, W_1^{a,b}(\mu, \nu)$ for all $\mu, \nu \in \mathcal{M}_0$.

Then for every $\mu_0 \in \mathcal{M}_0^{\mathrm{ac}}$, there exists a unique global measure-valued solution $\mu \in C^0([0, T]; (\mathcal{M}_0^{\mathrm{ac}}, W_1^{a,b}))$ constructed as the limit of a transport–source operator splitting scheme as $\Delta t \to 0^+$, and any two solutions $\mu_t, \nu_t$ starting from $\mu_0, \nu_0 \in \mathcal{M}_0^{\mathrm{ac}}$ satisfy an exponential Gronwall continuous-dependence bound in $W_1^{a,b}$ on $[0, T]$ (Piccoli–Rossi 2014, Section 4).

## Depends on

- [Metric completeness, triangle inequality, and flat-norm duality of W_p^{a,b}](metric-and-topological-properties-of-generalized-wasserstein.md)
- [Measure-valued continuity equation and pushforward along characteristic flows](measure-valued-continuity-equation-and-pushforward.md)
- [1-Wasserstein stability estimate for measure-valued transport equations](wasserstein-stability-of-transport-equations.md)

## Proof depends on

- [Metric completeness, triangle inequality, and flat-norm duality of W_p^{a,b}](metric-and-topological-properties-of-generalized-wasserstein.md)
- [Measure-valued continuity equation and pushforward along characteristic flows](measure-valued-continuity-equation-and-pushforward.md)
- [1-Wasserstein stability estimate for measure-valued transport equations](wasserstein-stability-of-transport-equations.md)

## Sources

- [B. Piccoli and F. Rossi, Generalized Wasserstein distance and its application to transport equations with source, *Arch. Ration. Mech. Anal.* 211 (2014), 335–358](https://doi.org/10.1007/s00205-013-0669-x), Introduction (Hypotheses (H)) and Section 4.
