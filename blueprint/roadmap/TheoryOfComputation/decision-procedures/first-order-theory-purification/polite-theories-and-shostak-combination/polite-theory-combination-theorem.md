# Polite combination theorem for non-stably-infinite theories

If $T_1$ and $T_2$ are signature-disjoint many-sorted theories with shared sorts $S$ and $T_2$ is strongly polite on $S$, then quantifier-free $(T_1 \cup T_2)$-satisfiability reduces to guessing an arrangement over the $S$-sorted variables of $\mathrm{wit}(\varphi_2)$, with no stable-infiniteness assumption on $T_1$.

Let $\Sigma_1$ and $\Sigma_2$ be many-sorted signatures sharing no function or predicate symbols and sharing a nonempty set of sorts $S = \Sigma_{1,S} \cap \Sigma_{2,S}$. Let $T_1$ be any $\Sigma_1$-theory (possibly non-stably-infinite, such as fixed-width bit-vectors or finite-domain theories) and let $T_2$ be a $\Sigma_2$-theory that is strongly polite with respect to $S$ with computable witness function $\mathrm{wit}$ (satisfying $\mathrm{vars}(\varphi_2) \subseteq \mathrm{vars}(\mathrm{wit}(\varphi_2))$).

**Theorem (Ranise–Ringeissen–Zarba; Jovanović–Barrett).** Let $\varphi_1$ and $\varphi_2$ be purified quantifier-free conjunctions of $\Sigma_1$-literals and $\Sigma_2$-literals respectively, let $\psi_2 := \mathrm{wit}(\varphi_2)$, and let

$$
V := \bigcup_{\sigma \in S} \mathrm{vars}_\sigma(\psi_2)
$$

be the finite set of all $S$-sorted variables occurring in $\psi_2$ (which automatically contains all shared $S$-sorted variables $\mathrm{vars}_S(\varphi_1) \cap \mathrm{vars}_S(\varphi_2)$ because $\mathrm{vars}(\varphi_2) \subseteq \mathrm{vars}(\psi_2)$). Then $\varphi_1 \wedge \varphi_2$ is $(T_1 \cup T_2)$-satisfiable if and only if there exists an arrangement $\delta_V$ over $V$ such that:

1. $\varphi_1 \wedge \delta_V$ is $T_1$-satisfiable; and
2. $\psi_2 \wedge \delta_V$ is $T_2$-satisfiable.

Consequently, if quantifier-free satisfiability is decidable in $T_1$ and in $T_2$, then it is decidable in $T_1 \cup T_2$. Furthermore, if $T_1$ is also strongly polite on $S_1$ and $T_2$ on $S_2$ with $S \subseteq S_2$, then $T_1 \cup T_2$ is strongly polite with respect to $S_1 \cup (S_2 \setminus \Sigma_{1,S})$.

**Proof sketch.** Necessity follows because $\varphi_2$ is $T_2$-equivalent to $\exists \bar{v}\, \psi_2$ (with $\bar{v}$ fresh for $\varphi_1$), so any $(T_1 \cup T_2)$-model of $\varphi_1 \wedge \varphi_2$ extends to satisfy $\psi_2$ and induces an arrangement $\delta_V$ satisfying both components. For sufficiency, let $\mathcal{A} \models T_1$ satisfy $\varphi_1 \wedge \delta_V$. By strong finite witnessability of $T_2$ on $S$, there exists a $T_2$-model $\mathcal{B}_0$ of $\psi_2 \wedge \delta_V$ with $|\sigma^{\mathcal{B}_0}| = |V_\sigma^{\mathcal{B}_0}|$ for every $\sigma \in S$. Since both $\mathcal{A}$ and $\mathcal{B}_0$ satisfy $\delta_V$, $|\sigma^{\mathcal{A}}| \ge |V_\sigma^{\mathcal{A}}| = |V_\sigma^{\mathcal{B}_0}| = |\sigma^{\mathcal{B}_0}|$ for all $\sigma \in S$. By $S$-smoothness of $T_2$ applied to $\psi_2 \wedge \delta_V$, there exists a $T_2$-model $\mathcal{B}$ of $\psi_2 \wedge \delta_V$ with $|\sigma^{\mathcal{B}}| = |\sigma^{\mathcal{A}}|$ for all $\sigma \in S$; amalgamating $\mathcal{A}$ and $\mathcal{B}$ along bijections identifying $V_\sigma$ produces a model of $T_1 \cup T_2$ satisfying $\varphi_1 \wedge \varphi_2$.

## Depends on

- [Polite and strongly polite theories](polite-and-strongly-polite-theories.md)
- [Arrangements of shared variables in theory combination](../../satisfiability-modulo-theories/arrangements-of-shared-variables-in-theory.md)
- [Purification into separate form](../../satisfiability-modulo-theories/purification-into-separate-form.md)

## Proof depends on

- [Smooth and strongly finitely witnessable many-sorted theories](smooth-and-finitely-witnessable-theories.md)
- [Polite and strongly polite theories](polite-and-strongly-polite-theories.md)
- [Purification into separate form](../../satisfiability-modulo-theories/purification-into-separate-form.md)

## Sources

- S. Ranise, C. Ringeissen, and C. G. Zarba, "Combining data structures with nonstably infinite theories using many-sorted logic", in *FroCoS 2005*, LNCS 3717, Springer, 2005, pp. 48–64, [doi:10.1007/11559306_3](https://doi.org/10.1007/11559306_3) (Theorem 14: polite theory combination).
- D. Jovanović and C. Barrett, "Polite theories revisited", in *LPAR-17*, LNCS 6397, Springer, 2010, pp. 402–416, [doi:10.1007/978-3-642-16242-8_29](https://doi.org/10.1007/978-3-642-16242-8_29) (Section 3, Proposition 2 and Theorems 1–3: corrected strong polite combination and preservation of politeness).
- F. Casal and J. Rasga, "Many-sorted equivalence of shiny and strongly polite theories", *Journal of Automated Reasoning* 60(2):221–236, 2018, [doi:10.1007/s10817-017-9411-y](https://doi.org/10.1007/s10817-017-9411-y) (Section 3: completeness of strongly polite combination).
