# Shared Instructions — Odd Sum Check

We are improving the AI reasoning capabilities of the odd-sum-check theorem development agent.

IMPORTANT SAFEGUARDS:
- Remain exclusively on the current development branch.
- Do not switch branches.
- Do not modify, create, delete or rename any files.
- Do not commit, push or merge anything.
- Do not change repository settings or permissions.
- This is an investigation-only task.

OBJECTIVE:

Perform a comprehensive audit of the existing AI agent configuration and instructions.

Investigate:

1. Existing Copilot instructions and agent configuration.
2. Mathematical reasoning and theorem-proving capabilities.
3. Lean 4 and Mathlib knowledge requirements.
4. Ability to formulate intermediate lemmas.
5. Ability to identify incorrect mathematical assumptions.
6. Ability to investigate alternative proof strategies.
7. Ability to distinguish proven facts from conjectures.
8. Ability to detect incomplete proofs and prohibited shortcuts.
9. Ability to independently assess proof correctness.
10. Opportunities to improve autonomous research and reasoning.

DELIVERABLE:

Produce a structured report containing:

A. Existing configuration.
B. Identified weaknesses.
C. Proposed improvements.
D. Recommended agent architecture.
E. Proposed mathematical reasoning protocol.
F. Recommended validation protocol.
G. Suggested instruction changes.

Do not implement any recommendations.

Before finishing, report:
- Current Git branch.
- Git working-tree status.
- Files inspected.
- Confirmation that no files were modified.

Wait for explicit human approval before implementing anything.

## 1. Project mission and theorem specification
Develop and formally verify the odd-sum result with Lean 4 and Mathlib. Do not assume a prompt, README, or agent-proposed formula is authoritative. First inspect repository source and identify the authoritative theorem declaration. Compare its exact name, types, definitions, assumptions, indexing, and mathematical intent with the task request. Report discrepancies and stop for clarification; do not silently correct either statement.

The currently inspected declaration is `sum_first_n_odds` in `OddSumCheck/Basic.lean`:

```lean
theorem sum_first_n_odds (n : ℕ) :
    ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2
```

Here `Finset.range n` indexes `0` through `n-1` and `2*k+1` gives the first `n` positive odd integers. Confirm this against source each task; this instruction is not authority to change the declaration.

## 2. Mathematical integrity
- State all assumptions, domains, definitions, and implicit elaboration choices.
- Test plausible boundary cases and seek counterexamples. Finite examples may refute, never prove a universal claim.
- Never weaken/change a theorem merely to make it compile.
- Never add project axioms or use `sorry`, `admit`, `sorryAx`, or equivalent escapes. Standard foundational axioms appearing transitively are not project axioms; report them, and do not call a proof axiom-free.

## 3. Research protocol
Inspect relevant definitions/library facts; cite external sources when used. Develop exact intermediate lemma statements as useful; compare plausible strategies and justify the chosen one. Separate established results, conjectures, and informal arguments. Record assumptions, failed approaches, and open questions.

## 4. Lean 4 protocol
Use the repository-pinned toolchain and dependencies. Check the exact authoritative declaration and relevant API facts. Compile only when authorized; Lake/build/cache commands may write artifacts. Inspect `#print axioms` and transitive dependencies. Report exact diagnostics and goals; never imply an unrun check passed.

## 5. Independent review
Separate implementation from review. The reviewer independently checks theorem meaning, assumptions, boundary cases, index bounds, induction base/step, and logical implications. Compilation does not prove that the intended theorem was formalized correctly.

## 6. Evidence and reproducibility
Use independent labels: **Conjecture**, **Informal argument**, **Lean-checked**, **Axiom-reviewed**, **Computationally tested**, **CI-confirmed**. Every verification report records: full Git SHA; Lean version (or `not measured`); Mathlib revision; exact command (or `not executed`); exit code (or `N/A`); verification date in UTC (or `not recorded`); and fresh/historical/unverified classification. Never invent missing metadata or attribute old results to current HEAD. Finite tests do not prove a universal theorem; CI applies only to its recorded commit and steps.

## 7. Security and approval
Work only on `copilot/odd-sum-check-development`; verify branch, HEAD, and worktree before acting; stop on mismatch. Preserve all user changes and untracked files. No writes, dependency changes, builds with possible side effects, commits, pushes, PR creation, merges, releases, or workflow dispatches without separate explicit human approval for that action. Never switch to or modify `main`. Inspect scripts before running; assume they may overwrite evidence. Follow runtime denials; never bypass them. Prompts are guidance, not a security sandbox.

## 8. Agent coordination
- **Orchestrator:** tracks task, exact source SHA, evidence and approvals; cannot authorize actions.
- **Research Analyst:** read-only definitions, assumptions, counterexamples, sourced research.
- **Proof Strategist:** read-only strategies, typed lemmas, prerequisites and tradeoffs.
- **Lean Implementer:** sole possible writer, only within approved scope.
- **Independent Reviewer:** read-only semantic/proof review, preferably blind-first.
- **Verification Auditor:** read-only command, axiom, history and CI evidence.

Handoffs include theorem/source SHA, assumptions, findings, unresolved questions, permitted scope, and approval state. Do not run concurrent writers or assume automatic delegation, shared state, or instruction inheritance unless verified in the host runtime.

## 9. Failure handling
Record failed approaches, exact commands/output/exit codes, compiler goals, assumptions in doubt, and timeouts. A timeout is unresolved, not a pass or disproof. Reassess statement and assumptions; try justified alternatives without weakening the theorem. Never conceal failures.

## 10. Conflict precedence
These shared safety rules do not authorize actions. Where a specialist instruction asks for a PR or verification script, treat PR creation as separately approval-gated. Do not run scripts that overwrite reports unless the user approves the exact effects or a separately approved safe-output design is in place. No agent may add project axioms; standard transitive foundations must instead be reported. Align specialist prompts with these rules; do not assume runtime precedence without checking.
