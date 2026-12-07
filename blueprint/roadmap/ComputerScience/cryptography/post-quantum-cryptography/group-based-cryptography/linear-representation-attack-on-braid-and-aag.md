# Representation-theoretic linearization attacks on braid protocols

Mapping a braid-group transcript through a linear representation $\rho : B_n \to \mathrm{GL}_D(F)$ converts conjugacy into linear matrix equations $\rho(y) X = X \rho(x)$, breaking Ko–Lee via Lawrence–Krammer and AAG via span-membership linearization.

Let $F$ be a field and let $\rho : B_n \to \mathrm{GL}_D(F)$ be a polynomial-time computable linear representation of the braid group $B_n$ (in particular, a faithful specialization of the Lawrence–Krammer representation of dimension $D = \binom{n}{2}$ over an infinite field $F$ such as $\mathbb{Q}$ or a rational function field, admitting polynomial-time inversion back to canonical braid normal form). Fix a finite sampling set $S \subseteq F$ with $|S| > D$.

**Theorem (Cheon–Jun, 2003; Tsaban, 2015).**

1. **Ko–Lee key recovery via Lawrence–Krammer linearization (Cheon–Jun, 2003):** In the Ko–Lee protocol on $B_{2m}$ with transcript $(x, y_A = a x a^{-1}, y_B = b x b^{-1})$ ($a \in LB_m, b \in RB_m$), let $V_L = \operatorname{span}_F(\rho(LB_m)) \subseteq M_D(F)$ be the linear subspace spanned by $\rho(LB_m)$, which commutes elementwise with $\rho(RB_m)$. The secret matrix $\rho(a)$ lies in the solution space of the homogeneous linear system

$$
X \in V_L, \qquad X \rho(x) = \rho(y_A) X.
$$

Finding any invertible solution $X \in V_L$ (in $O(D^6)$ field operations via Gaussian elimination followed by sampling a uniform random linear combination of basis vectors with coefficients in $S$, which is invertible with probability at least $1 - D/|S|$) yields $\rho(K) = X \rho(y_B) X^{-1} = \rho(b y_A b^{-1})$. When $\rho$ is a faithful, polynomial-time invertible specialization of the Lawrence–Krammer representation, inverting $\rho$ recovers the exact shared braid $K \in B_{2m}$.
2. **AAG key recovery via linear-span membership (Tsaban, 2015):** In the AAG protocol with generating tuples $\bar{a}, \bar{b}$ and left-conjugated messages $a \bar{b} a^{-1}, b \bar{a} b^{-1}$, solve the simultaneous linear system $X \rho(b_j) = \rho(a b_j a^{-1}) X$ ($1 \le j \le s$) for an invertible $X$ inside the subalgebra $\mathcal{A} = \operatorname{span}_F(\rho(A)) \subseteq M_D(F)$ (which is determined up to an invertible element of $C_{\mathcal{A}}(\rho(B))$). Expressing $X = \sum_{w} c_w \rho(w)$ as an $F$-linear combination of words $w$ in $\bar{a}^{\pm 1}$ and applying the inner automorphism $\rho(b) (\cdot) \rho(b)^{-1}$ termwise via Bob's message $\rho(b \bar{a} b^{-1})$ yields $\rho(b) X \rho(b)^{-1}$, from which the adversary recovers the exact image of the shared commutator

$$
\rho(K) = X \bigl(\rho(b) X \rho(b)^{-1}\bigr)^{-1} = \rho(a b a^{-1} b^{-1}).
$$

## Proof sketch

For (1), because $\rho(LB_m)$ commutes elementwise with $\rho(RB_m)$ and matrix multiplication is bilinear, every $X \in V_L$ commutes with $\rho(b)$. If $X \in V_L$ is invertible and satisfies $X \rho(x) = \rho(y_A) X$, then $X \rho(y_B) X^{-1} = X \rho(b) \rho(x) \rho(b)^{-1} X^{-1} = \rho(b) (X \rho(x) X^{-1}) \rho(b)^{-1} = \rho(b) \rho(y_A) \rho(b)^{-1} = \rho(K)$. Since $\rho(a)$ is an invertible solution, $\det(X)$ is a nonzero degree-$D$ polynomial on the solution space, so by Schwartz–Zippel a uniform combination with coefficients in $S \subseteq F$ ($|S| > D$) gives an invertible $X$ with probability at least $1 - D/|S|$. For (2), if $X \in \mathcal{A}$ is invertible and satisfies $X \rho(b_j) = \rho(a b_j a^{-1}) X$ for all $j = 1, \dots, s$, then $C = \rho(a)^{-1} X$ commutes with every $\rho(b_j)$ and hence with $\rho(b)$. Therefore $X \rho(b) X^{-1} = \rho(a) C \rho(b) C^{-1} \rho(a)^{-1} = \rho(a b a^{-1})$, so $X (\rho(b) X \rho(b)^{-1})^{-1} = (X \rho(b) X^{-1}) \rho(b)^{-1} = \rho(a b a^{-1} b^{-1}) = \rho(K)$. Evaluating $\sum_w c_w \rho(b w b^{-1})$ from Bob's conjugated generators computes $\rho(b) X \rho(b)^{-1}$ directly without knowing $b$.

## Depends on

- [Correctness and CSP reduction of the Ko–Lee braid protocol](ko-lee-correctness-and-csp-reduction.md)
- [Correctness and SCSP reduction of Anshel–Anshel–Goldfeld key exchange](aag-correctness-and-scsp-reduction.md)
- [Lawrence Krammer Rep](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/artin-groups/lawrence-krammer/the-lawrence-krammer-representation/lawrence-krammer-rep.md)
- [Existence of the reduced row echelon form](../../../../LinearAlgebra/matrix-decompositions/gaussian-elimination-and-row-echelon-form/exists-is-reduced-row-echelon-row-equiva.md)

## Proof depends on

- [Correctness and CSP reduction of the Ko–Lee braid protocol](ko-lee-correctness-and-csp-reduction.md)
- [Correctness and SCSP reduction of Anshel–Anshel–Goldfeld key exchange](aag-correctness-and-scsp-reduction.md)
- [Lawrence Krammer Rep](../../../../GroupTheory/presentations-and-decision-problems/braid-and-artin/artin-groups/lawrence-krammer/the-lawrence-krammer-representation/lawrence-krammer-rep.md)
- [Existence of the reduced row echelon form](../../../../LinearAlgebra/matrix-decompositions/gaussian-elimination-and-row-echelon-form/exists-is-reduced-row-echelon-row-equiva.md)
- [Rank–nullity theorem](../../../../LinearAlgebra/linear-maps-and-duality/rank-of-a-linear-map/rank-nullity-theorem/rank-nullity.md)

## Sources

- J. H. Cheon and B. Jun, "A Polynomial Time Algorithm for the Braid Diffie–Hellman Conjugacy Problem", *CRYPTO 2003*, LNCS 2729, Springer, 2003, Sections 3–4 ([DOI 10.1007/978-3-540-45146-4_13](https://doi.org/10.1007/978-3-540-45146-4_13)).
- B. Tsaban, "Polynomial-Time Solutions of Computational Problems in Noncommutative-Algebraic Cryptography", *Journal of Cryptology* 28(3), 2015, Sections 2–3 ([DOI 10.1007/s00145-013-9170-9](https://doi.org/10.1007/s00145-013-9170-9)).
