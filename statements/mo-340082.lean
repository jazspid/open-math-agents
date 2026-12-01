import Mathlib

/-!
# The Dinitz conjecture on list-colouring the grid

Source: https://en.wikipedia.org/wiki/List_coloring · conjectured by J. Dinitz (1979), proved by
F. Galvin (1995); discussed on MathOverflow (mo-340082).

Statement: given an `n × n` array in which every cell carries a list of `n` colours, there is a
choice of one colour per cell from its list so that no two cells in the same row or column share a
colour.

Credit: @jazspid
-/

namespace OMA.S_mo_340082

/-- The Dinitz conjecture: an `n × n` array of `n`-element colour lists can be properly coloured. -/
theorem main :
    ∀ (n : ℕ) (L : Fin n → Fin n → Finset (Fin n)),
      (∀ i j, (L i j).card = n) →
        ∃ c : Fin n → Fin n → Fin n,
          (∀ i j, c i j ∈ L i j) ∧
            (∀ i j j', j ≠ j' → c i j ≠ c i j') ∧
              (∀ i i' j, i ≠ i' → c i j ≠ c i' j) := by
  sorry

end OMA.S_mo_340082
