#!/usr/bin/env bash
set -euo pipefail

ELAN_HOME="${HOME}/.elan"
export ELAN_HOME

# Install elan if it is not already installed in the user account.
if [[ ! -x "${ELAN_HOME}/bin/elan" ]]; then
  curl --proto '=https' --tlsv1.2 -sSf \
    https://elan.lean-lang.org/elan-init.sh \
    | sh -s -- --no-modify-path --default-toolchain none
fi

# Make elan available to this script.
export PATH="${ELAN_HOME}/bin:${PATH}"

# Persist the PATH setting for future terminal sessions.
PATH_LINE='export PATH="$HOME/.elan/bin:$PATH"'

for PROFILE in "${HOME}/.bashrc" "${HOME}/.profile" "${HOME}/.zshrc"; do
  touch "${PROFILE}"
  if ! grep -Fqx "${PATH_LINE}" "${PROFILE}"; then
    printf '\n# Lean 4 managed by elan\n%s\n' "${PATH_LINE}" >> "${PROFILE}"
  fi
done

# Read the exact toolchain declared by the repository.
if [[ ! -f lean-toolchain ]]; then
  echo "ERROR: lean-toolchain file not found."
  exit 1
fi

TOOLCHAIN="$(tr -d '[:space:]' < lean-toolchain)"

if [[ -z "${TOOLCHAIN}" ]]; then
  echo "ERROR: lean-toolchain is empty."
  exit 1
fi

# Install the declared compiler toolchain.
elan toolchain install "${TOOLCHAIN}"

# Verify Lean and Lake without building the project.
lean --version
lake --version

echo "Lean environment setup completed successfully."
