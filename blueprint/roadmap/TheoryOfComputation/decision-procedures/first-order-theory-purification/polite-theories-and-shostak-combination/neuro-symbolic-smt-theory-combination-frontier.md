# Non-disjoint and certified neuro-symbolic SMT theory combination frontier

Frontier umbrella covering non-disjoint theory combination (Ghilardi's $T_0$-compatibility), local theory extensions (Sofronie-Stokkermans), and certified neuro-symbolic lemma/heuristic guidance inside $\mathrm{DPLL}(T)$ where soundness depends strictly on symbolic proof checking.

This frontier umbrella tracks extensions of classical disjoint theory combination toward non-disjoint theories and certified neuro-symbolic solver architectures:

1. **Non-disjoint theory combination (Ghilardi 2004):** Generalizes Nelson–Oppen to theories $T_1, T_2$ sharing a non-empty base theory $T_0$ (not merely equality) under $T_0$-compatibility (model completion $T_0^*$ and local finiteness / Noetherianity of $T_0$).
2. **Local theory extensions (Sofronie-Stokkermans 2005):** Decides quantifier-free satisfiability in extensions $T_0 \cup K$ (e.g., monotone or Lipschitz functions over linear arithmetic) by finite hierarchical instantiation of axioms in $K$ reducing to $T_0$.
3. **Certified neuro-symbolic SMT guidance:** Integrates learned neural heuristics (for branching, theory-lemma proposal, variable ordering in CAD, or quantifier instantiation) inside $\mathrm{DPLL}(T)$ / MCSAT while enforcing soundness solely through machine-checkable theory explanations and proof certificates (e.g., Alethe / LFSC / LRAT), so heuristic proposals affect search efficiency without entering the trusted soundness core.

## Expansion

Expand this frontier umbrella into self-contained settled pages:

1. Ghilardi's non-disjoint combination theorem via $T_0$-compatibility and locally finite model completions (Ghilardi 2004, *Journal of Automated Reasoning* 33(3–4):221–249, Theorem 4.4).
2. Hierarchical reasoning in local theory extensions (Sofronie-Stokkermans 2005, *CADE-20*, LNCS 3632, Theorem 5).
3. Proof-producing $\mathrm{DPLL}(T)$ explanation soundness and certificate checking for arbitrary untrusted lemma/branching oracles (Barbosa et al., "Flexible Proof Production in an Industrial-Strength SMT Solver", *IJCAR 2022*, LNCS 13385, pp. 15–35, `doi:10.1007/978-3-031-10769-6_3`).

## Depends on

- [Polite combination theorem for non-stably-infinite theories](polite-theory-combination-theorem.md)
- [Delayed Theory Combination in DPLL(T)](delayed-theory-combination-in-dpll-t.md)

## Proof depends on

- [Polite combination theorem for non-stably-infinite theories](polite-theory-combination-theorem.md)
- [Delayed Theory Combination in DPLL(T)](delayed-theory-combination-in-dpll-t.md)

## Sources

- S. Ghilardi, "Model-theoretic methods in combined constraint satisfiability", *Journal of Automated Reasoning* 33(3–4):221–249, 2004, [doi:10.1007/s10817-004-6241-5](https://doi.org/10.1007/s10817-004-6241-5) (Section 4: $T_0$-compatible non-disjoint theory combination).
- V. Sofronie-Stokkermans, "Hierarchic reasoning in local theory extensions", in *CADE-20*, LNCS 3632, Springer, 2005, pp. 219–234, [doi:10.1007/11532231_16](https://doi.org/10.1007/11532231_16) (Section 3: local theory extensions).
- H. Barbosa, A. Reynolds, G. Kremer, H. Lachnitt, A. Niemetz, A. Nötzli, A. Ozdemir, M. Preiner, A. Viswanathan, S. Viteri, Y. Zohar, C. Tinelli, and C. Barrett, "Flexible proof production in an industrial-strength SMT solver", in *IJCAR 2022*, LNCS 13385, Springer, 2022, pp. 15–35, [doi:10.1007/978-3-031-10769-6_3](https://doi.org/10.1007/978-3-031-10769-6_3) (Sections 2–4: modular SMT proof certificates).
