#!/usr/bin/env bash

# Do not stop at the first failed check.
set +e

mkdir -p verification

run_check() {
    label="$1"
    output="$2"
    shift 2

    {
        echo "CHECK: $label"
        echo "DATE_UTC: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
        printf 'COMMAND:'
        printf ' %q' "$@"
        echo
        echo
    } > "$output"

    if "$@" >> "$output" 2>&1; then
        status=0
        echo "RESULT: PASS" >> "$output"
    else
        status=$?
        echo "RESULT: FAIL (exit code $status)" >> "$output"
    fi

    echo "$label: exit code $status"
    return "$status"
}

echo "===== VERIFICATION SESSION ====="
echo "DATE_UTC: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
echo "BRANCH: $(git branch --show-current)"
echo "COMMIT: $(git rev-parse HEAD)"
echo

# Record environment information.
{
    echo "===== ENVIRONMENT ====="
    date -u
    echo
    echo "===== GIT ====="
    git branch --show-current
    git rev-parse HEAD
    git status --short
    echo
    echo "===== LEAN ====="
    lean --version 2>&1
    echo
    echo "===== LAKE ====="
    lake --version 2>&1
    echo
    echo "===== TOOLCHAIN ====="
    cat lean-toolchain
    echo
    echo "===== MATHLIB REVISION ====="
    python3 -c '
import json
with open("lake-manifest.json", encoding="utf-8") as f:
    manifest = json.load(f)
for package in manifest.get("packages", []):
    if package.get("name") == "mathlib":
        print(package.get("rev", "Revision not found"))
' 2>&1
} > verification/REPRODUCIBILITY.md

# Run Lean project build.
run_check "Lean project build" \
    verification/LEAN_VERIFICATION.txt \
    lake build
lean_build_status=$?

# Compile the theorem file directly and capture #print axioms output.
run_check "Direct Lean theorem compilation" \
    verification/AXIOM_REPORT.txt \
    lake env lean OddSumCheck/Basic.lean
axiom_status=$?

# Run the Python verification.
run_check "Python verification" \
    verification/PYTHON_VERIFICATION.txt \
    python3 verify.py
python_status=$?

# Record a summary.
{
    echo "===== VERIFICATION SUMMARY ====="
    echo "DATE_UTC: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
    echo "COMMIT: $(git rev-parse HEAD)"
    echo
    echo "Lean build exit code: $lean_build_status"
    echo "Direct Lean compilation exit code: $axiom_status"
    echo "Python verification exit code: $python_status"
    echo
    if [ "$lean_build_status" -eq 0 ] &&
       [ "$axiom_status" -eq 0 ] &&
       [ "$python_status" -eq 0 ]; then
        echo "OVERALL RESULT: PASS"
    else
        echo "OVERALL RESULT: FAIL"
    fi
} > verification/FINAL_AUDIT.md

cat verification/FINAL_AUDIT.md

if [ "$lean_build_status" -ne 0 ] ||
   [ "$axiom_status" -ne 0 ] ||
   [ "$python_status" -ne 0 ]; then
    exit 1
fi
