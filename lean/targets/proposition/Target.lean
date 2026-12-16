import Mathlib

def wishpool_target_prop : Prop :=
  Set.Infinite {p : ℕ | ∃ hp : Nat.Prime p,
    letI : Fact (Nat.Prime p) := ⟨hp⟩
    Odd p ∧ ¬ p ∣ Fintype.card (ClassGroup (NumberField.RingOfIntegers (CyclotomicField p ℚ)))}
