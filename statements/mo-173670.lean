import Mathlib

/-!
# The second Hardy–Littlewood conjecture

Source: https://en.wikipedia.org/wiki/Second_Hardy%E2%80%93Littlewood_conjecture · conjectured by
G. H. Hardy and J. E. Littlewood (1923); discussed on MathOverflow (mo-173670).

Conjecture: for `x, y > 2` with `x < y`, one has `π(x + y) - π(y) ≤ π(x)`, where `π` counts primes.

Credit: @jazspid
-/

namespace OMA.S_mo_173670

/-- The second Hardy–Littlewood conjecture. -/
theorem main :
    ∀ x y : ℕ, 2 < x → x < y →
      Nat.primeCounting (x + y) - Nat.primeCounting y ≤ Nat.primeCounting x := by
  sorry

end OMA.S_mo_173670
