# Shpilrain's linear-algebra attack on Stickel's protocol

Stickel's matrix-group key-exchange protocol over $M_d(\mathbb{F}_q)$ is broken in polynomial time $O(d^6)$ without solving discrete logarithms, by solving a linear system for matrices $(x, y) \in M_d(\mathbb{F}_q)^2$ commuting with $a$ and $b$ such that $x w = u y$.

Consider an execution of Stickel's key-exchange protocol over $M_d(\mathbb{F}_q)$ with public invertible matrices $a, b, w \in \mathrm{GL}_d(\mathbb{F}_q)$ and transcript $u = a^r w b^s$, $v = a^{r'} w b^{s'}$.

**Theorem (Shpilrain, 2008).** Consider the system of homogeneous linear equations over $\mathbb{F}_q$ (or over an extension field $\mathbb{F}_{q^e}$ with $q^e > d$) in the $2 d^2$ scalar entries of the unknown matrices $(x, y) \in M_d(\mathbb{F}_{q^e}) \times M_d(\mathbb{F}_{q^e})$:

$$
x a = a x, \qquad y b = b y, \qquad x w = u y.
$$

1. This linear system is consistent because $(x, y) = (a^r, b^{-s})$ is a solution with $y$ invertible.
2. For **any** solution $(x, y) \in M_d(\mathbb{F}_{q^e})^2$ with $y \in \mathrm{GL}_d(\mathbb{F}_{q^e})$ (obtained in polynomial time $O(d^6)$ operations via Gaussian elimination on the $3 d^2 \times 2 d^2$ linear system followed by sampling a random linear combination of basis vectors over $\mathbb{F}_{q^e}$, which has $\det(y) \neq 0$ with probability at least $1 - d / q^e$), the matrix $x v y^{-1}$ equals the exact shared secret $K = a^{r + r'} w b^{s + s'}$:

$$
x v y^{-1} = x (a^{r'} w b^{s'}) y^{-1} = a^{r'} (x w) y^{-1} b^{s'} = a^{r'} u b^{s'} = K.
$$

Thus passive key recovery succeeds in polynomial time in $d$ and $\log q$ without ever recovering the exponents $(r, s)$ or $(r', s')$.

## Proof sketch

Since $x a = a x$, induction yields $x a^{r'} = a^{r'} x$. Similarly, $y b = b y$ with $y$ invertible implies $b y^{-1} = y^{-1} b$, and hence $b^{s'} y^{-1} = y^{-1} b^{s'}$. Substituting $v = a^{r'} w b^{s'}$ and then $x w = u y$ yields $x v y^{-1} = x a^{r'} w b^{s'} y^{-1} = a^{r'} (x w) y^{-1} b^{s'} = a^{r'} (u y) y^{-1} b^{s'} = a^{r'} u b^{s'} = K$. Because the three matrix equations are linear in the $2 d^2$ entries, reduced row echelon form computes a basis of the solution space in $O(d^6)$ field operations. Because $(a^r, b^{-s})$ lies in the solution space with $\det(b^{-s}) \neq 0$, the polynomial $\det(y)$ restricted to the solution space is a nonzero polynomial of degree at most $d$; by Schwartz–Zippel, a uniform random combination over $\mathbb{F}_{q^e}$ ($q^e > d$) yields an invertible $y$ with probability at least $1 - d / q^e$, and $x v y^{-1} = K$ lies back in $M_d(\mathbb{F}_q)$.

## Depends on

- [Stickel's non-abelian matrix-group key-exchange protocol](stickel-matrix-group-key-exchange.md)
- [Existence of the reduced row echelon form](../../../../LinearAlgebra/matrix-decompositions/gaussian-elimination-and-row-echelon-form/exists-is-reduced-row-echelon-row-equiva.md)
- [Rank–nullity theorem](../../../../LinearAlgebra/linear-maps-and-duality/rank-of-a-linear-map/rank-nullity-theorem/rank-nullity.md)

## Proof depends on

- [Stickel's non-abelian matrix-group key-exchange protocol](stickel-matrix-group-key-exchange.md)
- [Existence of the reduced row echelon form](../../../../LinearAlgebra/matrix-decompositions/gaussian-elimination-and-row-echelon-form/exists-is-reduced-row-echelon-row-equiva.md)
- [Rank–nullity theorem](../../../../LinearAlgebra/linear-maps-and-duality/rank-of-a-linear-map/rank-nullity-theorem/rank-nullity.md)

## Sources

- V. Shpilrain, "Cryptanalysis of Stickel's Key Exchange Scheme", *Computer Science – Theory and Applications (CSR 2008)*, LNCS 5010, Springer, 2008, Section 3 ([DOI 10.1007/978-3-540-79709-8_29](https://doi.org/10.1007/978-3-540-79709-8_29)).
- A. Myasnikov, V. Shpilrain, and A. Ushakov, *Non-commutative Cryptography and Complexity of Group-theoretic Problems*, Mathematical Surveys and Monographs 177, American Mathematical Society, 2011, Section 4.4.1 ([DOI 10.1090/surv/177](https://doi.org/10.1090/surv/177)).
