import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.List.Basic

/-- Keep the two specified letters in their original order, with multiplicities. -/
def AdamsonG2.twoProjection {V : Type*} [DecidableEq V] (a b : V) (w : List V) : List V :=
  w.filter fun z => z == a || z == b

/-- Membership in the class represented by two words that are each 2-uniform. -/
def AdamsonG2.InG2 {V : Type*} [DecidableEq V] (G : SimpleGraph V) : Prop :=
  ∃ w v : List V, (∀ z, w.count z = 2) ∧ (∀ z, v.count z = 2) ∧
    ∀ x y, x ≠ y → (G.Adj x y ↔ twoProjection x y w = twoProjection x y v)

/-- The bipartite incidence graph of 24 points and all their subsets. -/
def AdamsonG2.U24 : SimpleGraph (Fin 24 ⊕ Finset (Fin 24)) where
  Adj x y := match x, y with
    | Sum.inl a, Sum.inr s => a ∈ s
    | Sum.inr s, Sum.inl a => a ∈ s
    | _, _ => False
  symm := ⟨by intro x y h; cases x <;> cases y <;> exact h⟩
  loopless := ⟨by intro x; cases x <;> simp⟩

def wishpool_target_prop : Prop :=
  ¬ AdamsonG2.InG2 AdamsonG2.U24
