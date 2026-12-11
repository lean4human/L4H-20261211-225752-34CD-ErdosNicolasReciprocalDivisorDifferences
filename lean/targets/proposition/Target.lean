import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5040 < n →
    (Finset.sum n.divisors fun d =>
      Finset.sum n.divisors fun e =>
        if d < e then ((e - d : ℕ) : ℚ)⁻¹ else 0) < (n.divisors.card : ℚ)
