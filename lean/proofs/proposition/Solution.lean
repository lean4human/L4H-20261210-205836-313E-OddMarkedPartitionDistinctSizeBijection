-- trureturing-ref: d7e5477d10c6685cc0562e5a0c26df47c5dcb9e0
import Target
import D5.S3.Combinatorics.Partitions.ChernEichhornFuSellers.ExactBijection

open D5.S3.Combinatorics.Partitions.ChernEichhornFuSellers
  (PDO Input Output weight divCount exactEquiv)
open scoped BigOperators

-- Transport the upstream equivalence to the Mathlib-only target model.
private def pdoPartEquiv :
    D5.S3.Combinatorics.Partitions.ChernEichhornFuSellers.Part ≃ PdoDistinctSizePart where
  toFun
    | .absent => .absent
    | .marked before after => .marked before after
  invFun
    | .absent => .absent
    | .marked before after => .marked before after
  left_inv part := by cases part <;> rfl
  right_inv part := by cases part <;> rfl

private theorem pdoPartEquiv_zero
    (part : D5.S3.Combinatorics.Partitions.ChernEichhornFuSellers.Part) :
    pdoPartEquiv part = 0 ↔ part = 0 := by
  cases part with
  | absent => constructor <;> intro _ <;> rfl
  | marked before after =>
      change (PdoDistinctSizePart.marked before after = .absent) ↔
        (D5.S3.Combinatorics.Partitions.ChernEichhornFuSellers.Part.marked
          before after = .absent)
      simp

private theorem pdoPartEquiv_symm_zero (part : PdoDistinctSizePart) :
    pdoPartEquiv.symm part = 0 ↔ part = 0 := by
  have h := pdoPartEquiv_zero (pdoPartEquiv.symm part)
  rw [pdoPartEquiv.apply_symm_apply] at h
  exact h.symm

private def pdoEquiv : PDO ≃ PdoDistinctSizePartition where
  toFun p :=
    ⟨p.support, fun d => pdoPartEquiv (p d), fun d =>
      Finsupp.mem_support_iff.trans (not_congr (pdoPartEquiv_zero (p d))).symm⟩
  invFun p :=
    ⟨p.support, fun d => pdoPartEquiv.symm (p d), fun d =>
      Finsupp.mem_support_iff.trans (not_congr (pdoPartEquiv_symm_zero (p d))).symm⟩
  left_inv p := by
    apply Finsupp.ext
    intro d
    exact pdoPartEquiv.symm_apply_apply (p d)
  right_inv p := by
    apply Finsupp.ext
    intro d
    exact pdoPartEquiv.apply_symm_apply (p d)

private theorem pdoEquiv_weight (p : PDO) :
    pdoDistinctSizeWeight (pdoEquiv p) = weight p := by
  change (∑ d ∈ p.support, d.val * (pdoPartEquiv (p d)).multiplicity) =
    ∑ d ∈ p.support, d.val * (p d).multiplicity
  apply Finset.sum_congr rfl
  intro d _
  cases p d <;> rfl

private theorem pdoEquiv_count (p : PDO) :
    pdoDistinctSizeCount (pdoEquiv p) = divCount p := rfl

private def pdoFiberEquiv {A B : Type} (e : A ≃ B) {P : A → Prop} {Q : B → Prop}
    (preserves : ∀ a, Q (e a) ↔ P a) : Subtype P ≃ Subtype Q where
  toFun a := ⟨e a.val, (preserves a.val).2 a.property⟩
  invFun b := ⟨e.symm b.val, (preserves (e.symm b.val)).1 (by
    rw [e.apply_symm_apply]
    exact b.property)⟩
  left_inv a := Subtype.ext (e.symm_apply_apply a.val)
  right_inv b := Subtype.ext (e.apply_symm_apply b.val)

private def pdoInputEquiv (n k : ℕ) : Input n k ≃ PdoDistinctSizeInput n k :=
  pdoFiberEquiv pdoEquiv fun p => by
    change (pdoDistinctSizeWeight (pdoEquiv p) = 2 * n ∧
      pdoDistinctSizeCount (pdoEquiv p) = k) ↔ (weight p = 2 * n ∧ divCount p = k)
    simp only [pdoEquiv_weight, pdoEquiv_count]

private def pdoOutputEquiv (n k : ℕ) : Output n k ≃ PdoDistinctSizeOutput n k :=
  pdoFiberEquiv (Equiv.prodCongr pdoEquiv pdoEquiv) fun p => by
    change (pdoDistinctSizeWeight (pdoEquiv p.1) + pdoDistinctSizeWeight (pdoEquiv p.2) = n ∧
      pdoDistinctSizeCount (pdoEquiv p.1) + pdoDistinctSizeCount (pdoEquiv p.2) = k) ↔
      (weight p.1 + weight p.2 = n ∧ divCount p.1 + divCount p.2 = k)
    simp only [pdoEquiv_weight, pdoEquiv_count]

noncomputable def pdoDistinctSizeBijection (n k : ℕ) :
    PdoDistinctSizeInput n k ≃ PdoDistinctSizeOutput n k :=
  (pdoInputEquiv n k).symm.trans ((exactEquiv n k).trans (pdoOutputEquiv n k))

theorem wishpool_solution : wishpool_target_prop :=
  fun n k => ⟨pdoDistinctSizeBijection n k⟩
