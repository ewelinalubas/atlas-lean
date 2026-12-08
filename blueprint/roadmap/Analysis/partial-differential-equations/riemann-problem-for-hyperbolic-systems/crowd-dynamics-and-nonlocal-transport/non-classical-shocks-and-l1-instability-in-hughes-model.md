# Non-classical turning-curve shocks and vacuum formation in the 1D Hughes model

Across the turning curve $x = \xi(t)$ of the 1D Hughes model, the discontinuous sign reversal of the flux forces vacuum formation at any continuous sub-jam turning state and generates non-classical shocks and total-variation growth when waves interact with the turning curve.

Consider the one-dimensional Hughes model on $(-1, 1)$ with flux $f(\rho) = \rho(1 - \rho)$ on $[0, 1]$ and cost $c(\rho) = 1 / (1 - \rho)$ (Amadori–Di Francesco 2012; Amadori–Goatin–Rosini 2014). Across the moving turning curve $x = \xi(t)$, the flux jumps discontinuously from $-f(\rho)$ on $x < \xi(t)$ to $+f(\rho)$ on $x > \xi(t)$, so the Rankine–Hugoniot jump condition reads

$$
\dot{\xi}(t)\,\bigl(\rho_+(t) - \rho_-(t)\bigr) = f\bigl(\rho_+(t)\bigr) + f\bigl(\rho_-(t)\bigr).
$$

Consequently:

1. (**Vacuum at continuous sub-jam turning points.**) Whenever $\rho_-(t) = \rho_+(t) = \bar{\rho} \in [0, 1)$ (strictly below jam density $1$), the Rankine–Hugoniot balance gives $2 f(\bar{\rho}) = 0$, which forces $\bar{\rho} = 0$ (vacuum). In particular, for any even initial datum $\bar{\rho} \in L^\infty((-1, 1); [0, 1))$ with $\xi \equiv 0$, vacuum forms immediately at $x = 0$ ($\rho(t, 0^\pm) = 0$) and expands at least over $|x| < (1 - \|\bar{\rho}\|_\infty)t$ (Amadori–Goatin–Rosini 2014, Theorem 2).
2. (**Non-classical shocks and wave amplification at the turning curve.**) In the Riemann-type problem at $x = \xi(t)$ with asymmetric states $\rho_- \ne \rho_+$, the turning curve can support non-classical (undercompressive) jumps with $\dot{\xi}(t) \ne 0$, and wave interactions with $x = \xi(t)$ can emit multiple new fronts and generically increase spatial total variation, preventing standard scalar $L^1$-contraction arguments from applying across the turning curve (Amadori–Di Francesco 2012, Sections 3–4; Amadori–Goatin–Rosini 2014, Section 1).

## Depends on

- [Existence of weak entropy solutions for the one-dimensional Hughes model](one-dimensional-hughes-riemann-and-wave-front-existence.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Proof depends on

- [Existence of weak entropy solutions for the one-dimensional Hughes model](one-dimensional-hughes-riemann-and-wave-front-existence.md)
- [Kružkov L¹ contraction, comparison principle and uniqueness theorem](../scalar-conservation-laws-and-entropy-solutions/kruzkov-l1-contraction-and-uniqueness.md)

## Sources

- [D. Amadori and M. Di Francesco, The one-dimensional Hughes model for pedestrian flow: Riemann-type solutions, *Acta Math. Sci.* 32 (2012), 259–280](https://doi.org/10.1016/S0252-9602(12)60016-2), Sections 3–4.
- [D. Amadori, P. Goatin, and M. D. Rosini, Existence results for Hughes' model for pedestrian flows, *J. Math. Anal. Appl.* 420 (2014), 387–406](https://doi.org/10.1016/j.jmaa.2014.05.072), Section 1, Theorem 2.
