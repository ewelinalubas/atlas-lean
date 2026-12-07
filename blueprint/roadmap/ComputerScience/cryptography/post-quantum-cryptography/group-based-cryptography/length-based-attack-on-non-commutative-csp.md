# Length-based attack on non-commutative conjugacy search

A length-based attack (LBA) attempts to peel off the factors of a secret conjugator $s = g_{i_1}^{\varepsilon_1} \cdots g_{i_L}^{\varepsilon_L} \in H$ from a simultaneous conjugate tuple $\bar{y} = s \bar{x} s^{-1}$ by greedy or memory-bounded descent on a group length function $L$.

Let $G$ be a finitely generated non-abelian group equipped with an efficiently computable length function $L : G \to \mathbb{R}_{\ge 0}$ (such as freely reduced word length, Garside canonical length, Dehornoy handle-reduction length, or polycyclic exponent norm), extended to $k$-tuples by $L(z_1, \dots, z_k) = \sum_{j=1}^k L(z_j)$. Let $H = \langle h_1, \dots, h_r \rangle \le G$ be a public subgroup, and let $(\bar{x}, \bar{y})$ be a $k$-SCSP instance with $\bar{y} = s \bar{x} s^{-1}$ for $s \in H$.

We define the *memory length-based attack* ($\mathrm{Memory\text{-}LBA}$ with beam width $M \ge 1$) by maintaining a priority queue $Q$ of candidate pairs $(w, w^{-1} \bar{y} w)$ ordered by $L(w^{-1} \bar{y} w)$, initialized with $(1, \bar{y})$:

1. Pop the lowest-length unvisited candidate $(w, \bar{z})$ from $Q$. If $\bar{z} = \bar{x}$, halt and return $w$ (which satisfies $w \bar{x} w^{-1} = \bar{y}$).
2. For every generator literal $g \in \{h_1^{\pm 1}, \dots, h_r^{\pm 1}\}$, compute the trial conjugate $\bar{z}' = g^{-1} \bar{z} g$ and insert $(w g, \bar{z}')$ into $Q$ if $\bar{z}'$ has not been visited.
3. Retain at most the $M$ lowest-length active candidates (beam / bounded-memory pruning) and repeat until $\bar{x}$ is reached or a step budget expires.

When $M = 1$ with strict descent, this reduces to the original greedy length-based attack of Hughes and Tannenbaum (2002); larger beam widths $M$ overcome local length minima (peaks) caused by non-cancellative relations in $G$.

## Depends on

- [Simultaneous Conjugacy Search Problem](simultaneous-conjugacy-search-problem.md)
- [Anshel–Anshel–Goldfeld commutator key-exchange protocol](anshel-anshel-goldfeld-commutator-key-exchange.md)

## Proof depends on

None.

## Sources

- D. Garber, S. Kaplan, M. Teicher, B. Tsaban, and U. Vishne, "Length-based conjugacy search in the braid group", *Contemporary Mathematics* 418, American Mathematical Society, 2006, Sections 2–4 ([DOI 10.1090/conm/418/07947](https://doi.org/10.1090/conm/418/07947)).
- A. G. Myasnikov and A. Ushakov, "Random subgroups and analysis of the length-based and quotient attacks", *Journal of Mathematical Cryptology* 2(1), 2008, Sections 2–4 ([DOI 10.1515/JMC.2008.003](https://doi.org/10.1515/JMC.2008.003)).
- A. Myasnikov, V. Shpilrain, and A. Ushakov, *Group-based Cryptography*, Birkhäuser, 2008, Chapter 11 (Length-Based and Quotient Attacks, including Hughes–Tannenbaum) ([DOI 10.1007/978-3-7643-8827-0_11](https://doi.org/10.1007/978-3-7643-8827-0_11)).
