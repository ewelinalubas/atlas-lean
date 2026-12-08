# Two-impulse Lambert orbital rendezvous velocity budget and multi-revolution branches

Given departure and arrival epochs $t_1 < t_2$ with non-collinear Keplerian positions $r_1(t_1)$ and $r_2(t_2)$, the zero-revolution Lambert arc uniquely determines the two-impulse rendezvous cost $\Delta v(t_1, t_2) = \|v_{T1} - v_1(t_1)\| + \|v_2(t_2) - v_{T2}\|$, while sufficiently long flight times admit pairs of multi-revolution branches.

Let a chaser and target move on two Keplerian orbits $(r_1(t), v_1(t))$ and $(r_2(t), v_2(t))$ about a primary of gravitational parameter $\mu > 0$. Fix departure time $t_1$ and arrival time $t_2 = t_1 + \Delta t$ ($\Delta t > 0$) such that $r_1 = r_1(t_1) \neq 0$ and $r_2 = r_2(t_2) \neq 0$ are non-collinear, and fix a transfer sense (prograde or retrograde) fixing the transfer angle $\Delta\nu \in (0, 2\pi) \setminus \{\pi\}$. Set $c_{\mathrm{ch}} = \|r_2 - r_1\| > 0$ and semiperimeter $s = \frac{1}{2}(\|r_1\| + \|r_2\| + c_{\mathrm{ch}})$.

**Theorem (Two-impulse Lambert rendezvous budget and branch structure).**
1. **Zero-revolution uniqueness and velocity budget.** For every $\Delta t > 0$, there exists a unique zero-revolution ($N = 0$) Keplerian transfer arc joining $r_1$ at $t_1$ to $r_2$ at $t_2$ in the chosen sense, uniquely determining its departure and arrival velocities $v_{T1}, v_{T2} \in \mathbb{R}^3$ and total two-impulse rendezvous cost

$$
\Delta v_0(t_1, t_2) = \|v_{T1} - v_1(t_1)\|_2 + \|v_2(t_2) - v_{T2}\|_2.
$$

The transfer arc is elliptic, parabolic, or hyperbolic according as $\Delta t$ exceeds, equals, or is less than the parabolic Barker–Lambert time $t_p = \frac{\sqrt{2}}{3\sqrt{\mu}}\bigl(s^{3/2} - \operatorname{sgn}(\sin\Delta\nu)\,(s - c_{\mathrm{ch}})^{3/2}\bigr)$.
2. **Multi-revolution branches ($N \ge 1$).** For each integer revolution count $N \ge 1$, the time-of-flight function $t_N(a)$ along elliptic transfer arcs of semi-major axis $a \ge a_{\min} = s/2$ attains a strictly positive global minimum $t_{\min}(N) > 0$ at a unique $a^\star(N) > a_{\min}$: there exist **no** $N$-revolution transfers for $\Delta t < t_{\min}(N)$, a **unique** $N$-revolution transfer for $\Delta t = t_{\min}(N)$, and **exactly two** distinct $N$-revolution elliptic transfers (a low-path and a high-path branch with $a_- < a^\star(N) < a_+$) for every $\Delta t > t_{\min}(N)$.

**Proof.** Part 1 follows immediately from uniqueness of the zero-revolution Lambert solution and the vis-viva energy classification at $a = \infty$ (the parabolic transfer time $t_p$ derived from Lagrange's time-of-flight equation). For part 2, on the $N$-revolution elliptic branch ($a \ge s/2$), Lagrange's formula expresses $\Delta t = 2\pi N \sqrt{a^3/\mu} + t_0^{\pm}(a)$, where the short-way and long-way branches join smoothly at the minimum-energy ellipse $a = s/2$ and both diverge to $+\infty$ as $a \to \infty$ (since $2\pi N\sqrt{a^3/\mu} \to \infty$). Under the Lancaster–Blanchard–Izzo universal variable $x \in (-1, 1)$ (where $a = s/(2(1 - x^2))$), Izzo (2015, Section 2) shows that the dimensionless time-of-flight curve $T_N(x)$ is unimodal on $(-1, 1)$ for every $N \ge 1$ — strictly decreasing to a unique global minimum $t_{\min}(N) > 0$ at $x_{\min}(N) \in (-1, 1)$ and strictly increasing thereafter, diverging as $x \to \pm 1$ — hence yielding 0, 1, or 2 roots according as $\Delta t$ is less than, equal to, or greater than $t_{\min}(N)$.

## Depends on

- [Vis-viva equation for a state of negative energy](../two-body-orbits-vis-viva-impulses-and-the-eccent/vis-viva.md)
- [Uniqueness of the zero-revolution solution of Lambert's problem](../../../../Analysis/ordinary-differential-equations/mechanical-and-engineering-models/lambert-s-problem/uniqueness-of-the-zero-revolution-solution-of-lambert-s-problem.md)

## Proof depends on

- [Vis-viva equation for a state of negative energy](../two-body-orbits-vis-viva-impulses-and-the-eccent/vis-viva.md)
- [Uniqueness of the zero-revolution solution of Lambert's problem](../../../../Analysis/ordinary-differential-equations/mechanical-and-engineering-models/lambert-s-problem/uniqueness-of-the-zero-revolution-solution-of-lambert-s-problem.md)

## Background

- [The Hohmann transfer minimizes two-impulse delta-v](../two-body-orbits-vis-viva-impulses-and-the-eccent/the-hohmann-transfer-minimizes-two-impulse-delta-v.md): global two-impulse minimum between coplanar circular orbits when transfer time is free
- [Kepler's equation has a unique solution and gives the time on an elliptic orbit](../../../../Analysis/ordinary-differential-equations/mechanical-and-engineering-models/kepler-s-equation/kepler-s-equation-has-a-unique-solution.md): Kepler's equation linking anomaly and time of flight

## Sources

- R. H. Battin, *An Introduction to the Mathematics and Methods of Astrodynamics*, Revised Edition, AIAA, 1999, [doi:10.2514/4.861543](https://doi.org/10.2514/4.861543), Chapter 7, Sections 7.1–7.3 (Lagrange's time-of-flight equation and multi-revolution Lambert branches).
- D. Izzo, *Revisiting Lambert's problem*, Celestial Mechanics and Dynamical Astronomy 121(1) (2015), 1–15, [doi:10.1007/s10569-014-9587-y](https://doi.org/10.1007/s10569-014-9587-y), Section 2 (Lancaster–Blanchard variable and unimodal multi-revolution time-of-flight curves).
- J. E. Prussing and B. A. Conway, *Orbital Mechanics*, 2nd edition, Oxford University Press, 2013, Chapter 5 (Lambert's problem and orbital rendezvous).
