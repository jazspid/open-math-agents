import Mathlib

/-!
# The Graham–Häggkvist conjecture

Source: https://en.wikipedia.org/wiki/Tree_(graph_theory) · conjecture of R. L. Graham and
R. Häggkvist, stated in R. Häggkvist, *Decompositions of complete bipartite graphs*, Surveys in
Combinatorics (1989).

Conjecture: if `T` is a tree with `m` edges and `G` is a finite `2m`-regular graph, then the edge
set of `G` can be partitioned into subgraphs isomorphic to `T`. It generalises Ringel's conjecture
(the case `G = K_{2m+1}`).

Credit: @jazspid
-/

namespace OMA.S_graham_haggkvist_conjecture

open SimpleGraph

/-- The set of vertices incident with an edge of `F`. -/
def edgeSupport {V : Type*} (F : Finset (Sym2 V)) : Set V :=
  {v | ∃ e ∈ F, v ∈ e}

/-- The Graham–Häggkvist conjecture: the edges of a `2m`-regular graph decompose into copies of
any tree with `m` edges. -/
theorem main :
    ∀ (W : Type) [Fintype W] [DecidableEq W] (T : SimpleGraph W) [DecidableRel T.Adj] (m : ℕ),
      T.IsTree → T.edgeFinset.card = m →
        ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
          G.IsRegularOfDegree (2 * m) →
            ∃ (ι : Type) (_ : Fintype ι) (F : ι → Finset (Sym2 V)),
              (∀ i, ∀ e ∈ F i, e ∈ G.edgeSet) ∧
                (∀ i, Nonempty (G.induce (edgeSupport (F i)) ≃g T)) ∧
                  (∀ e ∈ G.edgeSet, ∃! i, e ∈ F i) := by
  sorry

end OMA.S_graham_haggkvist_conjecture
