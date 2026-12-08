# Tinelli–Zarba shiny theories and finite-domain combination

A smooth, stably-finite theory $T_2$ with a computable minimal-model cardinality function $\mathrm{mincard}_{T_2}$ is shiny, and combines with any signature-disjoint theory $T_1$ by enforcing a lower bound on the domain cardinality of $T_1$-models.

A single-sorted $\Sigma$-theory $T$ is *stably finite* (Tinelli–Zarba) if for every quantifier-free $\Sigma$-formula $\varphi$ and every $T$-interpretation $\mathcal{A}$ satisfying $\varphi$, there exists a *finite* $T$-interpretation $\mathcal{B}$ satisfying $\varphi$ with $|B| \le |A|$. For a $T$-satisfiable quantifier-free formula $\varphi$, define $\mathrm{mincard}_T(\varphi) := \min \{|A| : \mathcal{A} \models T,\ \mathcal{A} \models \varphi\} \in \mathbb{N}_{\ge 1}$.

**Definition and Theorem (Tinelli–Zarba; Casal–Rasga).** A single-sorted $\Sigma_2$-theory $T_2$ is *shiny* if it is smooth, stably finite, and $\mathrm{mincard}_{T_2}$ is computable on $T_2$-satisfiable quantifier-free formulas. Let $T_1$ be any signature-disjoint $\Sigma_1$-theory (possibly non-stably-infinite) and let $T_2$ be a shiny $\Sigma_2$-theory. For purified quantifier-free conjunctions $\varphi_1$ and $\varphi_2$ sharing variables $V$:

$$
\varphi_1 \wedge \varphi_2 \text{ is } (T_1 \cup T_2)\text{-satisfiable} \iff \exists \text{ arrangement } \delta_V\ \Bigl(\varphi_2 \wedge \delta_V \text{ is } T_2\text{-SAT} \;\wedge\; \varphi_1 \wedge \delta_V \text{ has a } T_1\text{-model of size } \ge \mathrm{mincard}_{T_2}(\varphi_2 \wedge \delta_V)\Bigr).
$$

Furthermore, for a single-sorted (or many-sorted over a finite set of sorts $S$) theory $T$ with decidable quantifier-free satisfiability problem, $T$ is shiny if and only if $T$ is strongly polite (Casal–Rasga 2018, Theorem 1).

**Proof sketch.** Necessity is immediate because any $(T_1 \cup T_2)$-model of $\varphi_1 \wedge \varphi_2$ induces an arrangement $\delta_V$ and has cardinality at least $\mathrm{mincard}_{T_2}(\varphi_2 \wedge \delta_V)$. Conversely, given a $T_1$-model $\mathcal{A}$ of $\varphi_1 \wedge \delta_V$ with $|A| \ge k := \mathrm{mincard}_{T_2}(\varphi_2 \wedge \delta_V)$, pick a $T_2$-model $\mathcal{B}_0$ of $\varphi_2 \wedge \delta_V$ of cardinality $k$, apply smoothness of $T_2$ to obtain a $T_2$-model $\mathcal{B}$ of $\varphi_2 \wedge \delta_V$ of cardinality $|A|$, and amalgamate $\mathcal{A}$ and $\mathcal{B}$ along a bijection matching $V$.

## Depends on

- [Smooth and strongly finitely witnessable many-sorted theories](smooth-and-finitely-witnessable-theories.md)
- [Failure of Nelson–Oppen combination without stable infiniteness](nelson-oppen-failure-without-stable-infiniteness.md)

## Proof depends on

- [Smooth and strongly finitely witnessable many-sorted theories](smooth-and-finitely-witnessable-theories.md)
- [Arrangements of shared variables in theory combination](../../satisfiability-modulo-theories/arrangements-of-shared-variables-in-theory.md)

## Sources

- C. Tinelli and C. G. Zarba, "Combining nonstably infinite theories", *Journal of Automated Reasoning* 34(3):209–238, 2005, [doi:10.1007/s10817-005-5204-9](https://doi.org/10.1007/s10817-005-5204-9) (Definition 3.1 and Theorem 3.7: shiny theories and cardinality-constrained combination).
- F. Casal and J. Rasga, "Many-sorted equivalence of shiny and strongly polite theories", *Journal of Automated Reasoning* 60(2):221–236, 2018, [doi:10.1007/s10817-017-9411-y](https://doi.org/10.1007/s10817-017-9411-y) (Theorem 1: equivalence of shiny and strongly polite theories with decidable quantifier-free satisfiability).
