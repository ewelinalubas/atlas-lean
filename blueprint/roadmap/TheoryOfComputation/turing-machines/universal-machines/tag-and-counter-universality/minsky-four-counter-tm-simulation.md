# Simulation of single-tape Turing machines by three-counter and four-counter machines

Every deterministic single-tape Turing machine over $\{0, 1\}$ is simulated step-by-step by a $3$-counter (and $4$-counter) Minsky register machine that stores the left and right tape halves as binary integers in two counters, with all remaining counters zero at simulation boundaries.

Let $M$ be a deterministic single-tape Turing machine with finite state set $Q$, a chosen initial state $q_0 \in Q$, and binary tape alphabet $\{0, 1\}$ (with blank symbol $0$). A configuration $(q, L, b, R)$ where $q \in Q$, $b \in \{0, 1\}$ is the scanned symbol, $L = \sum_{i \ge 0} l_i 2^i \in \mathbb{N}$ encodes the finite non-blank tape strictly to the left of the head (least significant bit closest to the head), and $R = \sum_{j \ge 0} r_j 2^j \in \mathbb{N}$ encodes the tape strictly to the right is represented by the finite control state $(q, b)$ together with two natural-number counters holding $L$ and $R$. The map from $(q,b)$ to its boundary program counter is injective and independent of $L$ and $R$. The counters are indexed $0,1,2$, with $L$ in counter $0$, $R$ in counter $1$, and counter $2$ zero at every simulation boundary.

The Turing-machine convention separates writing from moving: each action either writes a bit or moves the head. A combined write-and-move transition is expressed as a write followed by a move through an intermediate state.

**Lemma (Minsky).** For every deterministic single-tape Turing machine $M$ over $\{0, 1\}$, there exists a $3$-counter machine with labelled successors and increment, saturating decrement, and jump-if-zero instructions; conditional decrement-and-jump is expressed using the separate zero test and decrement. There also exists a $4$-counter realization with fall-through increment and saturating decrement and jump-if-zero instructions, whose counter $3$ remains zero for control jumps. Each program is fixed for $M$ and simulates every configuration and input:

- Writing symbol $b' \in \{0, 1\}$ and then moving left updates $(L, R) \mapsto (\lfloor L/2 \rfloor, 2R + b')$ and reads the new scanned bit $L \bmod 2$;
- Writing symbol $b' \in \{0, 1\}$ and then moving right updates $(L, R) \mapsto (2L + b', \lfloor R/2 \rfloor)$ and reads the new scanned bit $R \bmod 2$.

Each Turing action takes a positive finite sequence of counter steps and reaches a boundary representing the successor configuration, with scratch zero and without premature halting. A boundary is halted exactly when the represented Turing configuration has no transition. From every represented configuration, the counter program eventually halts if and only if the Turing machine halts. In particular, on input word $l$, its initial boundary has control $(q_0,\operatorname{head}(l))$, left counter $0$, right counter encoding the tail of $l$, and all remaining counters zero; the head of the empty word is the blank bit $0$.

## Expansion

Statement prerequisites:

- [One step of a counter machine](../../../equivalence-of-models/counter-machines/counter-step.md)
- [Halting of a single-tape machine](../../../computability/halting-problem-for-single-tape-turing-machines/tm0-halts-on.md)

Proof prerequisites:

- [One step of a counter machine](../../../equivalence-of-models/counter-machines/counter-step.md)
- [Single-tape decidable predicates are exactly the computable predicates](../../../equivalence-of-models/single-tape-machines-decide-the-recursive-predic/single-tape-decidable-iff-computable-pre.md)

## Sources

- M. L. Minsky, "Recursive unsolvability of Post's problem of 'Tag' and other topics in theory of Turing machines", *Annals of Mathematics* 74(3):437–455, 1961, [doi:10.2307/1970290](https://doi.org/10.2307/1970290) (Theorem Ia: simulation of Turing machines by two-counter and three-counter machines).
- M. L. Minsky, *Computation: Finite and Infinite Machines*, Prentice-Hall, Englewood Cliffs, NJ, 1967 (Chapter 11, Section 11.1 and Chapter 14, Section 14.1: binary tape simulation on three counters).
