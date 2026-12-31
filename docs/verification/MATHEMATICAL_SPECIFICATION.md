# OSC-08 — Mathematical Specification

**Historical document-level acceptance: RECORDED — R44**
**Historical register provenance: MIXED**
**R72 candidate provenance: RECONSTRUCTED**
**Historical exact accepted-version authentication: NOT ESTABLISHED**
**Repository application status: NOT APPLIED**
**Proposal provenance: RECONSTRUCTED**

## Documented Mathematical Target

```lean
theorem sum_first_n_odds (n : ℕ) :
    ∑ k ∈ Finset.range n, (2 * k + 1) = n ^ 2
```

The variable `n` is a natural number. `Finset.range n` indexes `k` from `0` through `n - 1`; the summand `2 * k + 1` is the positive odd number at that index. The right-hand side is `n ^ 2` in the natural-number type.

This is the documented target, not a claim that the current source declaration was inspected. Any source comparison requires separate, explicit, narrowly scoped authorization. Do not silently change its name, type, assumptions, index range, summand, or result.

## Proof Status

Structural induction is a principal proof candidate, not an established proof. Finite examples may refute a claim but cannot establish the universal theorem. No Lean compilation, proof verification, axiom review, or fresh validation is claimed.

## Project Status and Safeguards

Readiness is **BLOCKED**. Stage 6Q is the authoritative long-term pause; Stage 6R is planning-only; Stage 5V remains unresolved. No implementation, execution, validation, or proof verification is authorized. Human approval is required separately for each otherwise permissible operation. `.lake/` and build artifacts are absolutely prohibited. Denials must not be bypassed. Historical and current evidence must remain distinct.
