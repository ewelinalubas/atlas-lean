# Structural and length-based cryptanalysis of polycyclic and metabelian schemes

The Eick–Kahrobaei semidirect product $G_K = \mathcal{O}_K \rtimes U_K$ is broken algebraically by solving a linear system over $K$, whereas length-based attacks fail on polycyclic groups of high Hirsch length, and free metabelian groups embed via Magnus matrices.

Let $G$ be a finitely generated polycyclic or metabelian group used to instantiate Anshel–Anshel–Goldfeld or conjugacy-based key exchange.

**Theorem (Kotov–Ushakov, 2015; Garber–Kahrobaei–Lam, 2015).**

1. **Algebraic break of $G_K = \mathcal{O}_K \rtimes U_K$ (Kotov–Ushakov, 2015):** In the number-field semidirect product $G_K = \mathcal{O}_K \rtimes U_K$ with group law $(t_1, u_1)(t_2, u_2) = (t_1 + u_1 t_2, u_1 u_2)$, conjugating $(t_i, u_i)$ by a secret $(t, u) \in G_K$ yields

$$
(t, u)(t_i, u_i)(t, u)^{-1} = \bigl((1 - u_i) t + u t_i,\ u_i\bigr) = (t_i', u_i).
$$

Whenever the public tuple contains two generators $(t_1, u_1), (t_2, u_2)$ with $u_1, u_2 \neq 1$ and $\det \begin{pmatrix} 1 - u_1 & t_1 \\ 1 - u_2 & t_2 \end{pmatrix} \neq 0$ in $K$, the two linear equations $(1 - u_i) t + u t_i = t_i'$ ($i = 1, 2$) uniquely determine $(t, u) \in \mathcal{O}_K \times U_K$ over $K$ in polynomial time without searching the group.
2. **Limitation of length-based attacks at high Hirsch length (Garber–Kahrobaei–Lam, 2015):** In contrast to braid groups, memory-LBA using collected-exponent length functions fails empirically on general polycyclic groups of high Hirsch length, succeeding primarily on low-Hirsch-length instances.
3. **Magnus embedding of free metabelian groups:** Every free metabelian group $M_n$ embeds faithfully into the group of $2 \times 2$ upper-triangular matrices $\begin{pmatrix} g & m \\ 0 & 1 \end{pmatrix}$ where $g \in \mathbb{Z}^n$ (viewed as a unit in the commutative group ring $\mathbb{Z}[t_1^{\pm 1}, \dots, t_n^{\pm 1}]$) and $m$ lies in the free rank-$n$ module $\bigoplus_{i=1}^n \mathbb{Z}[t_1^{\pm 1}, \dots, t_n^{\pm 1}] e_i$ (mapping the $i$-th generator $x_i \mapsto \begin{pmatrix} t_i & e_i \\ 0 & 1 \end{pmatrix}$), translating conjugacy relations into module equations over a commutative Noetherian ring (though enforcing membership in the image of $M_n$ is not purely linear).

## Proof sketch

In $G_K$, direct multiplication gives $(t, u)(t_i, u_i) = (t + u t_i, u u_i)$ and $(t, u)^{-1} = (-u^{-1} t, u^{-1})$, so $(t, u)(t_i, u_i)(t, u)^{-1} = (t + u t_i - u u_i u^{-1} t, u u_i u^{-1}) = ((1 - u_i) t + u t_i, u_i)$ because $U_K$ is abelian. Equating the first coordinates for $i = 1, 2$ gives a $2 \times 2$ linear system over the field $K$ in the unknowns $(t, u)$; when $\det \begin{pmatrix} 1 - u_1 & t_1 \\ 1 - u_2 & t_2 \end{pmatrix} \neq 0$, Cramer's rule recovers $(t, u)$ uniquely in polynomial time. The Magnus embedding faithfulness for $M_n = F_n / F_n''$ is classical (Lyndon–Schupp, Chapter II).

## Depends on

- [Polycyclic and metabelian group cryptographic platforms](polycyclic-and-metabelian-group-schemes.md)
- [Length-based attack on non-commutative conjugacy search](length-based-attack-on-non-commutative-csp.md)
- [Correctness and SCSP reduction of Anshel–Anshel–Goldfeld key exchange](aag-correctness-and-scsp-reduction.md)
- [Existence of the reduced row echelon form](../../../../LinearAlgebra/matrix-decompositions/gaussian-elimination-and-row-echelon-form/exists-is-reduced-row-echelon-row-equiva.md)

## Proof depends on

- [Polycyclic and metabelian group cryptographic platforms](polycyclic-and-metabelian-group-schemes.md)
- [Existence of the reduced row echelon form](../../../../LinearAlgebra/matrix-decompositions/gaussian-elimination-and-row-echelon-form/exists-is-reduced-row-echelon-row-equiva.md)

## Sources

- M. Kotov and A. Ushakov, "Analysis of a certain polycyclic-group-based cryptosystem", *Journal of Mathematical Cryptology* 9(3), 2015, Sections 3–4 ([DOI 10.1515/jmc-2015-0013](https://doi.org/10.1515/jmc-2015-0013)).
- D. Garber, D. Kahrobaei, and H. T. Lam, "Length-based attacks in polycyclic groups", *Journal of Mathematical Cryptology* 9(1), 2015, Sections 3–4 ([DOI 10.1515/jmc-2014-0003](https://doi.org/10.1515/jmc-2014-0003)).
- R. C. Lyndon and P. E. Schupp, *Combinatorial Group Theory*, Classics in Mathematics, Springer, 2001, Chapter II (Magnus embedding of free metabelian groups) ([DOI 10.1007/978-3-642-61896-3](https://doi.org/10.1007/978-3-642-61896-3)).
