#!/usr/bin/env bash
# Run the feature specification twice, then in parallel.
# For an in-process driver, add a same-process repeat test. See check.md.
# Usage: check.sh <crate> <test-target> [tests-directory]
set -euo pipefail

crate="${1:?usage: check.sh <crate> <test-target> [tests-directory]}"
target="${2:?usage: check.sh <crate> <test-target> [tests-directory]}"
tests_dir="${3:-tests}"

echo "== first run"
cargo test -p "$crate" --test "$target"

echo "== second run"
cargo test -p "$crate" --test "$target"

echo "== parallel run"
cargo test -p "$crate" --test "$target" -- --test-threads=8

echo "== sleeps in tests"
if grep -rnE '(thread::sleep|time::sleep|sleep\()' "$tests_dir"; then
  echo "sleep found: wait for the concluding event instead" >&2
  exit 1
fi

echo "determinism: two runs and a parallel run passed; no sleeps"
