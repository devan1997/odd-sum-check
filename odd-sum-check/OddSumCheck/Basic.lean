module

import Mathlib

/-!
# Odd Sum Verification

We prove that the sum of the first n positive odd
numbers is equal to n squared.
-/

/-- The sum of the first n positive odd integers is n². -/
theorem sum_first_n_odds (n : ℕ) :
    ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2 := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      rw [Finset.sum_range_succ]
      rw [ih]
      ring
