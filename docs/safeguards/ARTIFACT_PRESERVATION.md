# OSC-13 — Artifact Preservation

**Historical document-level acceptance: RECORDED — R60**
**R75 revision acceptance: RECORDED**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Absolute Artifact Prohibition

Never access `.lake/` or build artifacts for any purpose. Do not inspect, enumerate, copy, hash, use, modify, clean, delete, restore, or replace them. These restrictions are absolute and cannot be overridden by human approval or an alternate route.

A denial concerning `.lake/` or build artifacts must not be bypassed by using another tool, agent, API, command, workflow, search scope, or indirect method. These resources remain prohibited regardless of whether a different route is proposed or authorized.

## Preserve Repository State

Do not clean, reset, restore, delete, or remove unrelated files. Preserve user changes and untracked and ignored files. No repository write is authorized by this document; each otherwise permissible operation requires separate, explicit, narrowly scoped human approval.

## Evidence

Do not infer that artifacts exist or that a build or validation succeeded. Historical evidence must not be represented as fresh. A timeout or unavailable artifact is not a pass or disproof.
