# OSC-09 — Proof Integrity

**Historical document-level acceptance: RECORDED — R48**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Theorem Integrity

Preserve the documented target exactly unless a separately authorized source inspection establishes a discrepancy and the human resolves it:

```lean
theorem sum_first_n_odds (n : ℕ) :
    ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2
```

Do not weaken, strengthen, specialize, generalize, or otherwise change the theorem merely to make a proof compile. State assumptions, domains, definitions, and implicit elaboration choices.

## Prohibited Shortcuts

Do not add project axioms or use `sorry`, `admit`, `sorryAx`, or equivalent escapes. Report transitive foundational axioms accurately; do not call a proof axiom-free when that has not been established.

## Proof Review

Independently examine the theorem meaning, base case, induction step, index bounds, boundary cases, and logical implications. A successful compile alone does not establish that the intended theorem was formalized or proved correctly. Distinguish conjecture, informal argument, checked proof, and axiom review.

## Authorization and Evidence

No implementation, execution, validation, or proof verification is currently authorized. Each otherwise permissible operation requires separate, explicit, narrowly scoped human approval. Never access `.lake/` or build artifacts; these prohibitions are absolute. Do not bypass denied operations. Preserve historical evidence as historical and report missing current evidence as **UNKNOWN** or **NOT VERIFIED**.
