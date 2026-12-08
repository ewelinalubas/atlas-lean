# Schaub–Alfriend J2-invariant relative orbit differential drift conditions

Matching the first-order $J_2$ secular nodal drift $\delta\dot{\bar\Omega} = 0$ and argument-of-latitude drift $\delta(\dot{\bar\omega} + \dot{\bar M}) = 0$ between neighboring orbits yields two linear coupling relations on $(\delta a, \delta e, \delta i)$ that suppress secular formation separation under planetary oblateness.

Consider a chief spacecraft in a mean elliptic orbit $(a, e, i, \Omega, \omega, M)$ with $a > 0$, $0 \le e < 1$, $\eta = \sqrt{1 - e^2} > 0$, $L = \sqrt{a / R}$, and $J_2 > 0$, and a nearby deputy spacecraft with small mean-element differences $(\delta a, \delta e, \delta i, \delta\Omega, \delta\omega, \delta M)$. Let $\dot{\bar\Omega}(a, e, i)$ and $\dot{\bar\theta}(a, e, i) = \dot{\bar\omega}(a, e, i) + \dot{\bar M}(a, e, i)$ denote the first-order $J_2$-averaged secular rates of the ascending node and mean argument of latitude.

**Theorem (Schaub–Alfriend first-order $J_2$-invariant relative orbit conditions).** For $\cos i \neq 0$, setting the total first-order differentials $\delta\dot{\bar\Omega} = 0$ and $\delta\dot{\bar\theta} = 0$ yields the exact linear system (divided by mean motion $n = \sqrt{\mu/a^3} > 0$, with $\varepsilon = \frac{3}{4} J_2 (R/p)^2$):

$$
-\frac{7}{2}\frac{\delta a}{a} - \frac{4}{\eta}\delta\eta - \tan i\,\delta i = 0,
$$

$$
\Bigl(-\frac{3}{2} - \frac{7}{2}\varepsilon\bigl[(5\cos^2 i - 1) + \eta(3\cos^2 i - 1)\bigr]\Bigr)\frac{\delta a}{a} + \frac{1}{n}\frac{\partial(\dot{\bar\omega} + \dot{\bar M}_0)}{\partial\eta}\,\delta\eta + \frac{1}{n}\frac{\partial(\dot{\bar\omega} + \dot{\bar M}_0)}{\partial i}\,\delta i = 0.
$$

Eliminating $\delta i$ via the nodal-rate condition expresses $\delta a / a$ as a linear function of $\delta\eta$ (and hence $\delta i$). Retaining the leading-order $O(J_2)$ terms (to first order in $J_2$) yields the classical Schaub–Alfriend coupling relations

$$
\delta\eta = -\frac{\eta}{4}\tan i\,\delta i \qquad \left(\text{equivalently } \delta e = \frac{1 - e^2}{4 e}\tan i\,\delta i \text{ for } e > 0\right),
$$

$$
\frac{\delta a}{a} = 2 D\,\delta\eta, \qquad D = \frac{J_2}{4 L^4 \eta^5}(4 + 3\eta)(1 + 5\cos^2 i).
$$

Hence a small nonzero differential semi-major axis $\delta a \neq 0$ is generally required to cancel $J_2$-induced along-track secular drift whenever $\delta i \neq 0$ (while for polar orbits $\cos i = 0$, $\delta\dot{\bar\Omega} = 0$ reduces directly to $\delta i = 0$).

**Proof.** Differentiating $\dot{\bar\Omega} = -\frac{3}{2}\sqrt{\mu} R^2 J_2 a^{-7/2} \eta^{-4}\cos i$ logarithmically (when $\cos i \neq 0$) immediately gives $-\frac{7}{2}\frac{\delta a}{a} - \frac{4}{\eta}\delta\eta - \tan i\,\delta i = 0$. Dividing $\dot{\bar\theta} = \sqrt{\mu}a^{-3/2}\bigl(1 + \varepsilon[(5\cos^2 i - 1) + \eta(3\cos^2 i - 1)]\bigr)$ by $n$ after differentiating gives the exact second equation above: $\frac{1}{n}\frac{\partial\dot{\bar\theta}}{\partial a} a = -\frac{3}{2} - \frac{7}{2}\varepsilon[(5\cos^2 i - 1) + \eta(3\cos^2 i - 1)]$, $\frac{1}{n}\frac{\partial(\dot{\bar\omega}+\dot{\bar M}_0)}{\partial\eta} = -\frac{\varepsilon}{\eta}[4(5\cos^2 i - 1) + 3\eta(3\cos^2 i - 1)]$, and $\frac{1}{n}\frac{\partial(\dot{\bar\omega}+\dot{\bar M}_0)}{\partial i} = -\varepsilon\sin(2i)(5 + 3\eta)$. Substituting $\tan i\,\delta i = -\frac{7}{2}\frac{\delta a}{a} - \frac{4}{\eta}\delta\eta$ and keeping terms to first order in $\varepsilon = O(J_2)$ gives $-\frac{3}{2}\frac{\delta a}{a} + \frac{\varepsilon}{\eta}(4 + 3\eta)(1 + 5\cos^2 i)\delta\eta = 0$, i.e., $\frac{\delta a}{a} = \frac{2\varepsilon}{3\eta}(4 + 3\eta)(1 + 5\cos^2 i)\delta\eta = 2 D\,\delta\eta$ with $D = \frac{\varepsilon}{3\eta}(4 + 3\eta)(1 + 5\cos^2 i) = \frac{J_2}{4 L^4 \eta^5}(4 + 3\eta)(1 + 5\cos^2 i)$.

## Depends on

- [First-order J2 secular nodal regression and apsidal precession rates](j2-secular-nodal-and-apsidal-precession-rates.md)

## Proof depends on

- [First-order J2 secular nodal regression and apsidal precession rates](j2-secular-nodal-and-apsidal-precession-rates.md)

## Sources

- H. Schaub and K. T. Alfriend, *J2 invariant relative orbits for spacecraft formations*, Celestial Mechanics and Dynamical Astronomy 79(2) (2001), 77–95, [doi:10.1023/A:1011161811472](https://doi.org/10.1023/A:1011161811472), Sections 3–4 (First-order J2-invariant drift conditions).
- K. T. Alfriend, S. R. Vadali, P. Gurfil, J. P. How, and L. S. Breger, *Spacecraft Formation Flying: Dynamics, Control and Navigation*, Butterworth-Heinemann / Elsevier, 2010, [doi:10.1016/C2009-0-17485-8](https://doi.org/10.1016/C2009-0-17485-8), Section 6.2 (J2-invariant relative orbits).
