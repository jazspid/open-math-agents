import Mathlib

/-!
# The Zariski cancellation problem in dimension three

Source: https://en.wikipedia.org/wiki/Zariski_cancellation_problem · raised by O. Zariski (1949);
discussed in the literature.

Statement: if a commutative `ℂ`-algebra `A` satisfies `A[X] ≅ ℂ[X,Y,Z]` as `ℂ`-algebras, then
`A ≅ ℂ[X,Y]`. In other words, affine 3-space cannot be cancelled against a line.

Credit: @jazspid
-/

namespace OMA.S_zariski_cancellation_affine_three_space

/-- The Zariski cancellation problem in dimension three. -/
theorem main :
    ∀ (A : Type) [CommRing A] [Algebra ℂ A],
      Nonempty (Polynomial A ≃ₐ[ℂ] MvPolynomial (Fin 3) ℂ) →
        Nonempty (A ≃ₐ[ℂ] MvPolynomial (Fin 2) ℂ) := by
  sorry

end OMA.S_zariski_cancellation_affine_three_space
