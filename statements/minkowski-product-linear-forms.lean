import Mathlib

/-!
# Minkowski's theorem on linear forms

Source: https://www.openproblemgarden.org/op/minkowski_product_of_linear_forms · conjecture stated
by H. Minkowski, *Geometrie der Zahlen* (1896).

Statement: let `L₁, …, Lₙ` be real linear forms in `n` variables whose coefficient matrix has
nonzero determinant `Δ`, and let `c₁, …, cₙ` be positive reals with `c₁ ⋯ cₙ > |Δ|`. Then there is a
nonzero integer point `x` with `|Lᵢ(x)| < cᵢ` for every `i`.

Credit: @jazspid
-/

namespace OMA.S_minkowski_product_linear_forms

/-- Minkowski's linear forms theorem. -/
theorem main :
    ∀ (n : ℕ) (L : Fin n → Fin n → ℝ) (c : Fin n → ℝ),
      0 < n →
        (∀ i, 0 < c i) →
          (Matrix.of L).det ≠ 0 →
            (∏ i, c i) > |(Matrix.of L).det| →
              ∃ x : Fin n → ℤ, x ≠ 0 ∧ ∀ i : Fin n,
                |∑ j : Fin n, L i j * (x j : ℝ)| < c i := by
  sorry

end OMA.S_minkowski_product_linear_forms
