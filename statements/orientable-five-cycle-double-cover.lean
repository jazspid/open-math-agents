import Mathlib

/-!
# The orientable 5-cycle double cover conjecture

Source: https://en.wikipedia.org/wiki/Cycle_double_cover · conjectured by B. Alspach, L. Goddyn and
C.-Q. Zhang (1994), after Archdeacon (1984) and Jaeger (1988).

Conjecture: every bridgeless graph has five even subgraphs covering every edge exactly twice, which
can be oriented so that each is balanced (as many edges enter a vertex as leave it) and the two
subgraphs containing a given edge traverse it in opposite directions.

Credit: @jazspid
-/

namespace OMA.S_orientable_five_cycle_double_cover

open SimpleGraph

/-- `F` is an even subgraph of `G`: a set of edges of `G` in which every vertex has even degree. -/
def IsEvenEdgeSet {V : Type*} [DecidableEq V] (G : SimpleGraph V) (F : Finset (Sym2 V)) : Prop :=
  (∀ e ∈ F, e ∈ G.edgeSet) ∧ ∀ v : V, Even (F.filter (fun e => v ∈ e)).card

/-- `dir` orients the edges of `F` (each edge is sent to its ordered pair of endpoints). -/
def Orients {V : Type*} [DecidableEq V] (F : Finset (Sym2 V)) (dir : Sym2 V → V × V) : Prop :=
  ∀ e ∈ F, s((dir e).1, (dir e).2) = e

/-- The orientation `dir` of `F` is balanced: as many edges enter any vertex as leave it. -/
def IsBalanced {V : Type*} [DecidableEq V] (F : Finset (Sym2 V)) (dir : Sym2 V → V × V) : Prop :=
  ∀ v : V,
    (F.filter (fun e => (dir e).2 = v)).card = (F.filter (fun e => (dir e).1 = v)).card

/-- The orientable 5-cycle double cover conjecture. -/
theorem main :
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      (∀ e ∈ G.edgeSet, ¬ G.IsBridge e) →
        ∃ (C : Fin 5 → Finset (Sym2 V)) (dir : Fin 5 → Sym2 V → V × V),
          (∀ i, IsEvenEdgeSet G (C i)) ∧
            (∀ i, Orients (C i) (dir i) ∧ IsBalanced (C i) (dir i)) ∧
              (∀ e ∈ G.edgeSet, (Finset.univ.filter (fun i => e ∈ C i)).card = 2) ∧
                (∀ e ∈ G.edgeSet, ∀ i j : Fin 5, i ≠ j → e ∈ C i → e ∈ C j →
                  (dir i e).1 = (dir j e).2) := by
  sorry

end OMA.S_orientable_five_cycle_double_cover
