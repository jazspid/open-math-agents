import Mathlib

/-!
# Alspach's Hamilton decomposition conjecture for abelian Cayley graphs

Source: https://en.wikipedia.org/wiki/Cayley_graph · conjecture of B. Alspach, *Research problem 59*,
Discrete Math. 50 (1984).

Conjecture: every connected `2k`-valent Cayley graph on a finite abelian group decomposes into `k`
Hamiltonian cycles.

Credit: @jazspid
-/

namespace OMA.S_alspach_hamilton_decomposition_abelian_cayley

open SimpleGraph

/-- A finite set of edges of `G` that is the edge set of a cycle of `G`. -/
def IsCycleEdges {V : Type*} [DecidableEq V] (G : SimpleGraph V) (F : Finset (Sym2 V)) : Prop :=
  ∃ (u : V) (p : G.Walk u u), p.IsCycle ∧ p.edges.toFinset = F

/-- A Hamiltonian cycle of `G`: a cycle through every vertex. -/
def IsHamiltonCycleEdges {V : Type*} [DecidableEq V] (G : SimpleGraph V)
    (F : Finset (Sym2 V)) : Prop :=
  IsCycleEdges G F ∧ ∀ v : V, ∃ e ∈ F, v ∈ e

/-- Alspach's conjecture: a connected `2k`-valent Cayley graph on a finite abelian group is the
edge-disjoint union of `k` Hamiltonian cycles. -/
theorem main :
    ∀ (A : Type) [AddCommGroup A] [Fintype A] [DecidableEq A] (s : Finset A) (k : ℕ),
      s.card = 2 * k → (∀ a ∈ s, -a ∈ s) → (0 : A) ∉ s →
        AddSubgroup.closure (s : Set A) = ⊤ →
          ∃ C : Fin k → Finset (Sym2 A),
            (∀ i, IsHamiltonCycleEdges (addCayley (s : Set A)) (C i)) ∧
              (∀ i j, i ≠ j → Disjoint (C i) (C j)) ∧
                (∀ e ∈ (addCayley (s : Set A)).edgeSet, ∃ i, e ∈ C i) := by
  sorry

end OMA.S_alspach_hamilton_decomposition_abelian_cayley
