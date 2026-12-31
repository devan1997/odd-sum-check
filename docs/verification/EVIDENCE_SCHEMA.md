# OSC-11 — Evidence Schema

**Historical document-level acceptance: RECORDED — R52**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Evidence Labels

Use independent labels:

- **Conjecture** — proposed claim not established.
- **Informal argument** — reasoning not checked by Lean.
- **Lean-checked** — the exact Lean command completed successfully for the recorded source state.
- **Axiom-reviewed** — the relevant axiom output and dependencies were inspected.
- **Computationally tested** — finite computational checks were performed; these do not prove a universal claim.
- **CI-confirmed** — the recorded CI run completed for its recorded commit and steps.

Do not use a stronger label than the evidence supports. Historical evidence is not fresh evidence.

## Required Verification Metadata

For any authorized verification report, record:

| Field | Required value or fallback |
|---|---|
| Full Git SHA | Exact value, or **UNKNOWN** if not measured under authorization |
| Lean version | Exact value, or **not measured** |
| Mathlib revision | Exact value, or **NOT ESTABLISHED** |
| Command | Exact command, or **not executed** |
| Exit code | Exact code, or **N/A** |
| UTC date | Recorded date, or **not recorded** |
| Evidence age | Fresh, historical, or unverified |
| Scope | Exact theorem, files, steps, and assumptions actually covered |

Do not invent missing metadata or attribute old output to current state. No validation is currently authorized.

## Safeguards

Never access `.lake/` or build artifacts. Do not bypass denied inspections or operations. A report schema does not authorize the operation needed to fill a field.
