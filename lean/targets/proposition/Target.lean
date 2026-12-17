import Mathlib

private def isPositiveSumOfTwoSquares (n : ℕ) : Prop :=
  0 < n ∧ ∃ x y : ℤ, (n : ℤ) = x ^ 2 + y ^ 2

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, 1 ≤ N ∧ ∀ n : ℕ, N ≤ n →
      ∃ m : ℕ, isPositiveSumOfTwoSquares m ∧ n < m ∧
        (m : ℝ) < (n : ℝ) + Real.rpow (n : ℝ) ε
