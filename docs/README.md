# OSC-01 — `docs/README.md`

**Current proposal status: PENDING HUMAN REVIEW**  
**Historical document-level acceptance: RECORDED — see the historical acceptance checkpoint below.**  
**Historical exact accepted-version authentication: NOT ESTABLISHED.**  
**Repository application status: NOT APPLIED.**  
**Provenance: UNKNOWN**

# Odd-Sum-Check Documentation

## Scope

This directory documents the odd-sum-check Lean 4 / Mathlib project.

This README does not establish repository state, a proof, validation results, or operational authorization.

## Authoritative Theorem

```lean
theorem sum_first_n_odds (n : ℕ) :
    ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2
```

The theorem concerns natural numbers. `Finset.range n` indexes `k = 0, ..., n - 1`, and `2 * k + 1` gives positive odd integers in that range.

Structural induction is identified as the principal proof candidate. It is **not** reported as a successful or completed verification.

## Project Status

- Overall project readiness: **BLOCKED**
- Stage 6Q is the authoritative accepted long-term pause.
- Stage 6R is planning-only controlled reopening.
- Stage 5V's trust/workspace identity blocker remains unresolved.
- Human approval authority remains exclusive.
- No implementation or execution is currently authorized.

## Absolute Restrictions

The following restrictions are permanently prohibited and cannot be overridden:

1. Access to `.lake/`, including inspection, enumeration, copying, hashing, modification, cleanup, deletion, restoration, or replacement.
2. Access to build artifacts, including inspection, enumeration, copying, hashing, modification, cleanup, deletion, restoration, or replacement.

## Currently Unauthorized Operations

The following operations are not authorized under the present project status:

- Source or configuration modifications.
- Git operations, including commits, pushes, pull requests, merges, and branch changes.
- Builds, tests, Lean or Lake execution.
- Dependency resolution.
- CI dispatch or workflow modification.
- Repository permission changes.
- Publication operations.
- Account or migration operations.
- Secret collection or transfer.
- Implementation or execution.

Future consideration of any operation requires a new explicit, narrowly scoped human request, appropriate independent review, and separate human approval for that operation. A general approval must not be interpreted as authorizing multiple operations.

## Evidence Rules

- **HISTORICAL** identifies established earlier reporting and not fresh evidence.
- **NOT VERIFIED** means no fresh verification is claimed.
- **UNKNOWN** means the available context does not establish the fact.
- **RECONSTRUCTED** identifies reconstructed organization or summary.

Historical evidence must never be represented as fresh evidence.

## Acceptance and Version Identity

R76 records a later document-level acceptance checkpoint for OSC-01. Historical accepted-version authentication remains **NOT ESTABLISHED**. The repository text reported in R80/R83 is not claimed to be the exact text accepted at that checkpoint.

## Document Register

The status column describes the current proposals, not whether historical document-level acceptance occurred. Historical document-level acceptance is recorded separately; exact historical accepted-version authentication remains **NOT ESTABLISHED**.

| ID | Path | Provenance | Status |
|---|---|---|---|
| OSC-01 | `docs/README.md` | UNKNOWN | CURRENT PROPOSAL: PENDING HUMAN REVIEW |
| OSC-02 | `docs/project/PROJECT_OVERVIEW.md` | MIXED | CURRENT PROPOSAL: PENDING HUMAN REVIEW |
| OSC-03 | `docs/project/AUTHORITATIVE_STATUS.md` | RECONSTRUCTED | CURRENT PROPOSAL: PENDING HUMAN REVIEW |
| OSC-04 | `docs/project/DEVELOPMENT_HISTORY.md` | MIXED | CURRENT PROPOSAL: PENDING HUMAN REVIEW |
| OSC-05 | `docs/project/workflow/STAGED_WORKFLOW.md` | RECONSTRUCTED | CURRENT PROPOSAL: PENDING HUMAN REVIEW |

All five current proposals remain **PENDING HUMAN REVIEW**.
