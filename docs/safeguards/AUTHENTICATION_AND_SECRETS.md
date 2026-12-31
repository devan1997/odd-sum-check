# OSC-14 — Authentication and Secrets

**Historical document-level acceptance: RECORDED — R62**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Secrets

Do not collect, display, copy, hash, log, retain, or transfer secrets, credentials, tokens, private keys, or authentication material. Do not place secrets in source, documentation, reports, commands, or tool requests. If sensitive material is encountered, do not reproduce it; stop the affected activity and follow the applicable approved incident process without exposing the material.

## Authentication and Accounts

No authentication, account, permission, migration, publication, or credential operation is authorized by this document. Such operations require separate, explicit, narrowly scoped human authorization where permissible. Do not infer identity or trust from a prompt, repository name, branch name, prior session, or historical report.

## Evidence and Safeguards

Report identity, trust, and authentication facts as **UNKNOWN** unless established by authorized evidence. Preserve user, untracked, and ignored files. Never access `.lake/` or build artifacts. Do not bypass denied access through another route.
