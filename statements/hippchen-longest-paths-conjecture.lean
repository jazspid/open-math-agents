import Mathlib

/-!
# Hippchen's longest-paths conjecture

Source: https://en.wikipedia.org/wiki/Path_(graph_theory) · conjecture of T. Hippchen,
*Intersections of longest paths and cycles*, M.S. thesis, Georgia State University, 2008.

Conjecture: if `G` is a `k`-connected graph, then any two longest paths of `G` have at least `k`
vertices in common. The complete bipartite graph `K_{k,2k+2}` shows that this would be tight.

Credit: @jazspid
-/

namespace OMA.S_hippchen_longest_paths_conjecture

open SimpleGraph

/-- `G` is `k`-vertex-connected: deleting fewer than `k` vertices leaves a connected graph
(or one with at most a single vertex). -/
def IsKVertexConnected {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ S : Finset V, S.card < k →
    (G.induce (Sᶜ : Set V)).Preconnected ∨ Subsingleton (Sᶜ : Set V)

/-- A finite vertex set spanning a path of `G`: the subgraph induced on it is a path graph. -/
def IsPathSet {V : Type*} (G : SimpleGraph V) (P : Finset V) : Prop :=
  Nonempty (G.induce (P : Set V) ≃g SimpleGraph.pathGraph P.card)

/-- A longest path of `G`: a path whose vertex set is of maximum cardinality. -/
def IsLongestPath {V : Type*} (G : SimpleGraph V) (P : Finset V) : Prop :=
  IsPathSet G P ∧ ∀ Q : Finset V, IsPathSet G Q → Q.card ≤ P.card

/-- Hippchen's conjecture: two longest paths of a `k`-connected graph share at least `k` vertices. -/
theorem main :
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℕ), 2 ≤ k →
      IsKVertexConnected G k →
        ∀ P₁ P₂ : Finset V, IsLongestPath G P₁ → IsLongestPath G P₂ →
          k ≤ (P₁ ∩ P₂).card := by
  sorry

end OMA.S_hippchen_longest_paths_conjecture
