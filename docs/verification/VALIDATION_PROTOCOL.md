# OSC-10 — Validation Protocol

**Historical document-level acceptance: RECORDED — R50**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Authorization Gate

No Lean, Lake, build, test, dependency-resolution, validation, or CI operation is currently authorized. Each otherwise permissible operation requires separate, explicit, narrowly scoped human approval. This protocol grants no standing execution permission.

Never access `.lake/` or build artifacts, even if a validation command would normally require them. If a proposed check would access or use those resources, do not run it.

## Evidence Record

For an authorized check, report only what was actually performed and record:

- full Git SHA, or **UNKNOWN** if not separately authorized and measured;
- Lean version, or **not measured**;
- Mathlib revision, or **NOT ESTABLISHED**;
- exact command, or **not executed**;
- exit code, or **N/A**;
- verification date in UTC, or **not recorded**;
- evidence classification: fresh, historical, or unverified.

Never attribute historical output to current state. A timeout is unresolved, not success or disproof. Do not claim theorem correctness from compilation alone or finite testing.

## Proof and Axiom Checks

If separately authorized and permissible, distinguish compilation from semantic review and report the exact theorem, diagnostics, goals, and axiom output. Do not claim Lean-checked or axiom-reviewed unless those checks were actually performed under authorization. No project axioms or prohibited proof escapes are allowed.
