# Uniform second-moment bound for dyadic squared increments

Let $M$ be a real martingale with continuous paths for a filtration satisfying the usual conditions. Suppose $M_0=0$ almost surely and, outside a single null set, $|M_t|\le K$ for every $t\ge0$, where $K>0$. For an integer $n\ge0$ and $T\ge0$, define

$$
Q_T^n=\sum_{j\ge0}\bigl(M_{T\wedge(j+1)2^{-n}}-M_{T\wedge j2^{-n}}\bigr)^2.
$$

The sum has only finitely many nonzero terms. If $T$ is not already a grid point, the last interval ends at $T$. Then

$$\mathbb E[(Q_T^n)^2]\le48K^4.$$

## Expansion

Proof prerequisites:

- [Orthogonality of martingale increments](../../square-integrable-martingales/integral-sub-mul-eq-zero.md)

## Sources

- Dexter Chua, *Part III — Stochastic Calculus and Applications*, [§2.4, Quadratic variation](https://dec41.user.srcf.net/h/III_L/stochastic_calculus_and_applications/2_4), proof of the bounded-martingale case, second-moment estimate. Its calculation applies to the grid with the last point truncated to $T$ as above.
