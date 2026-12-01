import Mathlib

/-!
# Bondy's small cycle double cover conjecture

Source: https://en.wikipedia.org/wiki/Cycle_double_cover · conjecture of J. A. Bondy, *Small cycle
double covers of graphs*, in Cycles and Rays, NATO ASI Ser. C 301 (1990).

Conjecture: every simple bridgeless graph on `n ≥ 3` vertices has a cycle double cover — a family
of cycles covering every edge exactly twice — consisting of at most `n − 1` cycles.

Credit: @jazspid
-/

namespace OMA.S_bondy_small_cycle_double_cover

open SimpleGraph

/-- A finite set of edges of `G` that is the edge set of a cycle of `G`. -/
def IsCycleEdges {V : Type*} [DecidableEq V] (G : SimpleGraph V) (F : Finset (Sym2 V)) : Prop :=
  ∃ (u : V) (p : G.Walk u u), p.IsCycle ∧ p.edges.toFinset = F

/-- Bondy's conjecture: a bridgeless graph on `n ≥ 3` vertices has a cycle double cover with at
most `n - 1` cycles. -/
theorem main :
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V),
      3 ≤ Fintype.card V →
        (∀ e ∈ G.edgeSet, ¬ G.IsBridge e) →
          ∃ (ι : Type) (_ : Fintype ι) (C : ι → Finset (Sym2 V)),
            Fintype.card ι ≤ Fintype.card V - 1 ∧
              (∀ i, IsCycleEdges G (C i)) ∧
                (∀ e ∈ G.edgeSet, (Finset.univ.filter (fun i => e ∈ C i)).card = 2) := by
  sorry

end OMA.S_bondy_small_cycle_double_cover
