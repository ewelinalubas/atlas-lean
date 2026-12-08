/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Basic.Real.Basic

@[expose] public section

namespace MathlibExt.GameTheory.OverAndAboveChoiceRuleWanted

open scoped BigOperators

def openCapacity {κ : Type*} [Fintype κ] (q : ℕ) (qRes : κ → ℕ) : ℕ :=
  q - ∑ c, qRes c

def vertCapacity {κ : Type*} [Fintype κ] (q : ℕ) (qRes : κ → ℕ) : Option κ → ℕ
  | none => openCapacity q qRes
  | some c => qRes c

def eligibleSet {ι κ : Type*} [Fintype ι] [DecidableEq κ]
    (ρ : ι → Option κ) : Option κ → Finset ι
  | none => Finset.univ
  | some c => Finset.univ.filter (fun i => ρ i = some c)

structure ChoiceRule {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] (ρ : ι → Option κ) (q : ℕ) (qRes : κ → ℕ) where
  toFun : Option κ → Finset ι → Finset ι
  mem_subset : ∀ v I, toFun v I ⊆ I
  mem_eligible : ∀ v I, toFun v I ⊆ eligibleSet ρ v
  card_le : ∀ v I, (toFun v I).card ≤ vertCapacity q qRes v
  pairwise_disjoint : ∀ I v v', v ≠ v' → Disjoint (toFun v I) (toFun v' I)

def aggregateChoice {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] {ρ : ι → Option κ} {q : ℕ} {qRes : κ → ℕ}
    (C : ChoiceRule ρ q qRes) (I : Finset ι) : Finset ι :=
  C.toFun none I ∪ Finset.univ.biUnion (fun c => C.toFun (some c) I)

def IsTopChoice {ι : Type*} (σ : ι → ℝ) (n : ℕ) (I C : Finset ι) : Prop :=
  C ⊆ I ∧ C.card = min n I.card ∧ ∀ i ∈ C, ∀ j ∈ I, j ∉ C → σ j < σ i

def IsOverAndAbove {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] (σ : ι → ℝ) (ρ : ι → Option κ) (q : ℕ) (qRes : κ → ℕ)
    (C : ChoiceRule ρ q qRes) : Prop :=
  (∀ I, IsTopChoice σ (openCapacity q qRes) I (C.toFun none I)) ∧
    ∀ c I, IsTopChoice σ (qRes c)
      (I.filter (fun i => ρ i = some c) \ C.toFun none I) (C.toFun (some c) I)

/-- **Vertical reservations and the over-and-above choice rule.** Finitely many
individuals `ι` compete for `q` positions; each has a merit score `σ i ≥ 0`,
distinct across individuals. Each individual belongs to exactly one reserve-eligible
category `κ` (`ρ i = some c`) or to the general category (`ρ i = none`). Each `c`
reserves `qRes c` positions; the remaining `q - ∑ c, qRes c` are open. Vertical
categories are indexed by `Option κ` (`none` is open), with capacities `vertCapacity`
and eligible sets `eligibleSet`; a `ChoiceRule` assigns each category a choice function
bounded by its capacity, choosing only eligible applicants, disjointly across
categories, with aggregate `aggregateChoice`.

The over-and-above choice rule fills the open positions with the highest-merit
individuals of the applicant pool (up to the open capacity), then fills each reserve
category from its remaining members by merit (up to its reserved capacity), so members
of reserve-eligible categories chosen openly on merit do not consume reserved positions.

The capacity hypothesis `∑ c, qRes c ≤ q` makes the open capacity `q - ∑ c, qRes c`
the number of positions left after reservations, as in the source.

Source: T. Sönmez and M. B. Yenmez, "Affirmative action in India via vertical,
horizontal, and overlapping reservations", Econometrica 90 (2022), 1143–1176, §2
(model), §2.1 (vertical reservations, Definition 1), §2.2 (Definitions 2–4 and the
over-and-above choice rule). https://doi.org/10.3982/ECTA17788 -/
def_wanted overAndAboveChoiceRule
    {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (σ : ι → ℝ) (hσnn : ∀ i, 0 ≤ σ i) (hσinj : Function.Injective σ)
    (ρ : ι → Option κ) (q : ℕ) (qRes : κ → ℕ) (hCap : ∑ c, qRes c ≤ q) :
    { C : ChoiceRule ρ q qRes // IsOverAndAbove σ ρ q qRes C }

end MathlibExt.GameTheory.OverAndAboveChoiceRuleWanted
