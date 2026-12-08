# Convolution as a fixed update suffix

A word-register history has named registers, initially zero. An update either assigns a specified word to a register or assigns the sum or product of two named registers to a register; a present query returns a named register's contents.

Fix $n\ge 2$, set $L=2^{\lceil\log_2(2n-1)\rceil}$, and let $p$ be a prime with $L\mid(p-1)$. In this instance, a word encodes a residue in $\{0,\ldots,p-1\}$, and the register operations are **exact** addition and multiplication modulo $p$, each counted as one update. Fix a primitive $L$th root $\omega\in\mathbb F_p$. There is a fixed sequence of $O(n\log n)$ updates on $O(n)$ registers that takes two length-$n$ vectors $u,v$ in designated input registers to their linear convolution in $2n-1$ designated output registers:

$$(u*v)_k=\sum_{i+j=k}u_i v_j,\qquad 0\le k\le 2n-2.$$

The schedule and its constants depend on $n,p,\omega$, not on the inputs. This is an exact finite-field instance of the fixed-suffix construction, not a claim about every word algebra or an unrestricted lower bound in this instance.

## Expansion

Statement prerequisites:

- Finite vectors of word registers, prime fields and the convolution of two finite vectors.

Proof prerequisites:

- [Ring operations of the radix-two FFT](../../algebraic-and-numerical-algorithms/fast-fourier-transform/ring-operations-of-the-radix-two-fft-executor/fft-r.md)
- [Ring-operation bound for the radix-two FFT](../../algebraic-and-numerical-algorithms/fast-fourier-transform/ring-operations-of-the-radix-two-fft-executor/fft-r-time-le.md)
- Root-of-unity orthogonality and inversion of a Fourier transform over a field containing the root.

## Sources

- R. P. Brent and P. Zimmermann, *Modern Computer Arithmetic*, Cambridge University Press, §§2.3.1–2.3.2, Equation (2.1) and Theorems 2.3.1–2.3.2 (principal roots, inversion, in-place forward and backward FFTs); [authors' version 0.5.1](https://arxiv.org/abs/1004.4710), pp. 55–59.
- [E. D. Demaine, J. Iacono and S. Langerman, “Retroactive data structures”](https://doi.org/10.1145/1240233.1240236), *ACM Transactions on Algorithms* 3(2), Article 13, 2007, §3.1, proof of Theorem 3 (using a fixed update suffix for convolution).
