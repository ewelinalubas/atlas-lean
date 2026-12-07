# Length-based attack analysis via generic free subgroups

In a free group $F_m$, a tuple of $r$ random words of length $\ell$ generates a free Nielsen-reduced subgroup with exponentially small failure probability, ensuring that stripping the true leading factor of a conjugator strictly decreases freely reduced length.

Let $F_m$ ($m \ge 2$) be the free group of rank $m$ with standard freely reduced word length $L$, and let $h_1, \dots, h_r \in F_m$ be $r$ independent uniformly random freely reduced words of length $\ell$. For any two reduced words $u, v \in F_m$, let $c(u, v) = \tfrac{1}{2}(L(u) + L(v) - L(u v))$ denote their cancellation length.

**Theorem (Myasnikov–Ushakov, 2008).** Fix a fraction $\varepsilon \in (0, 1/6)$ and $r \ge 1$.

1. **Generic freeness and bounded pairwise cancellation in $F_m$:** With probability $1 - O(r^2 (2m - 1)^{-\varepsilon \ell})$ as $\ell \to \infty$, the tuple $(h_1, \dots, h_r)$ freely generates a rank-$r$ free subgroup $H \le F_m$ and satisfies the uniform pairwise cancellation bound

$$
c(u, v) < \varepsilon \ell \qquad \text{for all } u, v \in \{h_1^{\pm 1}, \dots, h_r^{\pm 1}\} \text{ with } u \neq v^{-1}.
$$

2. **Strict length descent for greedy LBA in $F_m$:** Suppose $(h_1, \dots, h_r)$ satisfies $c(u, v) < \varepsilon \ell$ for all non-inverse pairs $u, v \in \{h_1^{\pm 1}, \dots, h_r^{\pm 1}\}$, and suppose a generator tuple $\bar{x} = (x_1, \dots, x_k) \in F_m^k$ satisfies $L(x_j) > 2 \varepsilon \ell$ for every $j \in \{1, \dots, k\}$ as well as $c(u, x_j) < \varepsilon \ell$ and $c(x_j, u) < \varepsilon \ell$ for all $u \in \{h_1^{\pm 1}, \dots, h_r^{\pm 1}\}$ and $1 \le j \le k$. Then for every freely reduced product $s = g_1 g_2 \cdots g_t$ ($t \ge 1$, $g_i \in \{h_1^{\pm 1}, \dots, h_r^{\pm 1}\}$), conjugating $\bar{y} = s \bar{x} s^{-1}$ by the true leading factor $g_1^{-1}$ strictly decreases total length $L(g_1^{-1} \bar{y} g_1) < L(\bar{y})$, while every wrong literal $g \in \{h_1^{\pm 1}, \dots, h_r^{\pm 1}\} \setminus \{g_1\}$ strictly increases $L(g^{-1} \bar{y} g) > L(\bar{y})$. Hence greedy LBA recovers $s$ in $t$ steps ($O(t r k)$ conjugations).

## Proof sketch

For any fixed non-inverse pair $(u, v)$ of uniform reduced words of length $\ell$ in $F_m$, the probability that their cancellation reaches $c \ge \varepsilon \ell$ is at most $(2m - 1)^{-\varepsilon \ell}$; a union bound over all $2r(2r - 1)$ non-inverse pairs gives (1), and since $\varepsilon < 1/6 < 1/2$, no three-word product cancels an entire middle factor (Nielsen reduction), proving freeness. Under the uniform cancellation bound $\varepsilon < 1/6$, each product $s x_j s^{-1} = g_1 \cdots g_t x_j g_t^{-1} \cdots g_1^{-1}$ preserves at least $(1 - 2\varepsilon)\ell > \tfrac{2}{3}\ell$ of its outer factors $g_1$ and $g_1^{-1}$. Left-multiplying by $g_1^{-1}$ and right-multiplying by $g_1$ cancels both outer copies of $g_1$ (reducing length by at least $2(1 - 2\varepsilon)\ell$ per coordinate), whereas any wrong $g \neq g_1$ cancels at most $2\varepsilon \ell$ on each side and therefore increases length by at least $2(1 - 2\varepsilon)\ell > 0$ per coordinate.

## Remarks

In the Artin braid group $B_n$ equipped with Garside canonical length or Dehornoy handle-reduction length, generic long-word subgroups exhibit analogous empirical free-product behavior, and memory-LBA experimentally solves proposed braid-group AAG instances (Garber–Kaplan–Teicher–Tsaban–Vishne, 2006; Myasnikov–Ushakov, 2008); however, the rigorous probability bound above is proved in $F_m$ rather than $B_n$.

## Depends on

- [Length-based attack on non-commutative conjugacy search](length-based-attack-on-non-commutative-csp.md)
- [Anshel–Anshel–Goldfeld commutator key-exchange protocol](anshel-anshel-goldfeld-commutator-key-exchange.md)
- [Braid group on n strands](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/endomorphisms-of-braid-groups/braid-group.md)

## Proof depends on

- [Length-based attack on non-commutative conjugacy search](length-based-attack-on-non-commutative-csp.md)
- [Simultaneous Conjugacy Search Problem](simultaneous-conjugacy-search-problem.md)

## Sources

- A. G. Myasnikov and A. Ushakov, "Random subgroups and analysis of the length-based and quotient attacks", *Journal of Mathematical Cryptology* 2(1), 2008, Sections 3–5 ([DOI 10.1515/JMC.2008.003](https://doi.org/10.1515/JMC.2008.003)).
- D. Garber, S. Kaplan, M. Teicher, B. Tsaban, and U. Vishne, "Length-based conjugacy search in the braid group", *Contemporary Mathematics* 418, American Mathematical Society, 2006, Section 4 ([DOI 10.1090/conm/418/07947](https://doi.org/10.1090/conm/418/07947)).
