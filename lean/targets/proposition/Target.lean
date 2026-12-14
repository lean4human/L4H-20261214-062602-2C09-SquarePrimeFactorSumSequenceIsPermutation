import Mathlib

def greedyDistinctPrimeSum (n : ℕ) : ℕ :=
  ∑ p ∈ n.primeFactors, p

def greedySquareRule (a : ℕ → ℕ) : Prop :=
  a 0 = 1 ∧
    ∀ i : ℕ, IsLeast
      {value | 0 < value ∧ (∀ j ≤ i, a j ≠ value) ∧ IsSquare (greedyDistinctPrimeSum (a i + value))}
      (a (i + 1))

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, greedySquareRule a ∧ ∀ value : ℕ, 0 < value → ∃ i, a i = value
