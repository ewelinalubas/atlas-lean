# Stability of the semicircle self-consistent equation

An approximate Herglotz solution $u(z)$ of the semicircle quadratic equation $u(z)^2 + z u(z) + 1 = d(z)$ on $\mathbb{C}_+$ satisfies $|u(z) - m_{\mathrm{sc}}(z)| \lesssim \min(|d(z)| / \sqrt{\kappa + \eta}, \sqrt{|d(z)|})$, where $\kappa = ||E| - 2|$ measures distance to the spectral edges.

Let $m_{\mathrm{sc}}(z) = \frac{-z + \sqrt{z^2 - 4}}{2}$ denote the Stieltjes transform of the semicircle law on $\mathbb{C}_+$ (with the branch $\operatorname{Im} m_{\mathrm{sc}}(z) > 0$), satisfying $m_{\mathrm{sc}}(z)^2 + z m_{\mathrm{sc}}(z) + 1 = 0$. For $z = E + i\eta \in \mathbb{C}_+$, set $\kappa := \bigl||E| - 2\bigr|$ and define the semicircle stability factor $\alpha(z) := \sqrt{\kappa + \eta}$. Fix a bounded spectral domain $D = \{E + i\eta : |E| \le E_0,\; 0 < \eta \le \eta_0\}$ with $E_0 \ge 2$ and $\eta_0 \ge 10$.

1. **Pointwise branch-selection stability:** Suppose $u : \mathbb{C}_+ \to \mathbb{C}_+$ is continuous on the vertical segment $\{E + i\eta' : \eta \le \eta' \le \eta_0\}$ and satisfies $|u(z')^2 + z' u(z') + 1| \le \delta(z')$ along that segment, where $\delta(E + i\eta')$ is nonincreasing in $\eta'$ and satisfies $\delta(E + i\eta_0) \le \frac{1}{10}$. Then there exists a constant $C = C(E_0, \eta_0) > 0$ such that for all $z' = E + i\eta'$ on the segment,

    $$
    |u(z') - m_{\mathrm{sc}}(z')| \le C \min\!\left(\frac{\delta(z')}{\sqrt{\kappa + \eta'}},\; \sqrt{\delta(z')}\right).
    $$

2. **Exact averaged self-consistent identity:** Suppose $u_1, \dots, u_N \in \mathbb{C}_+$ satisfy $u_i^{-1} = -z - \sum_{j=1}^N s_{ij} u_j + r_i$ for a doubly stochastic matrix $S = (s_{ij})$ ($\sum_i s_{ij} = \sum_j s_{ij} = 1$). Setting $v_i := u_i - m_{\mathrm{sc}}(z)$ and writing $[w] := N^{-1}\sum_{i=1}^N w_i$, expanding $u_i^{-1} - m_{\mathrm{sc}}^{-1} = -v_i / m_{\mathrm{sc}}^2 + v_i^2 / m_{\mathrm{sc}}^3 - v_i^3 / (m_{\mathrm{sc}}^3 u_i)$ and averaging over $i$ yields the exact quadratic identity

    $$
    [v]^2 + m_{\mathrm{sc}}(z)^2\bigl(z + 2 m_{\mathrm{sc}}(z)\bigr) [v] = m_{\mathrm{sc}}(z)^3 [r] - \bigl[(v - [v])^2\bigr] + \left[\frac{v^3}{u}\right],
    $$

    where $|z + 2 m_{\mathrm{sc}}(z)| = \sqrt{|z^2 - 4|} \asymp \sqrt{\kappa + \eta}$ and $|m_{\mathrm{sc}}(z)| \asymp 1$ on $D$. In particular, when $\max_i |v_i| \le \frac{1}{2}|m_{\mathrm{sc}}(z)|$, the cubic term $[v^3 / u]$ is $O(\max_i |v_i|^3)$.

## Depends on

- [Stieltjes transform of a probability measure](../spectral-laws-and-dyson-bm/stieltjes-transform-and-inversion.md)
- [Wigner's semicircle law via the Stieltjes transform and Schur complement](../spectral-laws-and-dyson-bm/semicircle-law-via-stieltjes-transform.md)
- [Generalized Wigner matrices and stochastic domination](generalized-wigner-matrix-and-stochastic-domination.md)

## Proof depends on

- [Stieltjes transform of a probability measure](../spectral-laws-and-dyson-bm/stieltjes-transform-and-inversion.md)
- [Wigner's semicircle law via the Stieltjes transform and Schur complement](../spectral-laws-and-dyson-bm/semicircle-law-via-stieltjes-transform.md)
- [Generalized Wigner matrices and stochastic domination](generalized-wigner-matrix-and-stochastic-domination.md)

## Sources

- L. Erdős, A. Knowles, H.-T. Yau, and J. Yin, *The local semicircle law for a general class of random matrices*, Electron. J. Probab. 18 (2013), no. 59, 1–58, [DOI](https://doi.org/10.1214/EJP.v18-2473), Section 4, Lemma 4.5 and Section 5, Lemma 5.1.
- L. Erdős and H.-T. Yau, *A Dynamical Approach to Random Matrix Theory*, Courant Lecture Notes in Mathematics 28, American Mathematical Society (2017), [AMS](https://doi.org/10.1090/cln/028).
