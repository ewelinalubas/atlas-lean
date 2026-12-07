# Polycyclic and metabelian group cryptographic platforms

We define polycyclic and metabelian cryptographic platforms (including the Eick–Kahrobaei semidirect product $\mathcal{O}_K \rtimes U_K$), which provide efficient collection normal forms for Anshel–Anshel–Goldfeld key exchange where no general efficient conjugacy-search algorithm was known.

Let $G$ be a finitely generated polycyclic group with polycyclic generating sequence $(g_1, \dots, g_h)$ and relative orders $(r_1, \dots, r_h) \in (\mathbb{N}_{\ge 2} \cup \{\infty\})^h$. Every element $g \in G$ admits a unique *collected normal form*

$$
g = g_1^{e_1} g_2^{e_2} \cdots g_h^{e_h}, \qquad e_i \in \mathbb{Z} \text{ (with } 0 \le e_i < r_i \text{ when } r_i < \infty\text{)},
$$

computed via collection rewriting under the power-conjugate presentation.

1. **Number-field polycyclic platforms (Eick–Kahrobaei, 2004):** For a number field $K$ of degree $d \ge 2$ with $s_1$ real embeddings and $s_2$ conjugate pairs of complex embeddings, ring of integers $\mathcal{O}_K$, and unit group $U_K$ (of free rank $s_1 + s_2 - 1 \ge 1$), the semidirect product $G_K = \mathcal{O}_K \rtimes U_K$ with multiplication $(t_1, u_1)(t_2, u_2) = (t_1 + u_1 t_2, u_1 u_2)$ is a metabelian polycyclic group. It instantiates Anshel–Anshel–Goldfeld key exchange by selecting public subgroup generators $\bar{a}, \bar{b}$ in $G_K$ and normalizing transmitted conjugates via collection.
2. **Metabelian and wreath-product platforms:** More generally, finitely generated metabelian groups $G$ (satisfying $[[G, G], [G, G]] = 1$, such as free metabelian groups $M_n$ or restricted wreath products $\mathbb{Z} \wr \mathbb{Z}^k$) have efficient word problems and admit commutator and twisted-conjugacy key-exchange instantiations.

## Depends on

- [Polycyclic group](../../../../GroupTheory/group-rings/projective-modules-over-group-rings/is-polycyclic.md)
- [The free metabelian group $M_n$](../../../../GroupTheory/free-groups/automorphisms-of-free-groups/endomorphisms-of-free-and-free-metabelian-groups/free-metabelian-group.md)
- [Anshel–Anshel–Goldfeld commutator key-exchange protocol](anshel-anshel-goldfeld-commutator-key-exchange.md)

## Proof depends on

None.

## Sources

- J. Gryak and D. Kahrobaei, "The status of polycyclic group-based cryptography: A survey and open problems", *Groups Complexity Cryptology* 8(2), 2016, Sections 2–4 ([DOI 10.1515/gcc-2016-0013](https://doi.org/10.1515/gcc-2016-0013)).
- A. Myasnikov, V. Shpilrain, and A. Ushakov, *Non-commutative Cryptography and Complexity of Group-theoretic Problems*, Mathematical Surveys and Monographs 177, American Mathematical Society, 2011, Chapter 5 ([DOI 10.1090/surv/177](https://doi.org/10.1090/surv/177)).
