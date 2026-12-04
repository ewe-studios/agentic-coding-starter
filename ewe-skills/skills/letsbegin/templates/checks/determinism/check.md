---
id: determinism
trigger: after-feature
order: 08
scope: the feature executable specification
severity: high
---

# Check 08: The specification is deterministic

## Purpose

Fail when the executable specification depends on data from an earlier run,
fails in parallel, or waits with a sleep.

Each test creates its own data. The DSL aliases each value. The same test must
pass twice against the same system. Tests must pass in parallel.

## Falsifies

The claim that the feature specification passes on its own data, twice, and in
parallel.

## Prerequisites

- The feature has a locked executable specification.
- The test target runs without external services, or uses stubs.
- The worktree is clean.

## Commands

Run from the repository root:

```bash
.workbenches/<name>/checks/08-determinism/check.sh <crate> <test-target>
```

The test target is the file name of the specification, without `.rs`. For
`tests/ownership_spec.rs`, use `ownership_spec`.

Pass the tests directory as the third argument when it is not `tests`:

```bash
.workbenches/<name>/checks/08-determinism/check.sh <crate> <test-target> <tests-directory>
```

## Expected observation

- exit code `0`
- `determinism: two runs and a parallel run passed; no sleeps`

## Failure meaning

- The first run passes and the second fails: the test shares data. Add an alias
  and a new isolation entity. Do not clean up after the test.
- The parallel run fails: two tests share an alias or a fixed value. Make the
  alias unique in the run.
- `sleep found`: replace the sleep with a wait for the concluding event. Await a
  future or a stream inside a timeout. Poll the state only when the system gives
  no event.

## Evidence for the fresh agent

Return the command, the exit code, the full output of each run, and the failing
test.
