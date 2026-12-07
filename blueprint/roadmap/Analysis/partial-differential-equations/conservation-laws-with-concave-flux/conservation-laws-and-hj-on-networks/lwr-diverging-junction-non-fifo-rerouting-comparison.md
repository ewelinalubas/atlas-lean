# Hypothesis-removal throughput recovery when dropping FIFO split coupling

Dropping the fixed FIFO split ratios on the 1-to-2 Greenshields diverging junction replaces the coupled cap $7/32$ by $\min(D_0, 23/64)$, restoring full single-lane incoming capacity $1/4$ without spillback and unlocking combined downstream supply $23/64$ whenever $D_0 \ge 23/64$.

Consider the 1-to-2 diverging junction with outgoing Greenshields roads $I_1, I_2$ carrying downstream densities $\rho_1 = 7/8$ (supply $S_1 = 7/64$) and $\rho_2 = 0$ (supply $S_2 = 1/4$), fed by an incoming road $I_0$ with demand $D_0 > 0$. Compare the FIFO-coupled flux-maximizing throughput with split ratios $(\alpha_1, \alpha_2) = (1/2, 1/2)$ against the **non-FIFO (rerouting-enabled)** flux-maximizing problem

$$
q_0^{\mathrm{non\text{-}FIFO}} = \max \bigl\{q_1 + q_2 : 0 \le q_1 \le S_1,\; 0 \le q_2 \le S_2,\; q_1 + q_2 \le D_0\bigr\}.
$$

Then:

1. (**Exact non-FIFO throughput formula.**) Without the proportionality constraint $q_1 / \alpha_1 = q_2 / \alpha_2$, the maximum total throughput equals

$$
q_0^{\mathrm{non\text{-}FIFO}} = \min(D_0,\; S_1 + S_2) = \min\!\left(D_0,\; \frac{7}{64} + \frac{1}{4}\right) = \min\!\left(D_0,\; \frac{23}{64}\right).
$$

2. (**Strict gain over FIFO whenever $D_0 > 7/32$.**) Because $q_0^{\mathrm{FIFO}} = \min(D_0, 7/32)$, dropping FIFO split coupling strictly increases junction throughput for every incoming demand $D_0 > 7/32$. For an identical single-lane incoming Greenshields road ($f_0(\rho) = \rho(1 - \rho)$ at $\rho_0 = 1/2$, so $D_0 = 1/4 = 16/64$), non-FIFO rerouting raises total throughput from $7/32 = 14/64$ to full incoming capacity $q_0^{\mathrm{non\text{-}FIFO}} = 1/4 = 16/64$ (for example, $q_1 = 7/64$ and $q_2 = 9/64 \le 1/4$), gaining $+1/32$ and completely eliminating the backward spillback shock on $I_0$. For a higher-capacity incoming trunk with $D_0 \ge 23/64$ (such as a two-lane trunk $f_0(\rho) = 2\rho(1 - \rho)$ at $\rho_0 = 1/2$ with $D_0 = 1/2$, where FIFO still enforces $q_0^{\mathrm{FIFO}} = 7/32$), non-FIFO rerouting achieves the full combined downstream receiving supply $q_1 + q_2 = 7/64 + 1/4 = 23/64 > 7/32$, a gain of $+9/64$.

This hypothesis-removal comparison isolates the FIFO turning-fraction coupling, rather than insufficient aggregate downstream capacity, as the exact mechanism causing the spillback capacity drop.

## Depends on

- [Worked 1-to-2 Greenshields diverging-junction FIFO spillback capacity drop](lwr-diverging-junction-fifo-spillback-capstone.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)
- [Road network and weak entropy solution at a junction](road-network-and-weak-entropy-solution-at-junction.md)

## Proof depends on

- [Worked 1-to-2 Greenshields diverging-junction FIFO spillback capacity drop](lwr-diverging-junction-fifo-spillback-capstone.md)
- [Demand and supply functions for a concave fundamental diagram](demand-and-supply-functions-for-concave-flux.md)
- [Road network and weak entropy solution at a junction](road-network-and-weak-entropy-solution-at-junction.md)

## Sources

- [C. F. Daganzo, The cell transmission model, part II: Network traffic, *Transp. Res. Part B* 29 (1995), 79–93](https://doi.org/10.1016/0191-2615(94)00022-R), Section 3.2.
- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Section 3.
