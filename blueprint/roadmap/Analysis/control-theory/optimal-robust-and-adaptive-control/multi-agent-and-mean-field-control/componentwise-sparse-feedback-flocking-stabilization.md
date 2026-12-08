# Caponigro–Fornasier–Piccoli–Trélat componentwise sparse feedback stabilization of flocks

For any $N$-agent Cucker–Smale flock and any positive $\ell^1$ control budget $M > 0$, a sampled-data componentwise sparse feedback acting on at most one agent per sampling interval steers any initial configuration into the flocking region in finite time, achieving global asymptotic flocking.

Let $N \ge 2$, $d \ge 1$, $\lambda > 0$, $M > 0$, and let $\psi : [0, \infty) \to (0, \infty)$ be bounded, continuous, positive, and nonincreasing (including the conditional-flocking regime $\psi(r) = (1 + r^2)^{-\beta/2}$ with $\beta > 1$, where uncontrolled trajectories can fail to flock). Define the velocity variance functional $B(v) = \frac{1}{2 N^2} \sum_{i,j=1}^N \|v_i - v_j\|_2^2 = \frac{1}{N} \sum_{i=1}^N \|v_i - \bar{v}\|_2^2$, where $\bar{v} = \frac{1}{N} \sum_{i=1}^N v_i$.

Fix a sampling step $\tau > 0$ and define the **componentwise sparse sampled-data feedback** $u(t) \in \mathcal{U}_M$ constant on each interval $[k\tau, (k+1)\tau)$ by choosing an extremal agent $i_k \in \arg\max_{1 \le i \le N} \|v_i(k\tau) - \bar{v}(k\tau)\|_2$ and setting

$$
u_{i_k}(t) = -M\, \frac{v_{i_k}(k\tau) - \bar{v}(k\tau)}{\|v_{i_k}(k\tau) - \bar{v}(k\tau)\|_2}, \qquad u_j(t) = 0 \quad (j \ne i_k),
$$

with $u(t) = 0$ once $B(v(k\tau)) = 0$.

**Theorem (Caponigro–Fornasier–Piccoli–Trélat 2015).** Along any continuous-time Filippov limit (and for sampled-data trajectories with sufficiently small sampling step $\tau > 0$), the instantaneous decay rate of $B(v(t))$ satisfies

$$
\frac{d}{dt} B\bigl(v(t)\bigr) \le -\frac{2 M}{N}\sqrt{B\bigl(v(t)\bigr)}.
$$

Consequently, for every initial configuration $(x(0), v(0)) \in (\mathbb{R}^d)^N \times (\mathbb{R}^d)^N$ and every budget $M > 0$, there exist $\tau > 0$ and a finite time $T_* > 0$ such that the sampled-data trajectory enters the Cucker–Smale flocking region before time $T_*$ and achieves asymptotic flocking $\lim_{t \to \infty} B(v(t)) = 0$ with uniformly bounded spatial diameter $\sup_{t \ge 0} \max_{i,j} \|x_i(t) - x_j(t)\|_2 < \infty$.

## Depends on

- [Controlled Cucker–Smale multi-agent system with sparse ℓ¹ control budget](controlled-cucker-smale-system-with-sparse-budget.md)
- [Unconditional and conditional Cucker–Smale flocking](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/cucker-smale-unconditional-and-conditional-flocking.md)
- [Ha–Tadmor dissipative flocking inequality](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/ha-tadmor-dissipative-flocking-inequality.md)

## Proof depends on

- [Controlled Cucker–Smale multi-agent system with sparse ℓ¹ control budget](controlled-cucker-smale-system-with-sparse-budget.md)
- [Unconditional and conditional Cucker–Smale flocking](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/cucker-smale-unconditional-and-conditional-flocking.md)
- [Ha–Tadmor dissipative flocking inequality](../../../../Dynamics/smooth-dynamics/synchronization-and-collective-motion/ha-tadmor-dissipative-flocking-inequality.md)

## Sources

- [M. Caponigro, M. Fornasier, B. Piccoli, and E. Trélat, Sparse stabilization and control of alignment models, *Math. Models Methods Appl. Sci.* 25 (2015), 521–564](https://doi.org/10.1142/S0218202515400059), Sections 3–4.
