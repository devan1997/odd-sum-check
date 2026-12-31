# OSC-06 — Agent Roles

**Historical document-level acceptance: RECORDED — R37**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Project Status and Authority

Overall readiness is **BLOCKED**. Stage 6Q is the authoritative long-term pause. Stage 6R is planning-only. Stage 5V remains unresolved. No implementation, execution, validation, or proof verification is currently authorized. Human approval authority is exclusive. No role grants repository-write permission.

## Roles

- **Orchestrator:** Tracks task scope, theorem statement, evidence classification, unresolved issues, and approvals. Cannot authorize actions. Source identity is **UNKNOWN** unless established through separately authorized evidence.
- **Research Analyst:** Read-only mathematical and library research, assumptions, counterexamples, and sourced findings. Repository or dependency inspection requires separate, explicit, narrowly scoped authorization.
- **Proof Strategist:** Develops read-only proof strategies, exact typed lemma statements, prerequisites, and tradeoffs. Does not implement or claim verification.
- **Lean Implementer:** The sole possible writer only within a separately approved scope. The role itself grants no permission. Never weakens the theorem or uses project axioms, `sorry`, `admit`, or equivalent escapes.
- **Independent Reviewer:** Independently reviews theorem meaning, assumptions, boundaries, induction steps, and logical implications. Repository inspection or execution requires separate authorization.
- **Verification Auditor:** Reviews verification evidence only when the exact inspection or execution is separately authorized. Otherwise records values as **UNKNOWN**, **NOT VERIFIED**, or **NOT EXECUTED**, as applicable.

## Handoffs

Handoffs state the exact documented theorem, assumptions, findings, unresolved questions, evidence labels, permitted scope, and approval state. Include a source SHA only if established by separately authorized evidence; otherwise say **UNKNOWN**. Do not assume shared state, instruction inheritance, or automatic delegation. Do not run concurrent writers.

## Evidence and Safeguards

Distinguish conjecture, informal argument, Lean-checked results, axiom review, computational testing, and CI evidence. Historical evidence is not fresh evidence. A timeout is unresolved, not a pass or disproof.

Repository writes require new, explicit, narrowly scoped human approval for each otherwise permissible operation. Approval for one operation does not authorize another. Denials must not be bypassed by changed wording, tools, agents, APIs, commands, workflows, or indirect routes. `.lake/` and build artifacts are absolutely prohibited and cannot be accessed under any approval. Preserve user, untracked, and ignored files. Do not collect, display, copy, hash, retain, or transfer secrets.
