/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import CSLibExt.Logics.CTL.Basic
public import Mathlib.Logic.Function.Iterate

@[expose] public section

namespace Cslib.CTLModelCheckingLinearWanted

open Cslib.CTL

/-- Formula length counts each operator and atomic operand once. -/
def formulaLength {Atom : Type*} : Formula Atom → ℕ
  | .atom _ | .top => 1
  | .not f | .existsNext f | .existsGlobally f => 1 + formulaLength f
  | .and f g | .existsUntil f g | .forallUntil f g =>
      1 + formulaLength f + formulaLength g

/-- Register values: numbers, linked lists, and references into the formula tree. -/
inductive Value (Atom : Type*) where
  | number : ℕ → Value Atom
  | list : List ℕ → Value Atom
  | formula : Formula Atom → Value Atom

def Value.toNat {Atom : Type*} : Value Atom → ℕ
  | .number n => n
  | _ => 0

/-- Primitive operations of a unit-cost RAM with linked lists and formula references. -/
inductive Operation where
  | constant : ℕ → Operation
  | copy | add | subtract | less | equal | load
  | nil | cons | head | tail | isNil
  | tag | left | right | successors | label

/-- A finite program has no access to semantic satisfaction predicates. -/
inductive Instruction where
  | assign (destination : ℕ) (operation : Operation) (first second next : ℕ)
  | store (address source next : ℕ)
  | branch (condition yes no : ℕ)
  | halt

structure Machine (Atom : Type*) where
  pc : ℕ
  memory : ℕ → Value Atom

/-- Each evaluation uses a bounded number of RAM, list, formula, or label operations.
Lists and formula subtrees are shared references; these operations do not traverse or copy them.
The successor array is materialized input, and `test` is the unit-cost atom-label interface. -/
def evaluate {Atom : Type*} (successors : Array (List ℕ))
    (test : Fin successors.size → Atom → Bool) (memory : ℕ → Value Atom)
    (operation : Operation) (x y : Value Atom) : Value Atom :=
  match operation with
  | .constant n => .number n
  | .copy => x
  | .add => .number (x.toNat + y.toNat)
  | .subtract => .number (x.toNat - y.toNat)
  | .less => .number (if x.toNat < y.toNat then 1 else 0)
  | .equal => .number (if x.toNat = y.toNat then 1 else 0)
  | .load => memory x.toNat
  | .nil => .list []
  | .cons => match y with
      | .list xs => .list (x.toNat :: xs)
      | _ => .list [x.toNat]
  | .head => match x with
      | .list (n :: _) => .number n
      | _ => .number 0
  | .tail => match x with
      | .list (_ :: xs) => .list xs
      | _ => .list []
  | .isNil => match x with
      | .list [] => .number 1
      | _ => .number 0
  | .tag => .number (match x with
      | .formula (.atom _) => 0
      | .formula .top => 1
      | .formula (.not _) => 2
      | .formula (.and _ _) => 3
      | .formula (.existsNext _) => 4
      | .formula (.existsUntil _ _) => 5
      | .formula (.existsGlobally _) => 6
      | .formula (.forallUntil _ _) => 7
      | _ => 8)
  | .left => match x with
      | .formula (.not f) | .formula (.existsNext f) | .formula (.existsGlobally f)
      | .formula (.and f _) | .formula (.existsUntil f _) | .formula (.forallUntil f _) =>
          .formula f
      | _ => .number 0
  | .right => match x with
      | .formula (.and _ g) | .formula (.existsUntil _ g) | .formula (.forallUntil _ g) =>
          .formula g
      | _ => .number 0
  | .successors => .list (successors[x.toNat]?.getD [])
  | .label => match y with
      | .formula (.atom a) =>
          if h : x.toNat < successors.size then
            .number (if test ⟨x.toNat, h⟩ a then 1 else 0)
          else .number 0
      | _ => .number 0

/-- One instruction step. Invalid program counters are stuck; `halt` preserves the result. -/
def step {Atom : Type*} (program : Array Instruction) (successors : Array (List ℕ))
    (test : Fin successors.size → Atom → Bool) (m : Machine Atom) : Machine Atom :=
  match program[m.pc]? with
  | some (.assign destination operation first second next) =>
      ⟨next, Function.update m.memory destination
        (evaluate successors test m.memory operation (m.memory first) (m.memory second))⟩
  | some (.store address source next) =>
      ⟨next, Function.update m.memory (m.memory address).toNat (m.memory source)⟩
  | some (.branch condition yes no) =>
      { m with pc := if (m.memory condition).toNat = 0 then no else yes }
  | _ => m

/-- Initially register zero holds the number of states and register one the formula.
At termination register zero holds the base address of the Boolean answer array. -/
def initial {Atom : Type*} (n : ℕ) (f : Formula Atom) : Machine Atom :=
  ⟨0, fun address =>
    if address = 0 then .number n else if address = 1 then .formula f else .number 0⟩

/-- For a finite Kripke structure with a total transition relation, one finite RAM program
determines satisfaction of every CTL formula at every state in
`O(length(f) * (|S| + |R|))` unit-cost operations. States are indexed by `index`; successor
lists contain each edge once, and `test` supplies constant-time atom-label tests. The cost
counts instruction execution, including any construction of reverse adjacency or work lists.
Every instruction uses only a bounded number of primitive operations. The additive constant
in the bound also accommodates the empty structure. No finiteness of the atom or label types
is required.

Source: E. M. Clarke, E. A. Emerson and A. P. Sistla, "Automatic verification of finite-state
concurrent systems using temporal logic specifications", ACM Transactions on Programming
Languages and Systems 8(2):244–263 (1986), Sections 2–3 and Theorem 3.1. -/
public theorem_wanted model_checking_linear_time :
    ∃ (program : Array Instruction) (C : ℕ), 0 < C ∧
      ∀ (State Atom Label : Type*) (successors : Array (List ℕ))
        (index : State ≃ Fin successors.size) (lts : Cslib.LTS State Label)
        (valuation : State → Atom → Prop) (test : Fin successors.size → Atom → Bool),
        (∀ s : Fin successors.size, ∀ t ∈ successors[s], t < successors.size) →
        (∀ s : Fin successors.size, (successors[s]).Nodup) →
        (∀ s t : State, (index t).val ∈ successors[index s] ↔ ∃ a, lts.Tr s a t) →
        Serial lts →
        (∀ s a, test (index s) a = true ↔ valuation s a) →
        ∀ f : Formula Atom, ∃ (time : ℕ) (final : Machine Atom),
          Nat.iterate (step program successors test) time (initial successors.size f) = final ∧
          program[final.pc]? = some .halt ∧
          (∀ s : State, ∃ b : Bool,
            final.memory ((final.memory 0).toNat + (index s).val) =
              .number (if b then 1 else 0) ∧
            (b = true ↔ Satisfies lts valuation s f)) ∧
          time ≤ C * (formulaLength f *
            (successors.size + (successors.toList.map List.length).sum) + 1)

end Cslib.CTLModelCheckingLinearWanted
