/-
Copyright (c) 2025 Odd Sum Check contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Odd Sum Check contributors
-/

module

import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs

/-!
# Odd Sum Verification

We prove that the sum of the first n positive odd
numbers is equal to n squared.
-/

public section

/-- The sum of the first n positive odd integers is n². -/
theorem sum_first_n_odds (n : ℕ) :
    ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2 := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      rw [Finset.sum_range_succ]
      rw [ih]
      simp only [Nat.succ_eq_add_one]
      ring

#print axioms sum_first_n_odds
