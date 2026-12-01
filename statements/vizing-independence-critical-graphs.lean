import Mathlib

/-!
# Vizing's conjecture on independence in Δ-critical graphs

Source: https://en.wikipedia.org/wiki/Vizing%27s_conjecture · conjecture of V. G. Vizing, *Some
unsolved problems in graph theory*, Uspekhi Mat. Nauk 23 (1968).

Conjecture: every Δ-critical graph on `n` vertices has independence number at most `n/2`.
A graph is Δ-critical when it is connected, has chromatic index `Δ + 1`, and deleting any single
edge makes it `Δ`-edge-colourable.

Credit: @jazspid
-/

namespace OMA.S_vizing_independence_critical_graphs

open SimpleGraph

/-- A proper edge colouring of `G` with `m` colours: adjacent edges get different colours. -/
def IsEdgeColoring {V : Type*} (G : SimpleGraph V) (m : ℕ) (c : G.edgeSet → Fin m) : Prop :=
  ∀ e₁ e₂ : G.edgeSet, e₁ ≠ e₂ → (∃ v : V, v ∈ (e₁ : Sym2 V) ∧ v ∈ (e₂ : Sym2 V)) →
    c e₁ ≠ c e₂

/-- The chromatic index of `G`: the least number of colours in a proper edge colouring. -/
noncomputable def chromaticIndex {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {m : ℕ | ∃ c : G.edgeSet → Fin m, IsEdgeColoring G m c}

/-- `G` is `Δ`-critical: connected, of chromatic index `Δ + 1`, and critical for that property. -/
def IsDeltaCritical {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  G.Connected ∧ chromaticIndex G = G.maxDegree + 1 ∧
    ∀ e ∈ G.edgeSet, chromaticIndex (G.deleteEdges {e}) ≤ G.maxDegree

/-- Vizing's conjecture: a `Δ`-critical graph on `n` vertices has independence number at most
`n / 2`. -/
theorem main :
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      IsDeltaCritical G → 2 * G.indepNum ≤ Fintype.card V := by
  sorry

end OMA.S_vizing_independence_critical_graphs
