# OSC-05 — `docs/project/workflow/STAGED_WORKFLOW.md`

**Current proposal status: PENDING HUMAN REVIEW**  
**Historical document-level acceptance: RECORDED — see the historical acceptance checkpoint below.**  
**Historical exact accepted-version authentication: NOT ESTABLISHED.**  
**Repository application status: NOT APPLIED.**  
**Provenance: RECONSTRUCTED**

# Staged Workflow

## Purpose

This workflow describes the authorized planning boundary for the odd-sum-check project.

It is reconstructed from the available project context and does not establish new approvals or authorizations.

## Control Status

- Overall readiness: **BLOCKED**
- Authoritative long-term pause: **Stage 6Q**
- Planning-only reopening: **Stage 6R**
- Trust/workspace identity blocker: **Stage 5V, unresolved**
- Implementation authorization: **NONE**
- Execution authorization: **NONE**
- Human approval authority: **EXCLUSIVE**

## Mathematical Target

Preserve this exact declaration:

```lean
theorem sum_first_n_odds (n : ℕ) :
    ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2
```

The theorem concerns natural numbers. `Finset.range n` contains `0` through `n - 1`.

Structural induction is the principal proof candidate. It is not an assertion that the theorem is proven.

## Absolute Restrictions

The following restrictions are permanent and cannot be overridden:

1. No access to `.lake/`, including inspection, enumeration, copying, hashing, modification, cleanup, deletion, restoration, or replacement.
2. No access to build artifacts, including inspection, enumeration, copying, hashing, modification, cleanup, deletion, restoration, or replacement.

These restrictions remain absolute even if another project operation is separately approved in the future.

## Currently Unauthorized Operations

Under the present project status, the following operations are unauthorized:

- Source or configuration modifications.
- Git operations, including commits, pushes, pull requests, merges, and branch changes.
- Builds, tests, Lean or Lake execution.
- Dependency resolution.
- CI dispatch or workflow modification.
- Repository permission changes.
- Publication operations.
- Account or migration operations.
- Secret collection or transfer.

## Permission and Approval Rule

Stage 6R permits planning only. Discussing documentation, drafting proposed text in conversation, and reviewing proposed text are planning activities; none authorizes creating or modifying repository files. A repository write is a separate operation and requires new, explicit, narrowly scoped human approval. Approval for one operation does not authorize another. Every proposed or approved operation remains subject to all existing safeguards, including the absolute `.lake/` and build-artifact restrictions. Listing documentation as a planning activity does not grant write permission.

Any future consideration of an unauthorized operation requires:

1. A new explicit, narrowly scoped human request.
2. Appropriate independent review.
3. Separate human approval for the operation.
4. Verification that the requested operation does not conflict with an absolute restriction.

A general approval must not authorize multiple operations.

Approval for one source, Git, build, Lean, publication, permission, account, or other operation does not authorize another operation.

Absolute restrictions on `.lake/` and build artifacts cannot be overridden by any later approval.

## Planning-Only Workflow

### Phase 1 — Context and Authority Review

- Identify the exact source declaration.
- Record assumptions, domains, indexing, and elaboration choices.
- Recheck the theorem against the task request.
- Separate established facts from conjecture or informal reasoning.
- Do not infer repository state or validation results.

### Phase 2 — Research and Strategy Planning

Permitted planning work may include:

- studying relevant definitions;
- comparing structural-induction approaches;
- formulating exact intermediate lemma statements;
- identifying missing prerequisites;
- recording failed or alternative strategies;
- distinguishing conjecture, informal argument, Lean-checked claims, axiom review, and computational testing.

Planning itself does not authorize implementation or execution.

### Phase 3 — Review and Operation-Specific Approval

Before considering implementation or execution, an explicit human request must narrowly identify the proposed operation.

The request must receive appropriate independent review and separate human approval.

This workflow does not currently grant any such approval.

### Phase 4 — Approved Implementation

Implementation may begin only after a separate, operation-specific approval.

If implementation is later approved, the Lean implementer must preserve:

- the exact theorem statement;
- natural-number assumptions;
- existing repository behavior;
- no weakened theorem;
- no project axioms;
- no `sorry`, `admit`, or equivalent escape.

No implementation is authorized by this document.

### Phase 5 — Verification

Verification may occur only after a separate, operation-specific approval and may not conflict with the absolute restrictions.

Fresh verification must record:

- full Git SHA;
- Lean version or **not measured**;
- Mathlib revision or **not established**;
- exact command or **not executed**;
- exit code or **N/A**;
- verification date in UTC or **not recorded**;
- evidence classification as fresh, historical, or unverified.

No verification result is claimed in this document.

### Phase 6 — Independent Review

A separate review should check:

- theorem meaning and exact declaration;
- natural-number domain;
- index bounds;
- induction base and step;
- logical implications;
- boundary cases;
- any `sorry` or prohibited shortcut;
- compilation versus intended mathematical meaning;
- assumptions and axiom dependencies.

Compilation alone does not prove semantic correctness.

## Human Review State

A proposal remains **PENDING HUMAN REVIEW** until the human makes an explicit decision on its exact text. Presentation or creation alone does not constitute acceptance. Once accepted, its documentation-level acceptance must be recorded separately from historical accepted-version authentication and repository application status.

## Acceptance and Version Identity

Historical document-level acceptance checkpoint: **R32**. R76 records this historical checkpoint. Historical exact accepted-version authentication remains **NOT ESTABLISHED**. The repository text reported in R80/R83 and this proposal are not claimed to be the exact text accepted at that checkpoint. Repository application status is **NOT APPLIED**.
