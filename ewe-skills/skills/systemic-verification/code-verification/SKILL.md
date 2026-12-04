---
name: "Code Verification"
description: "Verify a change with the workbench checks before a commit."
approved: Yes
created: 2026-02-27
license: "MIT"
metadata:
  author: "Main Agent"
  version: "2.0"
  last_updated: "2026-12-04"
  tags: [verification, testing, quality, validation, standards]
tools: [Bash]
files: []
---

# Code Verification

A check is a runnable observation. A fresh agent runs it. The coordinator records the evidence.

## Check order

1. Incomplete implementation.
2. Format.
3. Lint. Zero warnings.
4. Types, when the language has them.
5. Tests.
6. Build.
7. The stack check.
8. Documents.
9. Scenario parity.
10. Git.
11. Security, when the change touches dependencies, input, or secrets.

## Incomplete implementation

Fail the check when you find:

- `TODO` or `FIXME` in the changed code.
- `unimplemented!()` or `todo!()` in Rust.
- `panic!("not implemented")`.
- `pass` as the body of a function in Python.
- `NotImplementedError` in Python.
- A stub that returns a default value or `Ok(())` with no work.
- A test that asserts nothing.

A complete change has no stub. If a dependency is missing, make it a task.
Do not leave a stub for a later feature.

## Test quality

A test proves the code under test.

Valid:

- A unit test with a real temporary file, a real local server, or an in-memory store.
- An integration test with a real local service.
- A mock only for an external service that you cannot run locally.

Invalid:

- A mock of your own code.
- An integration test that mocks every call.
- A test that checks only that the call returns.
- A test with no assertion.

For example, a DNS test that mocks your own resolver proves the mock, not the resolver.
Use a real local server or a real temporary file.

## Workbench checks

The workbench owns the commands. Use the check that `WORKBENCH.md` or `STORY.md` names:

- `checks/10-stack-rust/`
- `checks/10-stack-typescript/`
- `checks/10-stack-python/`
- `checks/02-docs/`
- `checks/03-scenario-parity/`
- `checks/04-git/`

If a repeatable check is missing, add it to the workbench.
The check contract is in `letsbegin/Coordinator.md` section 7 and `letsbegin/templates/check.md`.
Do not repeat those steps here. Do not embed a one-off script in a skill.

## Owner rules

- Locally, check only what the change can break. Run the full set in the pull request's continuous integration (CI).
- Test against the real service when a local form exists. Use a stub only when no local form exists, and say so in the test.
- Mock only an external service. Do not mock the code under test.
- A test uses real components.

## Evidence

Return the evidence that `letsbegin/templates/check.md` names:
the command, the exit code, the full output, and the one observation that proves the claim.

A check without a runnable command is not a check.

If a check fails, the owning worker fixes the cause. A new fresh agent reruns the check.
Do not waive the check and do not reuse the earlier agent.
