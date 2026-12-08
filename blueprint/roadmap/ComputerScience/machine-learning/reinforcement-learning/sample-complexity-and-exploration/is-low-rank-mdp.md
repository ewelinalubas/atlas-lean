# Low-rank Markov decision process

Consider an episodic Markov decision process with a
measurable state space $S$, a measurable action space $A$ and stages $h = 0, \dots, H - 1$, given
by transition kernels $T_h$ from $S \times A$ to $S$, measurable maps
$(x, a) \mapsto T_h(\cdot \mid x, a)$ into the measures on $S$ for the product σ-algebra on
$S \times A$, which may depend on the stage. The process is a *low-rank MDP of dimension* $d$ if
every $T_h$ admits a low-rank decomposition with dimension $d$ (`AdmitsLowRankDecomposition`,
`isLowRankMDP_iff`): every $T_h(\cdot \mid x, a)$ is a probability measure, and there are
embeddings $\phi^\star_h : S \times A \to \mathbb{R}^d$ and $\mu^\star_h$, $d$ signed measures on
$S$, that form a low-rank decomposition of $T_h$ (`IsLowRankDecomposition`):
$T_h(B \mid x, a) = \sum_{i=1}^d \phi^\star_h(x, a)_i \, \mu^{\star (i)}_h(B)$ for all $(x, a)$ and
every measurable $B \subseteq S$, $\lVert \phi^\star_h(x, a) \rVert_2 \le 1$ for all $(x, a)$, and
$\lVert \int_S g \, d\mu^\star_h \rVert_2 \le \sqrt d$ for every measurable $g : S \to [0, 1]$. The
embeddings are only asserted to exist, stage by stage. The starting state and the action at time
$0$ play no part in the definition; the source takes $A$ finite, which the definition does not use.

## Sources

- A. Agarwal, S. Kakade, A. Krishnamurthy and W. Sun, *FLAMBE: Structural Complexity and Representation Learning of Low Rank MDPs*, arXiv:2006.10814v2, Section 2 (the episodic setting with the non-stationary transition operators $T_h$) and Definition 1.
