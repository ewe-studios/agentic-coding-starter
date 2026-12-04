---
id: task-01
status: pending
depends-on: []
blocks: [story-01]
checks: [01-feature-map, 02-powerset-foundation-auth]
---

# Map the feature matrix

## Outcome

Every crate runs every feature flag. The configuration isolates features that fail together or are mutually exclusive.
The continuous integration (CI) run finishes inside the job timeout.

## Why this is not a story

No person uses the feature matrix. The work keeps the build and test process correct. It has no narratives, laws, or Gherkin scenarios.

## Dependencies

- None.
- It blocks every Rust story that relies on the full feature sweep.

## Steps

1. Add two keys to `ci/packages.toml`:
   - `powerset-exclude-features = ["<feature>", ...]`
   - `powerset-mutually-exclusive-features = ["<a,b>", ...]`
2. Pass the keys to `cargo hack`:
   - `--exclude-features <list>`
   - one `--mutually-exclusive-features <group>` for each group
3. Validate every name against the crate's feature set in `foundation_ci`.
4. Map `foundation_auth` first:
   - `keystore_tests` requires `testing` and `secret`.
   - `kms_tests` requires `secret`; exclude `kms-aws` and `kms-gcp` from the default matrix.
   - `foundation_auth_tests` requires `turso`.
   - Wasm-only features run in the wasm step.
5. Repeat the map for each Rust crate.
6. Check the command count against the package timeout.

## Checks

| Check | Command | Expected |
| --- | --- | --- |
| 01-feature-map | `python3 checks/01-feature-map/check.py --config ci/packages.toml` | exit 0; every name exists in its crate |
| 02-powerset-foundation-auth | `checks/02-powerset-foundation-auth/run.sh` | exit 0; every valid combination passes |

## Done when

- Every crate has a declared map.
- The guard rejects an unknown feature name.
- `cargo hack check` passes for `foundation_auth` with the map.
- The planned job stays under the timeout.

## Risks and rollback

- Risk: an exclusion hides a real bug. Mitigation: state the reason next to each exclusion.
- Risk: the matrix grows past the timeout. Mitigation: measure the command count before the push.
- Rollback: revert the `ci/packages.toml` entry and the `foundation_ci` change together.
