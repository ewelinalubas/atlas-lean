/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import CSLibExt.Complexity.PCP.TwoProverGame
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Probability.ProbabilityMassFunction.Basic

@[expose] public section

set_option autoImplicit false

namespace Cslib.ParallelRepetitionWanted

open Cslib.Complexity.PCP

/-- **Parallel repetition of a two-prover game.** The `n`-fold parallel repetition of
`G = (X, Y, A, B, μ, V)` is the two-prover game with questions `Fin n → X` and `Fin n → Y`,
answers `Fin n → A` and `Fin n → B`, question law with independent coordinates
(`G'.questionLaw q = ∏ j, G.questionLaw (q.1 j, q.2 j)`), referee predicate accepting
exactly when every coordinate accepts, and value at least the `n`th power of the original
value (`G'.value ≥ G.value ^ n`) by playing an optimal strategy independently in each
coordinate. Finiteness of the types is the source's finite-game setting, inherited from
`TwoProverGame`; nonemptiness of the answer types is required by `TwoProverGame.value`.
Strategies of the repeated game are then arbitrary maps `(Fin n → X) → (Fin n → A)` and
`(Fin n → Y) → (Fin n → B)` by `TwoProverGame.successProb`, so one coordinate's answer
may depend on all questions.

Sources: T. Holenstein, "Parallel Repetition: Simplifications and the No-Signaling Case",
Theory of Computing 5, 2009. R. Raz, "A Parallel Repetition Theorem",
SIAM Journal on Computing 27(3), 1998. -/
public def_wanted parallelRepetition {X Y A B : Type*} [Finite X] [Finite Y] [Finite A]
    [Finite B] [Nonempty A] [Nonempty B] (G : TwoProverGame X Y A B) (n : ℕ) :
    { G' : TwoProverGame (Fin n → X) (Fin n → Y) (Fin n → A) (Fin n → B) //
      (∀ q : (Fin n → X) × (Fin n → Y),
        G'.questionLaw q = ∏ j, G.questionLaw (q.1 j, q.2 j)) ∧
      (∀ xs ys as bs,
        (G'.accept xs ys as bs = true) ↔
          ∀ j, G.accept (xs j) (ys j) (as j) (bs j) = true) ∧
      G'.value ≥ G.value ^ n }

end Cslib.ParallelRepetitionWanted
