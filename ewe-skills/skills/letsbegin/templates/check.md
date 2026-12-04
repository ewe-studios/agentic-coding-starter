---
id: <xx-check>
trigger: after-feature
order: <nn>
scope: <feature-id or story-id or workbench>
severity: high
---

# Check <nn>: <What it observes>

## Purpose

<The one claim this check falsifies. State the user outcome or law it protects.>

## Falsifies

<The exact claim. Example: "Every scenario has a test with the same name.">

## Prerequisites

- <The unit, file, or commit that must exist.>
- <The tool or service that must be available.>

## Commands

```bash
<the exact command>
```

## Expected observation

- exit code `0`
- <the line, count, or value that proves the result>

## Failure meaning

<What a failure tells the coordinator. Name the likely cause and the owner.>

## Evidence for the fresh agent

Return:

1. the command
2. the exit code
3. the full output
4. the one observation that proves the claim

Do not edit the workbench. Report the result to the coordinator.
