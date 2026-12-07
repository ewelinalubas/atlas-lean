# Cryptanalytic boundaries of non-commutative group-based post-quantum cryptography

Linearization, Garside summit-set, length-based, and semidirect-product attacks break the canonical braid, Stickel matrix, and number-field polycyclic key-exchange schemes, delineating the structural obstructions facing non-abelian group-based cryptography.

Synthesizing the structural cryptanalysis of non-commutative group-based post-quantum cryptography establishes three concrete obstructions that any candidate non-abelian key-exchange platform $(G, A, B, \mathcal{D})$ must simultaneously avoid:

1. **Matrix-algebra and faithful low-dimensional linear representations:** Schemes defined directly in matrix algebras (Stickel over $M_d(\mathbb{F}_q)$, broken by Shpilrain's attack) or over groups admitting faithful polynomial-time invertible representations $\rho : G \to \mathrm{GL}_D(F)$ with $D = \mathrm{poly}(\lambda)$ (braid groups $B_n$ via Lawrence–Krammer, breaking Ko–Lee and AAG via Cheon–Jun and Tsaban) reduce conjugacy and two-sided decomposition to polynomial-time linear algebra over $F$.
2. **Geodesic/normal-form length descent:** Groups whose generic random subgroups behave like free products with small cancellation admit efficient length-based key recovery on SCSP instances (breaking generic AAG instances in free groups and empirically in braid groups, though failing on high-Hirsch-length polycyclic groups).
3. **Solvable semidirect-product linearization and small summit sets:** Semidirect products with abelian quotients such as $G_K = \mathcal{O}_K \rtimes U_K$ yield direct linear equations over $K$ (Kotov–Ushakov), while small Ultra Summit Sets undermine braid CSP.

Whether any finitely presented non-abelian group platform with an efficient word problem resists all classical linearization, length-based, and quotient attacks as well as quantum hidden-subgroup and hidden-shift algorithms remains an open research problem.

## Expansion

Decompose into (i) formal separation between worst-case undecidability of group-theoretic decision problems and average-case cryptographic one-wayness, (ii) classification of faithful linear representation degrees for Artin, polycyclic, and nonlinear (e.g., Thompson's $F$ or non-residually-finite) groups, (iii) precise quantum query and circuit bounds for non-abelian hidden-subgroup and hidden-shift problems relevant to group-based key exchange, and (iv) formal analysis of semidirect-product key-exchange proposals against Shpilrain-type linearization.

## Depends on

- [Shpilrain's linear-algebra attack on Stickel's protocol](shpilrain-linear-algebra-attack-on-stickel.md)
- [Garside super and ultra summit set attacks on braid CSP](garside-summit-set-attack-on-braid-csp.md)
- [Length-based attack analysis via generic free subgroups](length-based-attack-success-on-random-braids.md)
- [Representation-theoretic linearization attacks on braid protocols](linear-representation-attack-on-braid-and-aag.md)
- [Structural and length-based cryptanalysis of polycyclic and metabelian schemes](metabelian-and-polycyclic-cryptanalysis.md)

## Proof depends on

- [Shpilrain's linear-algebra attack on Stickel's protocol](shpilrain-linear-algebra-attack-on-stickel.md)
- [Garside super and ultra summit set attacks on braid CSP](garside-summit-set-attack-on-braid-csp.md)
- [Length-based attack analysis via generic free subgroups](length-based-attack-success-on-random-braids.md)
- [Representation-theoretic linearization attacks on braid protocols](linear-representation-attack-on-braid-and-aag.md)
- [Structural and length-based cryptanalysis of polycyclic and metabelian schemes](metabelian-and-polycyclic-cryptanalysis.md)

## Sources

- A. Myasnikov, V. Shpilrain, and A. Ushakov, *Non-commutative Cryptography and Complexity of Group-theoretic Problems*, Mathematical Surveys and Monographs 177, American Mathematical Society, 2011, Chapters 4–6 ([DOI 10.1090/surv/177](https://doi.org/10.1090/surv/177)).
- B. Tsaban, "Polynomial-Time Solutions of Computational Problems in Noncommutative-Algebraic Cryptography", *Journal of Cryptology* 28(3), 2015, Sections 1 and 5 ([DOI 10.1007/s00145-013-9170-9](https://doi.org/10.1007/s00145-013-9170-9)).
- J. Gryak and D. Kahrobaei, "The status of polycyclic group-based cryptography: A survey and open problems", *Groups Complexity Cryptology* 8(2), 2016, Sections 5–6 ([DOI 10.1515/gcc-2016-0013](https://doi.org/10.1515/gcc-2016-0013)).
