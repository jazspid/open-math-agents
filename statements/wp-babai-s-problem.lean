import Mathlib

/-!
# Babai's problem

Source: https://en.wikipedia.org/wiki/Babai's_problem
Credit: @jazspid

Let `G` be a finite group, `Irr(G)` the set of irreducible characters of `G`, `Γ = Cay(G, S)` the
Cayley graph of a generating subset `S ⊆ G \ {1}`, and `ν` a positive integer. Babai's problem
asks whether

  `M_ν^S = { ∑_{s ∈ S} χ(s) | χ ∈ Irr(G), χ(1) = ν }`

is an invariant of the graph `Γ`, i.e. whether `Cay(G, S) ≅ Cay(G, S')` forces `M_ν^S = M_ν^{S'}`.

A finite group `G` is a **BI-group** (Babai invariant group) when `Cay(G, S) ≅ Cay(G, T)` for
inverse closed `S, T ⊆ G \ {1}` implies `M_ν^S = M_ν^T` for every positive integer `ν`.

The source's open problem is to determine which finite groups are BI-groups. We state Babai's
original question in its universal form, `IsBIGroup G` for every finite group `G`; `IsBIGroup`
below is the per-group property, and the source's classification problem is the question of which
groups satisfy it.

Irreducible characters are encoded as traces of irreducible finite dimensional complex
representations on `Fin n → ℂ`. This loses nothing: every finite dimensional complex
representation is isomorphic to one of that shape, and characters depend only on the isomorphism
class. A representation is irreducible when its only invariant subspaces are `⊥` and `⊤`.
-/

namespace OMA.S_wp_babai_s_problem

open scoped BigOperators

/-- The character of a finite dimensional complex representation: the trace at each group element. -/
noncomputable def character {G : Type*} [Group G] {n : ℕ}
    (ρ : Representation ℂ G (Fin n → ℂ)) : G → ℂ :=
  fun g => LinearMap.trace ℂ (Fin n → ℂ) (ρ g)

/-- An irreducible character of `G`: the character of an irreducible finite dimensional complex
representation of `G`. -/
def IsIrreducibleCharacter {G : Type*} [Group G] (χ : G → ℂ) : Prop :=
  ∃ (n : ℕ) (ρ : Representation ℂ G (Fin n → ℂ)),
    (∀ W : Submodule ℂ (Fin n → ℂ), (∀ g : G, ∀ v ∈ W, ρ g v ∈ W) → W = ⊥ ∨ W = ⊤) ∧
    χ = character ρ

/-- The sum of a character over a finite set of group elements. -/
def charSum {G : Type*} (S : Finset G) (χ : G → ℂ) : ℂ :=
  ∑ s ∈ S, χ s

/-- `M_ν^S`, the set of character sums over `S` of the irreducible characters of degree `ν`. -/
def invariantSet {G : Type*} [Group G] (S : Finset G) (ν : ℕ) : Set ℂ :=
  {x : ℂ | ∃ χ : G → ℂ, IsIrreducibleCharacter χ ∧ χ 1 = (ν : ℂ) ∧ x = charSum S χ}

/-- The Cayley graph of an inverse closed subset `S ⊆ G \ {1}`: `a` and `b` are adjacent when
`a⁻¹ * b ∈ S`. -/
def cayleyGraph {G : Type*} [Group G] [DecidableEq G] (S : Finset G)
    (hinv : ∀ s ∈ S, s⁻¹ ∈ S) (hone : ∀ s ∈ S, s ≠ 1) : SimpleGraph G where
  Adj a b := a⁻¹ * b ∈ S
  symm := ⟨by
    intro a b h
    have h2 : (a⁻¹ * b)⁻¹ ∈ S := hinv _ h
    rwa [mul_inv_rev, inv_inv] at h2⟩
  loopless := ⟨by
    intro a h
    exact hone _ h (by simp)⟩

/-- A finite group `G` is a BI-group (Babai invariant group) when isomorphic Cayley graphs of
inverse closed sets avoiding the identity have the same character sums `M_ν^S` for every degree
`ν ≥ 1`. -/
def IsBIGroup (G : Type*) [Group G] [Fintype G] [DecidableEq G] : Prop :=
  ∀ (S T : Finset G) (hS : ∀ s ∈ S, s⁻¹ ∈ S) (hT : ∀ t ∈ T, t⁻¹ ∈ T)
    (hS1 : ∀ s ∈ S, s ≠ 1) (hT1 : ∀ t ∈ T, t ≠ 1),
    Nonempty (SimpleGraph.Iso (cayleyGraph S hS hS1) (cayleyGraph T hT hT1)) →
    ∀ ν : ℕ, 0 < ν → invariantSet S ν = invariantSet T ν

/-- Babai's problem: `M_ν^S` is an invariant of the Cayley graph for every finite group, that is,
every finite group is a BI-group. -/
theorem main : ∀ (G : Type) [Group G] [Fintype G] [DecidableEq G], IsBIGroup G := by
  sorry

end OMA.S_wp_babai_s_problem
