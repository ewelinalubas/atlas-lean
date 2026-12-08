/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import MathlibExt.Order.StrictTotalOrder
public import Mathlib.Basic.PEquiv
public import Mathlib.Dynamics.PeriodicPts.Defs
public import Mathlib.Data.Finset.Option

@[expose] public section

namespace MathlibExt.GameTheory.PriorityTopTradingCyclesWanted

open MathlibExt.Order

universe u v

/-- Weak preference: `WeakPref P i x y` means `x` is weakly preferred to `y` by agent `i`
(`x R_i y`), that is, not `(P i).lt y x`. -/
def WeakPref {I S : Type*} (P : I → StrictTotalOrder (Option S)) (i : I)
    (x y : Option S) : Prop :=
  ¬ (P i).lt y x

/-- `ParetoDominates P μ ν` means matching `μ` Pareto dominates matching `ν`: `μ i` is
weakly preferred to `ν i` for every agent `i`, and strictly preferred for some agent. -/
def ParetoDominates {I S : Type*} (P : I → StrictTotalOrder (Option S))
    (μ ν : I ≃. S) : Prop :=
  (∀ i, WeakPref P i (μ i) (ν i)) ∧ ∃ i, (P i).lt (μ i) (ν i)

/-- `IsParetoEfficient P μ` means matching `μ` is Pareto efficient: no matching Pareto
dominates it. -/
def IsParetoEfficient {I S : Type*} (P : I → StrictTotalOrder (Option S))
    (μ : I ≃. S) : Prop :=
  ∀ ν, ¬ ParetoDominates P ν μ

/-- `Blocks P prio μ i s` means the agent-object pair `(i, s)` blocks matching `μ`: agent
`i` strictly prefers `s` to `μ i`, and either `s` is assigned to no agent under `μ` or
`s = μ j` for some agent `j` over whom `i` has higher priority for `s`. -/
def Blocks {I S : Type*} (P : I → StrictTotalOrder (Option S))
    (prio : S → StrictTotalOrder I) (μ : I ≃. S) (i : I) (s : S) : Prop :=
  (P i).lt (some s) (μ i) ∧
    (μ.symm s = none ∨ ∃ j, μ.symm s = some j ∧ (prio s).lt i j)

/-- `IsBlockedByAgent P μ` means matching `μ` is blocked by an agent: some agent `i`
strictly prefers remaining unassigned to `μ i`. -/
def IsBlockedByAgent {I S : Type*} (P : I → StrictTotalOrder (Option S))
    (μ : I ≃. S) : Prop :=
  ∃ i, (P i).lt none (μ i)

/-- A priority-based matching mechanism: `PriorityMechanism I S` selects a matching
`φ P prio` for every problem with the fixed agent set `I` and object set `S`. -/
abbrev PriorityMechanism (I : Type u) (S : Type v) : Type (max u v) :=
  (I → StrictTotalOrder (Option S)) → (S → StrictTotalOrder I) → (I ≃. S)

/-- `IsParetoEfficientMechanism φ` means mechanism `φ` is Pareto efficient: it selects only
Pareto-efficient matchings. -/
def IsParetoEfficientMechanism {I S : Type*} (φ : PriorityMechanism I S) : Prop :=
  ∀ P prio, IsParetoEfficient P (φ P prio)

/-- `IsStrategyProof φ` means mechanism `φ` is strategy-proof: `φ P prio i` is weakly
preferred to `φ (Function.update P i P') prio i` by agent `i`, for all problems, agents `i`
and preferences `P'`. -/
def IsStrategyProof {I S : Type*} [DecidableEq I]
    (φ : PriorityMechanism I S) : Prop :=
  ∀ P prio i P',
    WeakPref P i ((φ P prio) i) ((φ (Function.update P i P') prio) i)

def AgentPointsTo {I S : Type*} (P : I → StrictTotalOrder (Option S))
    (A : Finset I) (O : Finset S) (i : I) (s : S) : Prop :=
  i ∈ A ∧ s ∈ O ∧ (P i).lt (some s) none ∧
    ∀ t ∈ O, t ≠ s → (P i).lt (some s) (some t)

def ObjectPointsTo {I S : Type*} (prio : S → StrictTotalOrder I)
    (A : Finset I) (O : Finset S) (s : S) (j : I) : Prop :=
  s ∈ O ∧ j ∈ A ∧ ∀ k ∈ A, k ≠ j → (prio s).lt j k

open Classical in
noncomputable def agentTarget {I S : Type*}
    (P : I → StrictTotalOrder (Option S)) (A : Finset I) (O : Finset S)
    (i : I) : Option S :=
  if h : ∃ s, AgentPointsTo P A O i s then some (Classical.choose h) else none

open Classical in
noncomputable def objectTarget {I S : Type*}
    (prio : S → StrictTotalOrder I) (A : Finset I) (O : Finset S)
    (s : S) : Option I :=
  if h : ∃ j, ObjectPointsTo prio A O s j then some (Classical.choose h) else none

noncomputable def ttcStep {I S : Type*} (P : I → StrictTotalOrder (Option S))
    (prio : S → StrictTotalOrder I) (A : Finset I) (O : Finset S) (i : I) : I :=
  ((agentTarget P A O i).bind (objectTarget prio A O)).getD i

open Classical in
noncomputable def cycleAgents {I S : Type*}
    (P : I → StrictTotalOrder (Option S)) (prio : S → StrictTotalOrder I)
    (A : Finset I) (O : Finset S) : Finset I :=
  A.filter fun i =>
    (agentTarget P A O i) ≠ none ∧
      i ∈ Function.periodicPts (ttcStep P prio A O)

open Classical in
noncomputable def selfAgents {I S : Type*}
    (P : I → StrictTotalOrder (Option S)) (A : Finset I) (O : Finset S) :
    Finset I :=
  A.filter fun i => ∀ s ∈ O, (P i).lt none (some s)

noncomputable def cycleObjects {I S : Type*} [DecidableEq S]
    (P : I → StrictTotalOrder (Option S)) (prio : S → StrictTotalOrder I)
    (A : Finset I) (O : Finset S) : Finset S :=
  (cycleAgents P prio A O).biUnion fun i => (agentTarget P A O i).toFinset

inductive IsTTCRun {I S : Type*} [Fintype I] [Fintype S] [DecidableEq I]
    [DecidableEq S] (P : I → StrictTotalOrder (Option S))
    (prio : S → StrictTotalOrder I) :
    Finset I → Finset S → (I → Option S) → Prop
  | initial : IsTTCRun P prio Finset.univ Finset.univ (fun _ => none)
  | step {A : Finset I} {O : Finset S} {assign : I → Option S}
      (hRun : IsTTCRun P prio A O assign) :
      IsTTCRun P prio (A \ (cycleAgents P prio A O ∪ selfAgents P A O))
        (O \ cycleObjects P prio A O)
        (fun i =>
          if i ∈ cycleAgents P prio A O then agentTarget P A O i else assign i)

def IsTTCOutput {I S : Type*} [Fintype I] [Fintype S] [DecidableEq I]
    [DecidableEq S] (P : I → StrictTotalOrder (Option S))
    (prio : S → StrictTotalOrder I) (μ : I ≃. S) : Prop :=
  ∃ O : Finset S, ∃ assign : I → Option S,
    IsTTCRun P prio ∅ O assign ∧ ∀ i, μ i = assign i

/-- **Top trading cycles for priority-based matching.** A priority-based matching problem has
finite agents `I` and finite objects `S`. Each agent `i` has a strict total preference `P i`
over `Option S`, where `none` is remaining unassigned (the agent herself), and each object `s`
has a strict total priority `prio s` over `I`, read so that `(P i).lt x y` means agent `i`
strictly prefers `x` to `y` and `(prio s).lt a b` means `a` has higher priority than `b` for
`s`; strict preferences and priorities are modeled as strict total orders. A matching is a
partial bijection `I ≃. S`, so every object goes to at most one agent.

Top trading cycles starts with every agent and object available. In each round, every available
agent with an acceptable available object points to her most preferred available object; an
available agent with none is assigned `none` and removed; every available object points to the
available agent with the highest priority for it. Each agent on a pointing cycle receives the
object she points to, and cycle agents and objects are removed. The output is the matching of a
run ending with no available agent.

Source: Atila Abdulkadiroğlu, Yeon-Koo Che, Parag A. Pathak, Alvin E. Roth and Olivier
Tercieux, "Efficiency, justified envy, and incentives in priority-based matching", American
Economic Review: Insights 2 (2020), 425–442, Section I and Section I.A.
https://doi.org/10.1257/aeri.20190307 -/
def_wanted priorityTopTradingCycles {I S : Type*} [Fintype I] [Fintype S]
    [DecidableEq I] [DecidableEq S] (P : I → StrictTotalOrder (Option S))
    (prio : S → StrictTotalOrder I) :
    { μ : I ≃. S // IsTTCOutput P prio μ }

end MathlibExt.GameTheory.PriorityTopTradingCyclesWanted
