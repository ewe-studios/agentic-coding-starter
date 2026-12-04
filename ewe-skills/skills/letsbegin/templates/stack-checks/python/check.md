---
id: stack-python
trigger: after-feature
order: 10
scope: every Python package the feature changes
severity: high
---

# Check 10: The Python package tests and lints

## Purpose

Fail when the changed Python package does not pass its tests or linter.
The check also runs the type checker when it is installed.

## Falsifies

The claim that the changed package is clean under the project's Python rules.

## Prerequisites

- `python3` and `pytest` are installed.
- `ruff` and `mypy` are optional. The check prints `SKIP` when they are absent.

## Commands

```bash
.workbenches/<name>/checks/10-stack-python/run.sh <package-directory>
```

## Expected observation

- `pytest` exits `0`
- `ruff` exits `0`, or prints `SKIP: ruff is not installed`
- `mypy` exits `0`, or prints `SKIP: mypy is not installed`

## Failure meaning

- A test failure: send the failing test name and output to the worker.
- A lint error: fix the rule violation.
- A type error: fix the type. Do not add `# type: ignore` without the owner's agreement.

## Evidence for the fresh agent

Return the command, the exit code, and the last line of each step.
For a failure, return the failing test or diagnostic and the full output.
