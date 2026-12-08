# Univariate median-of-means estimator

The univariate median-of-means estimator partitions `$n$` real samples into `$k$` disjoint blocks of size `$m = \lfloor n/k \rfloor$`, computes the empirical mean on each block, and outputs the sample median of the `$k$` block means without needing knowledge of the variance.

Let `$n \ge 1$` and `$1 \le k \le n$` be integers, and set `$m = \lfloor n / k \rfloor \ge 1$`. Partition the first `$k m$` indices `$\{0, \dots, k m - 1\}$` into `$k$` pairwise disjoint blocks `$B_0, \dots, B_{k-1}$` of cardinality `$|B_j| = m$`, explicitly `$B_j = \{j m, \dots, j m + m - 1\}$` for `$0 \le j < k$`.

Given real observations `$X_0, \dots, X_{n-1}$`, the `$j$`-**th block mean** is

$$
\bar{X}_j = \frac{1}{m} \sum_{i \in B_j} X_i \qquad (0 \le j < k),
$$

and the **univariate median-of-means estimator** is the sample median of the block means:

$$
\hat{\mu}_{\mathrm{MoM}}(X_0, \dots, X_{n-1}; k) = \operatorname{med}(\bar{X}_0, \dots, \bar{X}_{k-1}),
$$

where `$\operatorname{med}(y_0, \dots, y_{k-1}) = \inf\{y_j : k < 2 \cdot \#\{i : y_i \le y_j\}\}$`. The page assumes that the leftover `$n - k m$` samples are discarded; the survey (Section 2.1) instead partitions all `$n$` indices into blocks of size at least `$\lfloor n/k \rfloor$`.

## Expansion

Statement prerequisites:

- [Sample median](../../../../Probability/concentration-inequalities/median-of-means-amplification/sample-median.md)
- [Unbiasedness of the sample mean of identically distributed observations](../../../../Probability/distributions/continuous/continuous-distributions-sampling-identities-and/integral-sample-mean.md)

Proof prerequisites:

- [Sample median](../../../../Probability/concentration-inequalities/median-of-means-amplification/sample-median.md)
- [The median lies in an interval holding a strict majority](../../../../Probability/concentration-inequalities/median-of-means-amplification/sample-median-mem-icc.md)

## Sources

- A. S. Nemirovski and D. B. Yudin, *Problem Complexity and Method Efficiency in Optimization*, Wiley-Interscience (1983), Chapter 6.
- M. R. Jerrum, L. G. Valiant, and V. V. Vazirani, *Random generation of combinatorial structures from a uniform distribution*, Theoretical Computer Science 43 (1986), 169–188, Lemma 6.1. <https://doi.org/10.1016/0304-3975(86)90174-X>
- G. Lugosi and S. Mendelson, *Mean estimation and regression under heavy-tailed distributions: a survey*, Foundations of Computational Mathematics 19(5) (2019), 1145–1190, Section 2.1. <https://doi.org/10.1007/s10208-019-09427-x>
