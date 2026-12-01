import Mathlib

/-!
# The Sierksma–Tverberg partition conjecture (the Dutch cheese problem)

Source: https://www.openproblemgarden.org/op/sierksma_tverberg_partition_conjecture · conjectured by
G. Sierksma (1979).

Conjecture: every set of `(r − 1)(d + 1) + 1` points in `ℝ^d` has at least `((r − 1)!)^d` Tverberg
partitions, that is, unordered partitions into `r` nonempty parts whose convex hulls have a common
point.

Credit: @jazspid
-/

namespace OMA.S_sierksma_tverberg_partitions_conjecture

open Set

/-- `P` is a partition of `Fin N` into exactly `r` nonempty blocks. -/
def IsPartitionInto (r N : ℕ) (P : Finset (Finset (Fin N))) : Prop :=
  (∀ B ∈ P, B.Nonempty) ∧ P.card = r ∧
    ∀ x : Fin N, ∃! B : Finset (Fin N), B ∈ P ∧ x ∈ B

/-- A Tverberg partition: its blocks' convex hulls share a point. -/
def IsTverbergPartition (d r N : ℕ) (x : Fin N → EuclideanSpace ℝ (Fin d))
    (P : Finset (Finset (Fin N))) : Prop :=
  IsPartitionInto r N P ∧
    ∃ p : EuclideanSpace ℝ (Fin d), ∀ B ∈ P,
      p ∈ convexHull ℝ (x '' (B : Set (Fin N)))

/-- The Sierksma–Tverberg conjecture: at least `((r-1)!)^d` Tverberg partitions. -/
theorem main :
    ∀ (r d N : ℕ) (x : Fin N → EuclideanSpace ℝ (Fin d)),
      2 ≤ r → N = (r - 1) * (d + 1) + 1 →
        ((r - 1).factorial) ^ d ≤
          Nat.card {P : Finset (Finset (Fin N)) // IsTverbergPartition d r N x P} := by
  sorry

end OMA.S_sierksma_tverberg_partitions_conjecture
