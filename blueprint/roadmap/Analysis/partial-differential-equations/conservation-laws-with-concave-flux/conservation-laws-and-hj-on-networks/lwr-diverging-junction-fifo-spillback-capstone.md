# Worked 1-to-2 Greenshields diverging-junction FIFO spillback capacity drop

On a 1-to-2 diverging junction with Greenshields flux $f(\rho) = \rho(1 - \rho)$ and equal FIFO split ratios $(1/2, 1/2)$, a congested branch at $\rho_1 = 7/8$ caps incoming flow at $q_0 = 7/32 < 1/4$ and launches a backward shock of speed $-\sqrt{2}/8$ even though branch $2$ is completely empty.

Consider a 1-to-2 diverging junction with incoming road $I_0 = (-\infty, 0]$ and outgoing roads $I_1, I_2 = [0, +\infty)$, all carrying the normalized Greenshields fundamental diagram $f(\rho) = \rho(1 - \rho)$ on $[0, 1]$ (free-flow speed $v_f = 1$, jam density $\rho_{\max} = 1$, critical density $\rho_c = 1/2$, capacity $f_{\max} = 1/4$). Fix FIFO split ratios $(\alpha_1, \alpha_2) = (1/2, 1/2)$ and constant Riemann initial densities $\rho_0 = 1/2$ on $I_0$, $\rho_1 = 7/8$ on $I_1$ (congested), and $\rho_2 = 0$ on $I_2$ (empty). Then:

1. (**Demand and supply values.**) The upstream demand and downstream receiving supplies are

$$
D_0\!\left(\frac{1}{2}\right) = f\!\left(\frac{1}{2}\right) = \frac{1}{4}, \qquad S_1\!\left(\frac{7}{8}\right) = f\!\left(\frac{7}{8}\right) = \frac{7}{8} \cdot \frac{1}{8} = \frac{7}{64}, \qquad S_2(0) = f_{\max} = \frac{1}{4}.
$$

2. (**FIFO flux-maximizing solution and capacity drop.**) Maximizing $q_0$ subject to $0 \le q_0 \le 1/4$, $(1/2)\, q_0 \le 7/64$, and $(1/2)\, q_0 \le 1/4$ gives the unique optimal fluxes

$$
q_0 = \min\!\left(\frac{1}{4},\; \frac{7/64}{1/2},\; \frac{1/4}{1/2}\right) = \min\!\left(\frac{1}{4},\; \frac{7}{32},\; \frac{1}{2}\right) = \frac{7}{32} < \frac{1}{4}, \qquad q_1 = q_2 = \frac{7}{64}.
$$

3. (**Exact wave structure on all three roads.**) Solving $\hat{\rho}(1 - \hat{\rho}) = q_k$ on the admissible branch of each road gives the unique boundary traces and self-similar waves.

On incoming road $I_0$, the unique congested boundary trace is $\hat{\rho}_0 = \frac{1}{2} + \frac{\sqrt{2}}{8} \in (1/2, 1)$ (solving $\hat{\rho}_0^2 - \hat{\rho}_0 + 7/32 = 0$), connected to $\rho_0 = 1/2 < \hat{\rho}_0$ by a backward-propagating Lax-admissible spillback shock with exact Rankine–Hugoniot speed

$$
s_0 = \frac{f(\hat{\rho}_0) - f(1/2)}{\hat{\rho}_0 - 1/2} = 1 - \frac{1}{2} - \hat{\rho}_0 = -\frac{\sqrt{2}}{8} < 0,
$$

satisfying $f'(1/2) = 0 > s_0 > -\sqrt{2}/4 = f'(\hat{\rho}_0)$.

On outgoing road $I_1$, $\hat{\rho}_1 = \rho_1 = 7/8$ (constant congested state, since the conjugate free state $1/8$ is excluded from the admissible outgoing trace set; no wave is emitted into $I_1$).

On outgoing road $I_2$, the unique free-flow boundary trace is $\hat{\rho}_2 = 1/8 \in (0, 1/2)$ (since $(1/8)(7/8) = 7/64$), connected to $\rho_2 = 0 < \hat{\rho}_2$ by a forward centered rarefaction fan $\rho_2(x, t) = (1 - x/t)/2$ on the sector $3/4 < x/t < 1$ (since $f'(1/8) = 3/4 < 1 = f'(0)$).

## Depends on

- [Closed-form FIFO flux-maximization solver at a 1-to-m diverging junction](diverging-junction-fifo-flux-maximization.md)
- [Riemann solution for the concave LWR conservation law](../macroscopic-traffic-flow-pdes/lwr-riemann-problem-shocks-and-rarefactions.md)
- [Greenshields Flux](../../../../Physics/not-yet-classified/part-04/fundamental-diagram/greenshields-flux.md)
- [Capacity attainment](../../../../Physics/not-yet-classified/part-04/fundamental-diagram/greenshields-flux-capacity-attained.md)
- [Greenshields characteristic speed](../../../../Physics/not-yet-classified/part-02/characteristic-speed/greenshields-characteristic-speed.md)
- [Greenshields shock speed](../../../../Physics/not-yet-classified/part-10/greenshields-shock-speed.md)

## Proof depends on

- [Closed-form FIFO flux-maximization solver at a 1-to-m diverging junction](diverging-junction-fifo-flux-maximization.md)
- [Riemann solution for the concave LWR conservation law](../macroscopic-traffic-flow-pdes/lwr-riemann-problem-shocks-and-rarefactions.md)
- [Greenshields Flux](../../../../Physics/not-yet-classified/part-04/fundamental-diagram/greenshields-flux.md)
- [Capacity attainment](../../../../Physics/not-yet-classified/part-04/fundamental-diagram/greenshields-flux-capacity-attained.md)
- [Greenshields characteristic speed](../../../../Physics/not-yet-classified/part-02/characteristic-speed/greenshields-characteristic-speed.md)
- [Greenshields shock speed](../../../../Physics/not-yet-classified/part-10/greenshields-shock-speed.md)

## Sources

- [C. F. Daganzo, The cell transmission model, part II: Network traffic, *Transp. Res. Part B* 29 (1995), 79–93](https://doi.org/10.1016/0191-2615(94)00022-R), Section 3.2.
- [G. M. Coclite, M. Garavello, and B. Piccoli, Traffic flow on a road network, *SIAM J. Math. Anal.* 36 (2005), 1862–1886](https://doi.org/10.1137/S0036141004402683), Section 3.
