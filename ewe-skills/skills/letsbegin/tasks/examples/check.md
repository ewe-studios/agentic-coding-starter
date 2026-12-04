---
id: 01-feature-map
trigger: task
order: 01
scope: task-01
severity: high
---

# Check 01: The feature map names only real features

## Purpose

Fail when a declared feature name does not exist in its crate.
A typo must not pass as an exclusion.

## Falsifies

The claim that every package's feature map is valid.

## Prerequisites

- `ci/packages.toml` has the new keys.
- `foundation_ci` reads them.

## Commands

```bash
python3 .workbenches/<name>/checks/01-feature-map/check.py \
  --config ci/packages.toml
```

## Expected observation

- exit code `0`
- one line for each package: `<package>: <n> excluded, <m> groups`

## Failure meaning

A name does not exist in the crate, or a group has fewer than two features.
The check prints the package, the key, and the unknown name.

## Evidence for the fresh agent

Return:

1. the command
2. the exit code
3. the full output
4. the names that failed, if any

Do not edit `ci/packages.toml`. Report the failure to the coordinator.
