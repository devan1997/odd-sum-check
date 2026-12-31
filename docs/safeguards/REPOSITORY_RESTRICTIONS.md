# OSC-12 — Repository Restrictions

**Historical document-level acceptance: RECORDED — R58**
**R75 revision acceptance: RECORDED**
**Historical register provenance: MIXED**
**R72 candidate provenance: RECONSTRUCTED**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Scope and Approval

No repository operation is authorized by this document. Every otherwise permissible read or write requires new, explicit, narrowly scoped human authorization for the exact operation. Approval for one operation does not authorize another. No standing repository-write permission exists.

## Denials and Material Difference

When a search, access request, inspection, or operation is denied, stop that activity and preserve the existing state. Do not retry or rephrase the request, use another tool, agent, API, command, search scope, workflow, or indirect route to obtain substantially the same restricted result. A request is not materially different merely because its wording, tool, method, scope description or execution route has changed; its substance and intended result must be assessed. A new request may be considered only when it is materially different, explicitly authorized within a narrow scope, and consistent with all applicable safeguards. No alternative route or approval may access `.lake/` or build artifacts; those restrictions are absolute and non-overridable.

## Absolute Prohibitions

Never access `.lake/` or build artifacts. This includes inspection, enumeration, copying, hashing, use, modification, cleanup, deletion, restoration, and replacement. No approval overrides this prohibition.

Do not modify source or configuration, switch branches, perform Git operations, run builds/tests/Lean/Lake, resolve dependencies, dispatch CI, alter permissions, publish, migrate accounts, or handle authentication unless separately and explicitly authorized where permissible. Preserve user, untracked, and ignored files.

## Historical and Current Evidence

Historical reports do not establish current repository state. Report unobserved values as **UNKNOWN**. Do not claim repository application, theorem verification, or validation without fresh authorized evidence.
