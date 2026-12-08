/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import CSLibExt.AutomatedReasoning.WordEquationAlgorithms.LengthMinimalWordSolutions
public import Mathlib.Order.Bounds.Basic
public import Mathlib.Order.Lattice.Nat

/-!
# Exponent of periodicity

The exponent of periodicity of a word and of a word equation with a nonerasing solution.
-/

@[expose] public section

set_option autoImplicit false

universe u v

namespace Cslib.ExponentOfPeriodicityWanted

open Cslib.AutomatedReasoning.StringConstraints

/-- The `k`-th power of a word: `u` concatenated with itself `k` times. -/
def wordPow {α : Type u} (u : List α) (k : ℕ) : List α :=
  (List.replicate k u).flatten

/-- The exponent of periodicity `per(w)` of a word: the largest `k` such that `u ^ k`
is a factor of `w` for some nonempty word `u`, and `0` for the empty word, which has no
such factor. Every nonempty word has `per(w) ≥ 1`, witnessed by a single letter. -/
noncomputable def perWord {α : Type u} (w : List α) : ℕ :=
  sSup ({0} ∪ {k : ℕ | 1 ≤ k ∧ ∃ u : List α, u ≠ [] ∧ List.IsInfix (wordPow u k) w})

/-- The `A`-exponent of periodicity `per_A(w)` of a word: the largest `k` such that
`a ^ k` is a factor of `w` for some single letter `a`, i.e. the length of the longest
block of equal letters in `w`, and `0` for the empty word. -/
noncomputable def perWordSingle {α : Type u} (w : List α) : ℕ :=
  sSup ({0} ∪ {k : ℕ | 1 ≤ k ∧ ∃ a : α, List.IsInfix (List.replicate k a) w})

/-- The exponent of periodicity of a word equation over a finite alphabet, defined when
the equation has a nonerasing solution: the largest word exponent (`per`) and `A`-exponent
(`perSingle`) over its length-minimal solution words, each a maximum over a finite
nonempty set. -/
structure WordEqPeriodicity {α : Type u} {V : Type v} (e : WordEq α V) where
  /-- `per(U = V)`: the largest word exponent over length-minimal solution words. -/
  per : ℕ
  /-- `per` is the maximum of the word exponents of the length-minimal solutions. -/
  per_spec : IsGreatest
    {n : ℕ | ∃ σ, e.IsLengthMinimal σ ∧ perWord (evalWord σ e.lhs) = n} per
  /-- `per_A(U = V)`: the largest `A`-exponent over length-minimal solution words. -/
  perSingle : ℕ
  /-- `perSingle` is the maximum of the `A`-exponents of the length-minimal solutions. -/
  perSingle_spec : IsGreatest
    {n : ℕ | ∃ σ, e.IsLengthMinimal σ ∧ perWordSingle (evalWord σ e.lhs) = n} perSingle

/-- **Exponent of periodicity of a word equation.** For a word equation `U = V` over a
finite alphabet `A` that has a nonerasing solution, `per(U = V)` is the largest value of
`per(σ(U))` over its length-minimal solution words `σ`, and `per_A(U = V)` is the largest
value of `per_A(σ(U))` over the same solutions; each is a maximum over a finite nonempty
set. For an equation without nonerasing solutions neither quantity is defined.

Sources: Artur Jeż, "Recompression: a simple and powerful technique for word equations",
arXiv:1203.3705v3 (2014), <https://arxiv.org/abs/1203.3705v3> (published version
<https://doi.org/10.1145/2743014>; conference version
<https://doi.org/10.4230/LIPIcs.STACS.2013.233>), Definition 5 (Section 8); Volker Diekert,
"Makanin's Algorithm for Solving Word Equations with Regular Constraints", Report
Nr. 1998/02, Universität Stuttgart (1998),
<https://elib.uni-stuttgart.de/server/api/core/bitstreams/3846bd76-7ca9-4e0d-8595-75cc76db3018/content>
(also Chapter 12 of M. Lothaire, _Algebraic Combinatorics on Words_,
<https://doi.org/10.1017/CBO9781107326019.013>), Definition 2.4 (Section 2.2), where the same
notion is written `exp(w)`. -/
def_wanted exponentOfPeriodicity {α : Type u} {V : Type v} [Finite α]
    (e : WordEq α V) (h : ∃ σ, e.NonerasingSolution σ) : WordEqPeriodicity e

end Cslib.ExponentOfPeriodicityWanted
