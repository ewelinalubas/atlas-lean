# Dobrushin 1-Wasserstein stability theorem for Vlasov-type kinetic equations

For Vlasov-type kinetic equations with locally Lipschitz nonlocal interaction force fields, any two compactly supported measure-valued solutions satisfy an exponential 1-Wasserstein stability bound $W_1(\mu_t, \nu_t) \le e^{C t} W_1(\mu_0, \nu_0)$, yielding uniqueness and continuous dependence on initial measures.

Let $d \ge 1$, $T > 0$, and consider a Vlasov-type nonlocal continuity equation $\partial_t \mu_t + \operatorname{div}_z\bigl(F[\mu_t]\,(z)\, \mu_t\bigr) = 0$ on phase space $\mathbb{R}^m$ (with $z = (x, v) \in \mathbb{R}^{2d}$ and $F[\mu]\,(x, v) = (v, \mathcal{H}[\mu]\,(x, v))$ for Cucker–Smale, or $z = x \in \mathbb{R}^d$ for first-order alignment). Suppose that for every compact ball $B_R \subset \mathbb{R}^m$ there exists a constant $L_R > 0$ such that for all measures $\mu, \nu \in \mathcal{P}_1(\mathbb{R}^m)$ supported in $B_R$ and all $z_1, z_2 \in B_R$:

$$
\|F[\mu]\,(z_1) - F[\mu]\,(z_2)\|_2 \le L_R \|z_1 - z_2\|_2, \qquad \sup_{z \in B_R} \|F[\mu]\,(z) - F[\nu]\,(z)\|_2 \le L_R\, W_1(\mu, \nu).
$$

Let $\mu_t, \nu_t \in C^0([0, T]; \mathcal{P}_1(\mathbb{R}^m))$ be two measure-valued solutions whose supports remain inside a common ball $B_{R_T}$ for all $t \in [0, T]$. Then **Dobrushin's stability estimate** holds for all $t \in [0, T]$:

$$
W_1(\mu_t, \nu_t) \le e^{2 L_{R_T} t}\, W_1(\mu_0, \nu_0).
$$

In particular, compactly supported measure-valued solutions are unique. The proof pushes forward an optimal $W_1$-coupling $\pi_0$ of $(\mu_0, \nu_0)$ along the respective characteristic flows $(\Phi_t^\mu, \Phi_t^\nu)$, bounds the phase-space separation by integrating $\|F[\mu_s]\,(\Phi_s^\mu(z_1)) - F[\nu_s]\,(\Phi_s^\nu(z_2))\|_2$, and closes via Gronwall's inequality.

## Depends on

- [Kinetic Vlasov-type Cucker–Smale alignment equation](kinetic-vlasov-cucker-smale-alignment-equation.md)
- [Triangle inequality for the Wasserstein distance](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein-triangle.md)
- [Kantorovich–Rubinstein formula](../../../../MeasureTheory/optimal-transport/wasserstein-distances/kantorovich-rubinstein-formula/wasserstein-one-eq-i-sup-lipschitz.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Proof depends on

- [Kinetic Vlasov-type Cucker–Smale alignment equation](kinetic-vlasov-cucker-smale-alignment-equation.md)
- [Triangle inequality for the Wasserstein distance](../../../../MeasureTheory/optimal-transport/wasserstein-distances/wasserstein-distance/wasserstein-triangle.md)
- [Kantorovich–Rubinstein formula](../../../../MeasureTheory/optimal-transport/wasserstein-distances/kantorovich-rubinstein-formula/wasserstein-one-eq-i-sup-lipschitz.md)
- [Gronwall inequality in integral form](../../../ordinary-differential-equations/gronwall-inequality/gronwall-inequality-integral-form.md)

## Sources

- [R. L. Dobrushin, Vlasov equations, *Funct. Anal. Appl.* 13 (1979), 115–123](https://doi.org/10.1007/BF01077243), Section 2, Theorem 1.
- [J. A. Cañizo, J. A. Carrillo, and J. Rosado, A well-posedness theory in measures for some kinetic models of collective motion, *Math. Models Methods Appl. Sci.* 21 (2011), 515–539](https://doi.org/10.1142/S0218202511005131), Section 3, Theorem 3.1.
