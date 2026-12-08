# Smooth and strongly finitely witnessable many-sorted theories

In many-sorted first-order logic, a theory $T$ is smooth on sorts $S$ if every model of a quantifier-free formula can be replaced by one of arbitrary larger cardinalities on $S$, and strongly finitely witnessable on $S$ if a witness function forces minimal finite $S$-interpretations under every arrangement.

Let $\Sigma = (\Sigma_S, \Sigma_F, \Sigma_P)$ be a many-sorted first-order signature, let $S \subseteq \Sigma_S$ be a nonempty subset of sorts, and let $T$ be a $\Sigma$-theory.

**Definition (Ranise–Ringeissen–Zarba; Jovanović–Barrett).**

1. *Smoothness:* $T$ is *smooth with respect to $S$* if for every quantifier-free $\Sigma$-formula $\varphi$, every $T$-interpretation $\mathcal{A}$ satisfying $\varphi$, and every family of cardinals $\{\kappa_\sigma\}_{\sigma \in S}$ satisfying $\kappa_\sigma \ge |\sigma^{\mathcal{A}}|$ for all $\sigma \in S$, there exists a $T$-interpretation $\mathcal{B}$ satisfying $\varphi$ such that $|\sigma^{\mathcal{B}}| = \kappa_\sigma$ for every $\sigma \in S$. (Notice that $\mathcal{B}$ is only required to satisfy the same quantifier-free formula $\varphi$, not to be elementarily equivalent to $\mathcal{A}$, since finite structures admit no non-isomorphic elementarily equivalent expansions.)
2. *Finite witnessability:* $T$ is *finitely witnessable with respect to $S$* if there exists a computable function $\mathrm{wit}$ mapping every quantifier-free $\Sigma$-formula $\varphi$ to a quantifier-free $\Sigma$-formula $\psi = \mathrm{wit}(\varphi)$ such that:
   - $\mathrm{vars}(\varphi) \subseteq \mathrm{vars}(\psi)$ and $\varphi$ is $T$-equivalent to $\exists \bar{v}\, \psi$, where $\bar{v} = \mathrm{vars}(\psi) \setminus \mathrm{vars}(\varphi)$; and
   - if $\psi$ is $T$-satisfiable, then there exists a $T$-interpretation $\mathcal{A}$ satisfying $\psi$ such that $\sigma^{\mathcal{A}} = \mathrm{vars}_\sigma(\psi)^{\mathcal{A}}$ for every $\sigma \in S$.
3. *Strong finite witnessability (Jovanović–Barrett):* $T$ is *strongly finitely witnessable with respect to $S$* if the computable witness function $\mathrm{wit}$ satisfies the first condition above together with the stronger arrangement-preserving witness property: for every quantifier-free $\Sigma$-formula $\varphi$, every finite set of variables $V$ of sorts in $S$, and every arrangement $\delta_V$ over $V$, if $\mathrm{wit}(\varphi) \wedge \delta_V$ is $T$-satisfiable, then there exists a $T$-interpretation $\mathcal{A}$ satisfying $\mathrm{wit}(\varphi) \wedge \delta_V$ such that $\sigma^{\mathcal{A}} = \mathrm{vars}_\sigma(\mathrm{wit}(\varphi) \wedge \delta_V)^{\mathcal{A}}$ for every $\sigma \in S$.

The flaw in the original definition and combination proof was identified by Jovanović and Barrett (2010), who introduced strong finite witnessability to restore sound arrangement-based combination; Sheng et al. (2021) later exhibited an explicit polite theory that is not strongly polite.

## Depends on

- [Arrangements of shared variables in theory combination](../../satisfiability-modulo-theories/arrangements-of-shared-variables-in-theory.md)
- [Failure of Nelson–Oppen combination without stable infiniteness](nelson-oppen-failure-without-stable-infiniteness.md)

## Proof depends on

- [Arrangements of shared variables in theory combination](../../satisfiability-modulo-theories/arrangements-of-shared-variables-in-theory.md)

## Sources

- S. Ranise, C. Ringeissen, and C. G. Zarba, "Combining data structures with nonstably infinite theories using many-sorted logic", in *FroCoS 2005*, LNCS 3717, Springer, 2005, pp. 48–64, [doi:10.1007/11559306_3](https://doi.org/10.1007/11559306_3) (Section 3: smoothness and finite witnessability).
- D. Jovanović and C. Barrett, "Polite theories revisited", in *LPAR-17*, LNCS 6397, Springer, 2010, pp. 402–416, [doi:10.1007/978-3-642-16242-8_29](https://doi.org/10.1007/978-3-642-16242-8_29) (Section 3: revised strong finite witnessability).
- F. Casal and J. Rasga, "Many-sorted equivalence of shiny and strongly polite theories", *Journal of Automated Reasoning* 60(2):221–236, 2018, [doi:10.1007/s10817-017-9411-y](https://doi.org/10.1007/s10817-017-9411-y) (Section 2: formal comparison of finite witnessability and strong finite witnessability).
- Y. Sheng, Y. Zohar, C. Ringeissen, A. Reynolds, C. Barrett, and C. Tinelli, "Politeness and stable infiniteness: stronger together", in *CADE-28*, LNCS 12699, Springer, 2021, pp. 148–165, [doi:10.1007/978-3-030-79876-5_9](https://doi.org/10.1007/978-3-030-79876-5_9) (separation of polite and strongly polite theories).
