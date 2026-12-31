# Stage 16 - Read-only Audit Report

## 1. Branch and repository safety confirmation

Fresh `git branch --show-current` returned `copilot/odd-sum-check-development` (exit 0), so the audit proceeded. No branch switch, write, stage, commit, push, PR, merge, or settings operation was performed.

## 2. Current Git state

Fresh status/ref/history/inventory inspection completed with exit 0.

- HEAD: `73cd0ceb563ec4c6b7e70c3682e2caa8aae14c7d`
- Remote development branch: same SHA
- Remote `main`: same SHA at inspection time
- Local `main`: `6cb7490`
- Existing untracked file: `odd-sum-check-verification.tar.gz`
- Existing untracked directory: `verification-logs/`

The existing untracked files and directory were preserved.

## 3. Mathematical correctness

The theorem states:

```lean
forall n : Nat,
  Sum k in Finset.range n, (2 * k + 1) = n ^ 2
```

This is the sum of the first `n` positive odd integers. It is mathematically correct.

- Base case: for `n = 0`, the sum over `Finset.range 0` is empty and equals `0`.
- Successor step: the sum for `n + 1` is the sum for `n` plus `2*n + 1`.
- Induction hypothesis: the sum for `n` equals `n^2`.
- Algebra: `n^2 + 2*n + 1 = (n + 1)^2`.

## 4. Lean proof assessment

The theorem in `OddSumCheck/Basic.lean` uses:

1. natural-number induction,
2. `Finset.sum_range_succ`,
3. rewriting with the induction hypothesis,
4. `ring` to close the successor algebraic identity.

The proof is valid and no hidden assumption or proof escape is visible in the theorem. The general theorem is clear and does not need generalization or simplification.

Declared Lean toolchain:

```text
leanprover/lean4:v4.38.0-rc2
```

The manifest pins Mathlib to:

```text
3b556f815b813d7d43e156c4ffc2c07abb413ce0
```

`import Mathlib` is broad and the explicit public import appears redundant, but neither is a correctness defect. No theorem or import change is proposed.

## 5. Axiom assessment

Previously observed same-SHA `#print axioms sum_first_n_odds` output:

```text
[propext, Classical.choice, Quot.sound]
```

These are standard Lean/Mathlib foundational axioms, not project-defined axioms.

A prior source scan found no `sorry`, `admit`, or project `axiom` declaration. The prior scan returned exit 1, meaning no matches. That result is historical evidence, not a fresh scan from this stage.

The theorem source includes:

```lean
#print axioms sum_first_n_odds
```

The combined Lean/Lake version and source escape-search command was denied before execution in this stage and was not retried or repackaged.

## 6. Audit-documentation findings

### `Audit.md`

This is an unchecked generic checklist. It does not provide actual run dates, commit IDs, exit codes, or axiom results. It is incomplete, not contradictory.

### `verification/FINAL_AUDIT.md`

This remains a placeholder containing `[PASS / FAIL]`, `[YES / NO]`, and a prose conclusion placeholder. It is not a completed current audit.

### `verification/REPRODUCIBILITY.md`

This records branch `main`, commit `464f1dd5a9b2235394925464bc5fc1e6d944b182`, and an old untracked `verification/` state. It is historical and lacks a clear historical label. Its toolchain and Mathlib revision fields match current declarations.

### `verification/CI_EXECUTION.md`

This describes run `52740758742` with abbreviated SHA `4d4a614`. It gives no independently verified full SHA or date. It is not evidence for the current HEAD.

### Lean and Python verification reports

The reports `verification/LEAN_VERIFICATION.txt`, `verification/AXIOM_REPORT.txt`, and `verification/PYTHON_VERIFICATION.txt` contain earlier successful command records. Their associated reproducibility snapshot is for SHA `464f1dd`, not current HEAD. They must not be presented as fresh current-HEAD runs.

### `verification/run_verification.sh`

The script:

- creates `verification/` if missing,
- overwrites reproducibility, Lean, axiom, Python, and final-audit reports,
- invokes `lake build`,
- invokes direct Lean theorem-file compilation,
- invokes `python3 verify.py`.

It was inspected but not executed.

## 7. Reproducible verification procedure

Record every exit code in the terminal/chat. Do not write to repository reports during a strict read-only audit.

1. Branch and commit identity:

```bash
git branch --show-current
git rev-parse HEAD
```

Expected: branch `copilot/odd-sum-check-development` and a full commit SHA. Failure or mismatch requires stopping.

2. Working-tree status:

```bash
git status --short --branch
git ls-files --others --exclude-standard
```

Expected: existing changes and untracked files are recorded and preserved. Read-only.

3. Lean and Lake versions:

```bash
cat lean-toolchain
lean --version
lake --version
```

Expected: declared and runtime versions agree. Read-only. Nonzero or mismatch is a failure.

4. Mathlib revision:

```bash
python3 -c 'import json; m=json.load(open("lake-manifest.json")); print(next(p["rev"] for p in m["packages"] if p["name"]=="mathlib"))'
```

Expected: `3b556f815b813d7d43e156c4ffc2c07abb413ce0`. Reads the manifest only.

5. Lean project build:

```bash
lake build
```

Expected: exit 0 and successful build completion. A nonzero exit or build diagnostic is failure.

Side effect: may create or update `.lake/build`. Do not run under a no-write policy without explicit approval.

6. Direct theorem-file check:

```bash
lake env lean OddSumCheck/Basic.lean
```

Expected: exit 0, no source errors, and axiom output containing `sum_first_n_odds`. Nonzero is a source-check failure.

Side effect: may load or update build artifacts and can consume substantial resources. A previous invocation stalled for more than 11 minutes and was stopped without an exit code.

7. Python verification:

```bash
python3 verify.py
```

Expected: exit 0 and all configured assertions pass. An assertion error or nonzero exit is failure.

The inspected script prints results and has no apparent file-write behavior.

8. Proof escape and project-axiom search:

```bash
git grep -n -E '(^|[^[:alnum:]_])(sorry|admit)([^[:alnum:]_]|$)|^[[:space:]]*axiom([[:space:]]|$)' -- '*.lean'
```

Expected: exit 1 means no matches. Exit 0 means matches require inspection. Exit greater than 1 is a search error. Read-only.

9. Axiom inspection:

Use the direct Lean command, capture `#print axioms sum_first_n_odds`, and distinguish:

- standard Lean/Mathlib foundations,
- project-defined axioms,
- proof escapes.

10. GitHub Actions:

```bash
gh run list --repo devan1997/odd-sum-check --limit 5 --json name,status,conclusion,headBranch,headSha,createdAt,url
```

Then inspect the selected run:

```bash
gh run view RUN_ID --repo devan1997/odd-sum-check --json name,status,conclusion,headSha,jobs,url
```

Expected: completed success associated with the exact current HEAD SHA. Read-only GitHub queries.

11. Exit-code recording:

Immediately after each command:

```bash
rc=$?
printf 'exit=%s\n' "$rc"
```

Do not write results into repository files unless separately authorized.

12. Final summary:

Classify every significant finding as:

- Freshly verified,
- Previously verified,
- Inferred,
- Unverified.

Record all exit codes, failures, and side effects.

## 8. Historical versus fresh verification evidence

### Fresh in this stage

- Branch/status/ref/history/inventory inspection: exit 0.
- File and workflow inspection.
- GitHub Actions run listing and run detail inspection: exit 0.

### Previously verified on the same current SHA

Earlier in this session:

- `lake build`: exit 0, 18,487 jobs.
- `python3 verify.py`: exit 0 for 0, 1, 2, 3, 5, 10, 100, 1000, 10000, and 100000.
- `#print axioms`: `[propext, Classical.choice, Quot.sound]`.

These are historical same-SHA evidence, not fresh reruns in this stage.

### Current GitHub Actions

Run [52778541611](https://github.com/devan1997/odd-sum-check/actions/runs/52778541611) succeeded on exact HEAD SHA `73cd0ceb563ec4c6b7e70c3682e2caa8aae14c7d`.

Inspected successful steps:

- checkout,
- Lean project build,
- documentation generation/deployment,
- Python setup,
- computational verification.

CI is hosted evidence, not a fresh local invocation.

### Fresh checks denied

- `lake build` was denied because it may write build artifacts.
- `python3 verify.py` was denied because its earlier one-effect grant was spent.
- The combined Lean/Lake version and source escape-search command was denied before execution.

No denied command was retried or repackaged.

### Unresolved verification

- The direct Lean invocation previously stalled for more than 11 minutes and was stopped without an exit code. This is a historical single observation, not proof that the command always stalls.
- Fresh runtime-version and source-search results were not obtained in this stage.
- The old direct-check report does not establish the current HEAD direct-check status.

### Older CI failures

- Commit `464f1dd` failed at the Lean build step.
- Commits `455b4ee` and `1d4d611` failed documentation generation after successful Lean builds.

These are older-commit failures and do not alter the successful current-SHA CI run.

## 9. Proposed documentation changes

No file modifications are applied. The following are exact proposals.

### A. `Audit.md`

Replace the generic unchecked checklist with a dated evidence-qualified snapshot covering branch, SHA, mathematical result, prior build/Python evidence, prior axiom output, and current CI association.

Side effect: replaces a generic template with a commit-specific snapshot that would require future updates.

### B. `verification/FINAL_AUDIT.md`

Replace placeholders with:

- exact branch and SHA,
- theorem statement,
- separate statuses for historical build, direct Lean, Python, and CI evidence,
- axiom list,
- explicit conclusion that fresh local verification was unavailable.

Side effect: replaces an incomplete placeholder with a dated, evidence-qualified report.

### C. `verification/REPRODUCIBILITY.md`

Replace the old `main`/`464f1dd` environment snapshot with a report that clearly labels the old record as historical and records current branch/HEAD, the declared toolchain, and the manifest-pinned Mathlib revision.

Side effect: replaces old runtime detail and should state that runtime version commands remain unverified until freshly measured.

### D. `verification/CI_EXECUTION.md`

Replace the abbreviated-SHA run record with run `52778541611`, exact SHA `73cd0ceb563ec4c6b7e70c3682e2caa8aae14c7d`, branch `copilot/odd-sum-check-development`, success conclusion, and inspected step statuses.

Side effect: replaces an old historical record and discards its implied current status.

### E. `verification/run_verification.sh`

Add a required, caller-provided output directory and refuse to overwrite an existing directory. Replace report destinations with paths beneath that output directory.

Proposed patch:

```diff
-mkdir -p verification
+output_dir="${1:-}"
+if [ -z "$output_dir" ]; then
+    echo "Usage: $0 OUTPUT_DIR (directory must not exist)" >&2
+    exit 2
+fi
+if [ -e "$output_dir" ]; then
+    echo "Refusing to overwrite existing output directory: $output_dir" >&2
+    exit 2
+fi
+if ! mkdir -- "$output_dir"; then
+    exit 2
+fi
```

Side effect: callers must supply a new output directory; the script will create files there and can still update `.lake/build` through `lake build`.

No workflow, theorem, Python code, repository setting, branch, or GitHub configuration change is proposed.

## 10. Risks, limitations, and unresolved questions

- Fresh local build and Python evidence are unavailable in this stage.
- The direct Lean invocation’s stall is historical and may not reproduce.
- Fresh runtime/toolchain and proof-escape-search evidence are unavailable.
- `origin/main` equals the development SHA at inspection time; repository owners should clarify why, but no repository change was made.
- The audit-document proposals are commit-specific snapshots and may be unsuitable if those files are intended to remain templates.

## 11. Actions not performed

No files were modified, created, deleted, renamed, or overwritten during this stage.

Not performed:

- `lake build`,
- `python3 verify.py`,
- direct `lake env lean` execution,
- verification-script execution,
- fresh Lean/Lake-version check,
- fresh proof-escape/project-axiom source scan,
- formatters or fixers,
- staging or committing,
- pushing,
- branch switching,
- pull-request or merge operations,
- workflow or repository settings changes,
- retry or repackaging of denied commands.
