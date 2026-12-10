import Mathlib

open scoped BigOperators

inductive PdoDistinctSizePart where
  | absent
  | marked (before after : ℕ)
  deriving DecidableEq

instance : Zero PdoDistinctSizePart := ⟨.absent⟩

def PdoDistinctSizePart.multiplicity : PdoDistinctSizePart → ℕ
  | .absent => 0
  | .marked before after => before + after + 1

abbrev PdoDistinctSizeOdd := {d : ℕ // d % 2 = 1}

abbrev PdoDistinctSizePartition := PdoDistinctSizeOdd →₀ PdoDistinctSizePart

noncomputable def pdoDistinctSizeWeight (p : PdoDistinctSizePartition) : ℕ :=
  ∑ d ∈ p.support, d.val * (p d).multiplicity

abbrev pdoDistinctSizeCount (p : PdoDistinctSizePartition) : ℕ := p.support.card

abbrev PdoDistinctSizeInput (n k : ℕ) :=
  {p : PdoDistinctSizePartition //
    pdoDistinctSizeWeight p = 2 * n ∧ pdoDistinctSizeCount p = k}

abbrev PdoDistinctSizeOutput (n k : ℕ) :=
  {p : PdoDistinctSizePartition × PdoDistinctSizePartition //
    pdoDistinctSizeWeight p.1 + pdoDistinctSizeWeight p.2 = n ∧
    pdoDistinctSizeCount p.1 + pdoDistinctSizeCount p.2 = k}

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, Nonempty (PdoDistinctSizeInput n k ≃ PdoDistinctSizeOutput n k)
