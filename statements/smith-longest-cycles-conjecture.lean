import Mathlib

/-!
# Smith's longest-cycles conjecture

Source: https://en.wikipedia.org/wiki/Cycle_(graph_theory) · posed by S. Smith, recorded by
M. Grötschel, *On intersections of longest cycles*, in Graph Theory and Combinatorics
(Academic Press, 1984).

Conjecture: for every `k ≥ 2`, any two longest cycles of a `k`-connected graph have at least
`k` vertices in common. The complete bipartite graph `K_{k,n-k}` (with `n ≥ 3k`) shows that the
bound is sharp.

Credit: @jazspid
-/

namespace OMA.S_smith_longest_cycles_conjecture

open SimpleGraph

/-- `G` is `k`-vertex-connected: deleting fewer than `k` vertices leaves a connected graph
(or one with at most a single vertex). -/
def IsKVertexConnected {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ S : Finset V, S.card < k →
    (G.induce (Sᶜ : Set V)).Preconnected ∨ Subsingleton (Sᶜ : Set V)

/-- A finite vertex set spanning a cycle of `G`: the subgraph induced on it is a cycle graph. -/
def IsCycleSet {V : Type*} (G : SimpleGraph V) (C : Finset V) : Prop :=
  Nonempty (G.induce (C : Set V) ≃g SimpleGraph.cycleGraph C.card)

/-- A longest cycle of `G`: a cycle whose vertex set is of maximum cardinality. -/
def IsLongestCycle {V : Type*} (G : SimpleGraph V) (C : Finset V) : Prop :=
  IsCycleSet G C ∧ ∀ D : Finset V, IsCycleSet G D → D.card ≤ C.card

/-- Smith's conjecture: two longest cycles of a `k`-connected graph share at least `k` vertices. -/
theorem main :
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℕ), 2 ≤ k →
      IsKVertexConnected G k →
        ∀ C₁ C₂ : Finset V, IsLongestCycle G C₁ → IsLongestCycle G C₂ →
          k ≤ (C₁ ∩ C₂).card := by
  sorry

end OMA.S_smith_longest_cycles_conjecture
