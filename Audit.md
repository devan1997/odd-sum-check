# Odd Sum Check — Verification Audit

## Current verification status — Stage 6T-R18

Status snapshot (2026-12-31; source commit `3093406d5fc84c1b6cc1dadb4d92f094a4a5cff0`):

- **Source creation:** VERIFIED — the target commit and file were observed through read-only GitHub API requests.
- **Exact source identity:** VERIFIED — `OddSumCheck/Basic.lean`, blob `fbcd466e776327c72086b71b9452e41ac234e0de`.
- **Mathematical correctness:** MATHEMATICALLY VERIFIED — independent induction establishes the base case, successor decomposition, and identity `n² + 2n + 1 = (n + 1)²`. This is not Lean compiler evidence.
- **Lean tactic analysis:** completed as structural analysis; it does not establish compilation or kernel acceptance.
- **Lean environment identification:** VERIFIED from project metadata — `leanprover/lean4:v4.38.0-rc2`; Mathlib revision `3b556f815b813d7d43e156c4ffc2c07abb413ce0`.
- **Lean compilation:** BLOCKED BY RESTRICTION — no Lean, Lake, build, test, CI, or dependency-resolution command was executed.
- **Lean kernel acceptance:** NOT ESTABLISHED — no compiler/kernel output exists.
- **Overall formal verification:** INCOMPLETE.

The absolute prohibition on accessing `.lake/` and build artifacts remains in force. Project metadata places Lake state and package dependencies under `.lake`, so no alternate environment, workspace, clone, or workflow may be used to bypass that restriction. Mathematical verification and source inspection must not be represented as Lean compilation or kernel acceptance.

## 1. Research objective
Prove that the sum of the first n positive
odd integers equals n squared.

## 2. Formal verification
- [ ] Lean 4 compilation successful
- [ ] Mathlib dependency loaded
- [ ] Theorem accepted by Lean
- [ ] No remaining proof goals

## 3. Proof integrity
- [ ] No sorry
- [ ] No admit
- [ ] No unverified axioms introduced
- [ ] No circular reasoning in the mathematical argument

## 4. Computational verification
- [ ] Python tests executed
- [ ] All test cases passed
- [ ] Results reproducible

## 5. Reproducibility
- [ ] Lean version recorded
- [ ] Mathlib dependency version pinned
- [ ] lake-manifest.json retained
- [ ] Source files committed to GitHub

## 6. Final conclusion

The theorem is mathematically established by
induction and formally verified if the Lean
build completes successfully.

Python tests provide supplementary evidence.
They are not a substitute for formal proof.