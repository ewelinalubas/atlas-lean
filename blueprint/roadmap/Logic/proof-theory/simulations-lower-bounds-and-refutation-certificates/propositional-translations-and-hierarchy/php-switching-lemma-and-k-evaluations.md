# PHP switching lemma and k-evaluations for bounded-depth Frege

Using matching-tree restrictions and $k$-evaluations, every depth-$d$ Frege proof of $\mathrm{PHP}^{n+1}_n$ requires size at least $\exp(n^{\Omega(5^{-d})})$, proving that even $S_2(R)$ (i.e. $I\Delta_0(\Omega_1, R)$) does not prove the relational pigeonhole principle.

Let $n \ge 1$ and consider partial matchings $\rho$ mapping $n - m$ pigeons injectively to $n - m$ holes (leaving $m + 1$ unmatched pigeons and $m$ unmatched holes), setting $p_{i,j} = 1$ for matched pairs $(i, j) \in \rho$, $p_{i,j} = 0$ for incompatible edges, and leaving unmatched pairs free. A *matching decision tree* queries either the hole matched to a free pigeon $i$ or the pigeon matched to a free hole $j$, branching over all remaining free partners.

**Theorem (Pitassi–Beame–Impagliazzo; Krajíček–Pudlák–Woods).**

1. *PHP Switching Lemma (Pitassi–Beame–Impagliazzo, Lemma 3.2):* Let $D = D_0 \cup D_1$ be a sub-instance of the $\mathrm{PHP}^{n+1}_n$ domain with $|D_0| = m + 1$ pigeons and $|D_1| = m$ holes ($m \le n$), and let $\rho$ be drawn from the random partial matching distribution $R^p_m$ on $D$ (leaving each element unset with probability $p \in (0, 1)$, so approximately $p m$ holes remain free). For any $r$-DNF formula $F$ over $D$, any integer $s \ge 0$, and any $\alpha > 0$ satisfying $p(m - s) \ge r$ and $(1 + 9 p^4 n^3 / \alpha^2)^r = 5/4$, the probability that $F \upharpoonright \rho$ has matching decision tree height at least $s$ is bounded by

$$
\Pr_{\rho}\bigl[\mathrm{ht}(T(F \upharpoonright \rho)) \ge s\bigr] \le \alpha^s.
$$

2. *Exponential lower bound for depth-$d$ Frege:* For every fixed depth $d \ge 1$, every depth-$d$ Frege proof of $\mathrm{PHP}^{n+1}_n$ has size at least $\exp(n^{\Omega(5^{-d})})$ (equivalently, polynomial-size Frege proofs of $\mathrm{PHP}^{n+1}_n$ require depth $\Omega(\log \log n)$).
3. *Independence from $S_2(R)$:* Since $\exp(n^{\Omega(5^{-d})})$ beats every quasipolynomial $2^{(\log n)^c}$, the Paris–Wilkie translation implies $S_2(R) \nvdash \forall n\, \mathrm{PHP}(R, n)$.

**Proof sketch.** Apply the PHP switching lemma iteratively $d$ times to a small depth-$d$ Frege refutation $\pi$ of $\mathrm{PHP}^{n+1}_n$ (shrinking the unmatched hole count from $n$ to $m_1, m_2, \dots, m_d = n^{\Omega(5^{-d})}$), converting every subformula in $\pi$ into a matching decision tree of height at most $k \ll m_d$. These matching trees define a sound *$k$-evaluation* mapping every proof line to a covering family of small partial matchings (which evaluates every axiom of the negated $\mathrm{PHP}^{m_d+1}_{m_d}$ premise set to true and preserves all Frege rules, while evaluating $\bot$ to false), yielding a contradiction.

## Depends on

- [Ajtai's superpolynomial lower bound for bounded-depth Frege proofs of PHP](ajtai-bounded-depth-frege-php-superpolynomial.md)
- [Bounded-depth Frege proofs](../../bounded-depth-frege-and-resk/bounded-depth-frege-systems/bounded-depth-frege-proofs.md)

## Proof depends on

- [Ajtai's superpolynomial lower bound for bounded-depth Frege proofs of PHP](ajtai-bounded-depth-frege-php-superpolynomial.md)
- [Paris–Wilkie translation theorem for IΔ_0(R) into bounded-depth Frege](paris-wilkie-translation-theorem.md)

## Sources

- T. Pitassi, P. Beame, and R. Impagliazzo, "Exponential lower bounds for the pigeonhole principle", *Computational Complexity* 3(2):97–140, 1993, [doi:10.1007/BF01200117](https://doi.org/10.1007/BF01200117) (Section 3: PHP switching lemma and $\exp(n^{\Omega(5^{-d})})$ depth-$d$ Frege lower bound).
- J. Krajíček, P. Pudlák, and A. Woods, "An exponential lower bound to the size of bounded depth Frege proofs of the pigeonhole principle", *Random Structures and Algorithms* 7(1):15–39, 1995, [doi:10.1002/rsa.3240070103](https://doi.org/10.1002/rsa.3240070103) (Sections 3–5: $k$-evaluations, PHP switching lemma, and independence from $S_2(R)$).
