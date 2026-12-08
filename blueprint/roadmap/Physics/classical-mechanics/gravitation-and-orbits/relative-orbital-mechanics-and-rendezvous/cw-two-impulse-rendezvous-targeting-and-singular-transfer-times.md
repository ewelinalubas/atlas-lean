# Clohessy–Wiltshire two-impulse rendezvous targeting and singular transfer times

For fixed transfer time $T > 0$ under Clohessy–Wiltshire dynamics, a unique two-impulse rendezvous transferring any initial state $(r_0, v_0)$ to a target state $(r_f, v_f)$ exists if and only if $\det\Phi_{rv}(T) = \frac{\sin(nT)}{n^3}\bigl(8(1 - \cos(nT)) - 3nT\sin(nT)\bigr) \neq 0$.

Consider the unforced Clohessy–Wiltshire state-transition matrix $\Phi(T) = \begin{pmatrix}\Phi_{rr}(T) & \Phi_{rv}(T) \\ \Phi_{vr}(T) & \Phi_{vv}(T)\end{pmatrix}$ for mean motion $n > 0$ and transfer duration $T > 0$. In a **two-impulse rendezvous**, an initial velocity impulse $\Delta v_1 \in \mathbb{R}^3$ is applied at $t = 0$ to state $(r_0, v_0)$, the chaser coasts freely over $(0, T)$ to reach $r(T) = r_f$, and a terminal impulse $\Delta v_2 \in \mathbb{R}^3$ at $t = T$ matches the target velocity $v_f$.

**Theorem (Two-impulse CW targeting and singular durations).**
1. **Exact determinant of $\Phi_{rv}(T)$.** For every $T \in \mathbb{R}$ and $n > 0$,

$$
\det \Phi_{rv}(T) = \frac{\sin(nT)}{n^3}\Bigl(8\bigl(1 - \cos(nT)\bigr) - 3nT\sin(nT)\Bigr).
$$

2. **Existence, uniqueness, and closed-form impulses.** The matrix $\Phi_{rv}(T)$ is invertible if and only if $nT$ is neither a positive integer multiple of $\pi$ ($nT \neq k\pi$, $k \in \mathbb{Z}_{>0}$) nor a positive root of the transcendental equation $8(1 - \cos\theta) - 3\theta\sin\theta = 0$ (every even multiple $\theta = 2k\pi$ is already a root; the smallest positive root that is not an integer multiple of $\pi$ lies near $\theta \approx 2.8134\pi$, i.e., $T \approx 1.4067$ orbital periods). Whenever $\det \Phi_{rv}(T) \neq 0$, for every $(r_0, v_0, r_f, v_f) \in \mathbb{R}^{12}$ there exists a unique two-impulse transfer given explicitly by

$$
v_0^+ = \Phi_{rv}(T)^{-1}\bigl(r_f - \Phi_{rr}(T) r_0\bigr), \qquad \Delta v_1 = v_0^+ - v_0, \qquad \Delta v_2 = v_f - \bigl(\Phi_{vr}(T) r_0 + \Phi_{vv}(T) v_0^+\bigr).
$$

3. **Singular transfer times.** At $nT = k\pi$ ($k \ge 1$), the out-of-plane transfer map $\Phi_{rv,33}(T) = \sin(nT)/n = 0$ vanishes (half-orbit and full-orbit $z$-nodes cannot change out-of-plane position at $t = T$ from $z_0$ without changing $z_0$ itself), while at roots of $8(1 - \cos(nT)) - 3nT\sin(nT) = 0$ the in-plane $2 \times 2$ block loses rank.

**Proof.** Because $\Phi_{rv}(T)$ is block diagonal with a $2 \times 2$ in-plane block and $1 \times 1$ out-of-plane entry $\sin(nT)/n$, its determinant is the product

$$
\det\Phi_{rv}(T) = \frac{\sin(nT)}{n}\left(\frac{\sin(nT)}{n}\cdot\frac{4\sin(nT) - 3nT}{n} + \frac{4(1 - \cos(nT))^2}{n^2}\right).
$$

Expanding $4\sin^2(nT) + 4(1 - \cos(nT))^2 = 4(1 - \cos^2(nT)) + 4(1 - 2\cos(nT) + \cos^2(nT)) = 8(1 - \cos(nT))$ gives $\det\Phi_{rv}(T) = \frac{\sin(nT)}{n^3}(8(1 - \cos(nT)) - 3nT\sin(nT))$. The endpoint equation $r(T) = \Phi_{rr}(T) r_0 + \Phi_{rv}(T) v_0^+ = r_f$ has a unique solution $v_0^+$ for all $(r_0, r_f)$ if and only if $\det\Phi_{rv}(T) \neq 0$, which then uniquely determines $\Delta v_1 = v_0^+ - v_0$ and $\Delta v_2 = v_f - v(T^-)$.

## Depends on

- [Closed-form Clohessy–Wiltshire state-transition matrix](clohessy-wiltshire-state-transition-matrix.md)

## Proof depends on

- [Closed-form Clohessy–Wiltshire state-transition matrix](clohessy-wiltshire-state-transition-matrix.md)

## Sources

- W. H. Clohessy and R. S. Wiltshire, *Terminal guidance system for satellite rendezvous*, Journal of the Aerospace Sciences 27(9) (1960), 653–658, [doi:10.2514/8.8704](https://doi.org/10.2514/8.8704), Section 'Guidance Equations'.
- J. E. Prussing and B. A. Conway, *Orbital Mechanics*, 2nd edition, Oxford University Press, 2013, Chapter 8 (Linearized rendezvous and Clohessy–Wiltshire targeting).
- H. D. Curtis, *Orbital Mechanics for Engineering Students*, 4th edition, Butterworth-Heinemann / Elsevier, 2020, [doi:10.1016/C2016-0-02107-1](https://doi.org/10.1016/C2016-0-02107-1), Section 7.5 (Two-impulse CW rendezvous).
