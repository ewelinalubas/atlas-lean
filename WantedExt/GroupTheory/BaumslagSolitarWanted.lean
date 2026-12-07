/-
Copyright (c) Meta Platforms, Inc. and affiliates.
All rights reserved.

This source code is licensed under the license found in the
LICENSE file in the root directory of this source tree.
-/

module

public import Batteries.Util.ProofWanted
public import MathlibExt.GroupTheory.BaumslagSolitarGenerators

@[expose] public section

namespace MathlibExt.GroupTheory.BaumslagSolitarWanted

/-- For positive integers `m` and `n`, the Baumslag–Solitar group has the exact presentation
`⟨a, b | b * a ^ m * b⁻¹ = a ^ n⟩`. This identification preserves the generator labels
`a = 0` and `b = 1` in `Fin 2`; the singleton relator is `b * a ^ m * b⁻¹ * (a ^ n)⁻¹`.
Source: Clara Löh, *Geometric Group Theory*, Universität Regensburg, summer semester 2022,
version of July 29, 2022, Example 1.2.22,
https://loeh.app.uni-regensburg.de/teaching/ggt_ss22/lecture_notes.pdf. -/
public def_wanted baumslagSolitarPresentation (m n : ℕ+) :
    {e : MetaMathlibExt.BaumslagSolitar m n ≃*
        PresentedGroup {FreeGroup.of (1 : Fin 2) * FreeGroup.of 0 ^ (m : ℕ) *
          (FreeGroup.of 1)⁻¹ * (FreeGroup.of 0 ^ (n : ℕ))⁻¹} //
      ∀ i : Fin 2, e (MetaMathlibExt.BaumslagSolitar.of m n i) = PresentedGroup.of i}

end MathlibExt.GroupTheory.BaumslagSolitarWanted
