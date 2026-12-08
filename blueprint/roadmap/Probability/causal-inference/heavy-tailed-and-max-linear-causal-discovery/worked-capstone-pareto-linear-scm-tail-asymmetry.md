# Worked capstone: exact causal tail coefficient asymmetry for the bivariate Pareto linear SCM

In the bivariate Pareto linear SCM $Y = \beta X + \varepsilon_Y$ ($\beta > 0$) with independent $\mathrm{Pareto}(\alpha)$ noise ($\alpha > 0$), the causal tail coefficients satisfy $\Gamma_{X \to Y} = 1$ and $\Gamma_{Y \to X} = (\beta^\alpha + 1/2) / (\beta^\alpha + 1) < 1$, uniquely identifying $X \to Y$ within this class.

Let $\alpha > 0$ and $\beta > 0$. Let $X$ and $\varepsilon_Y$ be independent real random variables following the standard $\mathrm{Pareto}(\alpha)$ law on $[1, \infty)$, with cumulative distribution function $F_X(t) = 1 - t^{-\alpha}$ and tail probability $\mathbb{P}(X > t) = \mathbb{P}(\varepsilon_Y > t) = t^{-\alpha}$ for every $t \ge 1$ (and $0$ for $t < 1$). Define

$$
Y = \beta X + \varepsilon_Y,
$$

whose cumulative distribution function $F_Y$ is continuous and strictly increasing on $[\beta + 1, \infty)$. Then:

1. **Forward direction ($X \to Y$):**

$$
\Gamma_{X \to Y} = \lim_{u \to 1^-} \mathbb{E}\bigl[F_Y(Y) \mid F_X(X) > u\bigr] = 1.
$$

2. **Reverse direction ($Y \to X$):**

$$
\Gamma_{Y \to X} = \lim_{u \to 1^-} \mathbb{E}\bigl[F_X(X) \mid F_Y(Y) > u\bigr] = \frac{\beta^\alpha + \tfrac{1}{2}}{\beta^\alpha + 1} = 1 - \frac{1}{2(\beta^\alpha + 1)} < 1.
$$

In particular, for $\beta = 1$ and any $\alpha > 0$, $\Gamma_{X \to Y} = 1$ whereas $\Gamma_{Y \to X} = 3/4$, and for every $\beta > 0$ and $\alpha > 0$ the strict inequality $\Gamma_{X \to Y} > \Gamma_{Y \to X}$ uniquely identifies the causal direction $X \to Y$ within the class of bivariate heavy-tailed linear SCMs of the theorem.

### Worked proof

**Step 1 (Forward coefficient $\Gamma_{X \to Y} = 1$).** For $u \in (0, 1)$, the event $\{F_X(X) > u\}$ equals $\{X > t_u\}$ with $t_u = (1 - u)^{-1/\alpha} \to \infty$ as $u \to 1^-$. Because $\varepsilon_Y \ge 1$ almost surely and $\beta > 0$, the event $\{X > t_u\}$ implies $Y = \beta X + \varepsilon_Y > \beta t_u + 1$, and monotonicity of $F_Y$ gives

$$
F_Y(\beta t_u + 1) \le \mathbb{E}\bigl[F_Y(Y) \mid F_X(X) > u\bigr] \le 1.
$$

Since $\beta t_u + 1 \to \infty$ and $\lim_{y \to \infty} F_Y(y) = 1$, taking $u \to 1^-$ yields $\Gamma_{X \to Y} = 1$.

**Step 2 (Exact tail asymptotics of $Y$ via the single-big-jump principle).** Because $X$ and $\varepsilon_Y$ are independent $\mathrm{Pareto}(\alpha)$ variables with common regularly varying tail $t^{-\alpha}$, the single-big-jump principle yields

$$
\lim_{y \to \infty} y^\alpha\, \mathbb{P}(Y > y) = \beta^\alpha + 1.
$$

**Step 3 (Reverse coefficient $\Gamma_{Y \to X}$).** Let $y_u = F_Y^{-1}(u) \to \infty$ as $u \to 1^-$, so $\{F_Y(Y) > u\} = \{Y > y_u\}$ up to a null set. Fix any cutoff $M > 1$ and consider $y > \beta M + 1$. Partition $\{Y > y\}$ into three disjoint events:

- $E_1(y) = \{\beta X > y - 1\}$ (automatically contained in $\{Y > y\}$ since $\varepsilon_Y \ge 1$ a.s.);
- $E_2(y, M) = \{X \le M,\; \beta X + \varepsilon_Y > y\}$;
- $E_3(y, M) = \{M < X \le (y - 1)/\beta,\; \beta X + \varepsilon_Y > y\}$.

On $E_1(y)$, $X > (y - 1)/\beta$ implies $1 - ((y - 1)/\beta)^{-\alpha} \le F_X(X) \le 1$, while $y^\alpha\, \mathbb{P}(E_1(y)) = y^\alpha ((y - 1)/\beta)^{-\alpha} \to \beta^\alpha$. Hence

$$
\lim_{y \to \infty} y^\alpha\, \mathbb{E}\bigl[F_X(X)\, \mathbf{1}_{E_1(y)}\bigr] = \beta^\alpha.
$$

On $E_2(y, M)$, independence of $X$ and $\varepsilon_Y$ gives, for every $x \in [1, M]$, $y^\alpha\, \mathbb{P}(\varepsilon_Y > y - \beta x) = (1 - \beta x / y)^{-\alpha} \to 1$ uniformly on $[1, M]$. By uniform convergence and $F_X(X) \sim \mathrm{Uniform}(0, 1)$,

$$
\lim_{y \to \infty} y^\alpha\, \mathbb{E}\bigl[F_X(X)\, \mathbf{1}_{E_2(y, M)}\bigr] = \int_1^M F_X(x)\, dF_X(x) = \frac{1}{2} F_X(M)^2,
$$

and simultaneously $\lim_{y \to \infty} y^\alpha\, \mathbb{P}(E_2(y, M)) = F_X(M)$. Because $\mathbb{P}(E_3(y, M)) = \mathbb{P}(Y > y) - \mathbb{P}(E_1(y)) - \mathbb{P}(E_2(y, M))$ and $0 \le F_X(X) \le 1$, the remainder obeys

$$
0 \le \limsup_{y \to \infty} y^\alpha\, \mathbb{E}\bigl[F_X(X)\, \mathbf{1}_{E_3(y, M)}\bigr] \le \lim_{y \to \infty} y^\alpha\, \mathbb{P}(E_3(y, M)) = (\beta^\alpha + 1) - \beta^\alpha - F_X(M) = M^{-\alpha}.
$$

Summing the three pieces and letting $M \to \infty$ (so $F_X(M) \to 1$ and $M^{-\alpha} \to 0$) yields $\lim_{y \to \infty} y^\alpha\, \mathbb{E}[F_X(X)\, \mathbf{1}_{\{Y > y\}}] = \beta^\alpha + \tfrac{1}{2}$. Dividing by $\lim_{y \to \infty} y^\alpha\, \mathbb{P}(Y > y) = \beta^\alpha + 1 > 0$ gives

$$
\Gamma_{Y \to X} = \frac{\beta^\alpha + \tfrac{1}{2}}{\beta^\alpha + 1} < 1.
$$

## Depends on

- [Causal tail coefficient and its rank-based estimator](causal-tail-coefficient.md)
- [Exact causal tail coefficient asymmetry in heavy-tailed linear SCMs](heavy-tailed-linear-scm-causal-tail-asymmetry.md)
- [Breiman's lemma and the single-big-jump principle for regularly varying sums](../../infinite-divisibility-regular-variation/multivariate-regular-variation-extremal-graphs/breiman-lemma-and-single-big-jump.md)

## Proof depends on

- [Causal tail coefficient and its rank-based estimator](causal-tail-coefficient.md)
- [Breiman's lemma and the single-big-jump principle for regularly varying sums](../../infinite-divisibility-regular-variation/multivariate-regular-variation-extremal-graphs/breiman-lemma-and-single-big-jump.md)
- [Probability integral transform](../../distributions/distribution-functions/copulas/map-cdf-eq-uniform.md)
- [Independence of sigma-fields](../../foundations/independent-events-and-random-variables/independence/independence-sigma-fields.md)

## Sources

- N. Gnecco, N. Meinshausen, J. Peters, and S. Engelke, *Causal discovery in heavy-tailed models*, Annals of Statistics 49 (2021), 1755–1778, [DOI:10.1214/20-AOS2021](https://doi.org/10.1214/20-AOS2021), Section 2.2 (Lemma 1, Eq. 6, and Theorem 1).
