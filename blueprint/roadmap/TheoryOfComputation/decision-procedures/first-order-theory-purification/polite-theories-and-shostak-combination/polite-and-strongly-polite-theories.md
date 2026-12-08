# Polite and strongly polite theories

A many-sorted theory $T$ is polite (respectively strongly polite) on sorts $S$ if $T$ is $S$-smooth and $S$-finitely witnessable (respectively strongly $S$-finitely witnessable); strong politeness enables sound black-box combination with arbitrary non-stably-infinite theories.

Let $\Sigma = (\Sigma_S, \Sigma_F, \Sigma_P)$ be a many-sorted signature and let $S \subseteq \Sigma_S$ be a set of sorts.

**Definition (Ranise–Ringeissen–Zarba; Jovanović–Barrett).**

1. A $\Sigma$-theory $T$ is *polite with respect to $S$* if $T$ is smooth with respect to $S$ and finitely witnessable with respect to $S$.
2. A $\Sigma$-theory $T$ is *strongly polite with respect to $S$* if $T$ is smooth with respect to $S$ and strongly finitely witnessable with respect to $S$.

Jovanović and Barrett (2010) identified a flaw in the original politeness definition and combination proof and introduced strong politeness, which restores full soundness and is preserved under combination and sort instantiation (Jovanović–Barrett 2010, Theorems 1 and 4); Sheng et al. (2021) later constructed a polite theory that is not strongly polite. Canonical strongly polite theories include:

- the empty theory of equality with uninterpreted functions ($\mathrm{EUF}$) over any set of sorts;
- the theory of arrays (with or without extensionality) with respect to its index and element sorts;
- theories of inductive algebraic datatypes (such as lists and trees) with respect to their element sorts (Sheng et al. 2022).

## Depends on

- [Smooth and strongly finitely witnessable many-sorted theories](smooth-and-finitely-witnessable-theories.md)

## Proof depends on

- [Smooth and strongly finitely witnessable many-sorted theories](smooth-and-finitely-witnessable-theories.md)

## Sources

- S. Ranise, C. Ringeissen, and C. G. Zarba, "Combining data structures with nonstably infinite theories using many-sorted logic", in *FroCoS 2005*, LNCS 3717, Springer, 2005, pp. 48–64, [doi:10.1007/11559306_3](https://doi.org/10.1007/11559306_3) (Definition 11: polite theories).
- D. Jovanović and C. Barrett, "Polite theories revisited", in *LPAR-17*, LNCS 6397, Springer, 2010, pp. 402–416, [doi:10.1007/978-3-642-16242-8_29](https://doi.org/10.1007/978-3-642-16242-8_29) (Section 3 and Section 4, Theorems 1 and 4: strong politeness, combination closure, and sort instantiation).
- Y. Sheng, Y. Zohar, C. Ringeissen, A. Reynolds, C. Barrett, and C. Tinelli, "Polite combination of algebraic datatypes", *Journal of Automated Reasoning* 66(3):331–355, 2022, [doi:10.1007/s10817-022-09625-3](https://doi.org/10.1007/s10817-022-09625-3) (Sections 3–4: strong politeness of algebraic datatypes).
- Y. Sheng, Y. Zohar, C. Ringeissen, A. Reynolds, C. Barrett, and C. Tinelli, "Politeness and stable infiniteness: stronger together", in *CADE-28*, LNCS 12699, Springer, 2021, pp. 148–165, [doi:10.1007/978-3-030-79876-5_9](https://doi.org/10.1007/978-3-030-79876-5_9) (explicit polite theory that is not strongly polite).
