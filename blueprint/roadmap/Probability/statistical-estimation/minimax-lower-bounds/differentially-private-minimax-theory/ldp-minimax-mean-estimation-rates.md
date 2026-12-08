# Minimax rates for multidimensional mean estimation under local differential privacy

For $d$-dimensional mean estimation from $n$ i.i.d. observations in the $\ell_2$-ball of radius $R$ under $\varepsilon \in (0, 1]$, the locally differentially private minimax squared $\ell_2$ risk scales as $\Theta(R^2 \min(1, d / (n \varepsilon^2)))$ (and $\Theta(R^2 \min(d, d^2 / (n \varepsilon^2)))$ on $[-R, R]^d$), suffering a factor-$d/\varepsilon^2$ blowup over non-private estimation.

Let $d \ge 1$, $n \ge 1$, $R > 0$, and $\varepsilon \in (0, 1]$. Let $\mathcal{P}_{2}(R)$ denote the class of all probability distributions $P$ supported on the Euclidean ball $\{x \in \mathbb{R}^d : \|x\|_2 \le R\}$, and let $\mathcal{P}_{\infty}(R)$ denote the class of all distributions supported on $[-R, R]^d$, with target parameter $\theta(P) = \mathbb{E}_P[X] \in \mathbb{R}^d$ under squared Euclidean loss $\|\hat{\theta} - \theta(P)\|_2^2$.

There exist universal constants $0 < c \le C < \infty$ independent of $(d, n, R, \varepsilon)$ such that for all $\varepsilon \in (0, 1]$ and $n \ge 1$:

1. **$\ell_2$-ball domain ($\mathcal{P}_2(R)$, Corollary 4 at $p = 2$ and interactive Assouad):**

$$
c\, R^2 \min\!\left(1,\, \frac{d}{n \varepsilon^2}\right) \le \mathfrak{M}_n\bigl(\theta(\mathcal{P}_2(R)), \|\cdot\|_2^2; \varepsilon\bigr) \le C\, R^2 \min\!\left(1,\, \frac{d}{n \varepsilon^2}\right).
$$

2. **$\ell_\infty$-box domain ($\mathcal{P}_\infty(R)$):**

$$
c\, R^2 \min\!\left(d,\, \frac{d^2}{n \varepsilon^2}\right) \le \mathfrak{M}_n\bigl(\theta(\mathcal{P}_\infty(R)), \|\cdot\|_2^2; \varepsilon\bigr) \le C\, R^2 \min\!\left(d,\, \frac{d^2}{n \varepsilon^2}\right).
$$

3. **Non-interactive $\ell_p$-ball extension ($p \in [1, 2]$, Corollary 4):** for distributions supported on the $\ell_p$-ball $B_p(R)$, the non-interactive minimax risk is $\Theta(R^2 d / (n \varepsilon^2))$ in the large-sample regime $n \varepsilon^2 \gtrsim d^2$, matching (1) for $p = 2$ identically across all $(n, d)$.

The upper bounds are achieved by the non-interactive spherical $\ell_2$-ball and $\ell_\infty$-box randomizers of Duchi, Jordan, and Wainwright (2018, Section 4.2.3), while the lower bounds hold across all sequentially interactive $\varepsilon$-LDP channels on $\mathcal{P}_2(R)$ and $\mathcal{P}_\infty(R)$ via the private Assouad bound (Proposition 3).

## Depends on

- [Locally differentially private Fano minimax lower bound](private-fano-minimax-lower-bound.md)
- [Locally differentially private Assouad minimax lower bound](private-assouad-minimax-lower-bound.md)
- [Sequentially interactive local differential privacy channels and minimax risk](local-differential-privacy-and-interactive-channels.md)

## Proof depends on

- [Locally differentially private Fano minimax lower bound](private-fano-minimax-lower-bound.md)
- [Locally differentially private Assouad minimax lower bound](private-assouad-minimax-lower-bound.md)

## Sources

- J. C. Duchi, M. I. Jordan, and M. J. Wainwright, *Minimax optimal procedures for locally private estimation*, Journal of the American Statistical Association 113 (2018), 182–201, [DOI:10.1080/01621459.2017.1389735](https://doi.org/10.1080/01621459.2017.1389735), Section 4.2.1 (Corollary 4), Section 4.2.3, and Section 5.1 (Proposition 3).
