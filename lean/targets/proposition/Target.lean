import Mathlib.Order.Hom.Basic
import Mathlib.Order.Setoid.Partition
import Mathlib.Order.Hom.Set

universe u v w

/-- An omega-chain carries the induced order of the poset. -/
def SalinasOmegaExtension.IsOmegaChain {P : Type u} [PartialOrder P] (C : Set P) : Prop :=
  Nonempty (ℕ ≃o C)

/-- The disjoint nonempty parts cover the entire poset. -/
def SalinasOmegaExtension.OmegaPartitionable (P : Type u) [PartialOrder P] : Prop :=
  ∃ D : Set (Set P), Setoid.IsPartition D ∧
    ∀ C : Set P, C ∈ D → SalinasOmegaExtension.IsOmegaChain C

/-- An extension contains an order-isomorphic copy of the original poset. -/
def SalinasOmegaExtension.IsExtension (P : Type u) (Q : Type v) [PartialOrder P] [PartialOrder Q] : Prop :=
  Nonempty (P ↪o Q)

/-- Salinas Schmeis, Question 2.32. -/
def wishpool_target_prop : Prop :=
  ∀ (P : Type u) (pOrder : PartialOrder P),
    ∃ (Q : Type v) (qOrder : PartialOrder Q),
      @SalinasOmegaExtension.IsExtension P Q pOrder qOrder ∧
      @SalinasOmegaExtension.OmegaPartitionable Q qOrder ∧
        ∀ (Q' : Type w) (qOrder' : PartialOrder Q'),
          @SalinasOmegaExtension.IsExtension P Q' pOrder qOrder' →
          @SalinasOmegaExtension.OmegaPartitionable Q' qOrder' →
            Nonempty (@OrderEmbedding Q Q' qOrder.toLE qOrder'.toLE)
