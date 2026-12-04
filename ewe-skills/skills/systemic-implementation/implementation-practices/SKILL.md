---
name: "Implementation Practices"
description: "Implement one item at a time with retrieval-led reasoning, test-driven development, and the workbench checks."
approved: Yes
created: 2026-02-27
license: "MIT"
metadata:
  author: "Main Agent"
  version: "4.0"
  last_updated: "2026-12-04"
  tags: [implementation, workflow, tdd, self-review, retrieval, one-at-a-time]
tools: []
files: []
---

# Implementation Practices

Read the skills that the coordinator names for your task. Do not assume patterns.

## One item at a time

Write one test. Implement one function. Finish one file. Finish one task.
A small verified step is better than a large unverified change.

Never write several functions, tests, or files in one step.
Each step has one result that you can check.

Why this matters:

- You see a failure at its cause.
- You keep a clear rollback point.
- You catch a wrong assumption early.

## Retrieval-led reasoning

Read the code before you write. Search for similar code. Follow the project.

Do:

- Read the actual file, not a guess about it.
- Search for an existing pattern.
- Follow the project rule over a general habit.
- Check the names, the layout, and the tests.
- Prove an assumption by reading the code.

Do not:

- Assume a file structure or a name.
- Apply a generic pattern without checking.
- Guess when a search takes one minute.

## Clarify the story before you implement

Before you start, ask these questions about the story or feature:

1. Does it hide a detail that the owner did not settle?
2. Does it assume how an entity behaves without stating the boundary?
3. Does it leave a case out that a reader must guess?
4. Can we state the scope, the behaviour, the limit, and the failure more clearly?

If the answer is yes, pause. Tell the coordinator.
Ask the owner one open question at a time. Record the answer before you continue.
Do not fill the gap with a guess.

## Autonomous work and approval

Act without approval when:

- A test is broken and the fix is clear.
- A build or lint error has one clear fix.
- The story is clear and the existing pattern fits.
- You complete a test that the story already states.

Ask the coordinator when:

- The story is unclear or contradictory.
- Two valid approaches remain.
- The change breaks a project rule.
- The change affects a public interface or a stored record.

## Work priority

Work in this order, one item at a time:

1. Fix one broken test.
2. Complete one incomplete test.
3. Fix one build error.
4. Fix one lint, format, or type error.
5. Implement one new behaviour.

A broken test or a broken build comes before new work.
Do not leave a failure in the tree when you report.

## Test-driven development

Read [Test-Driven Development](../test-driven-development/SKILL.md).
It owns the test cycle and the rule for one test at a time.
Do not repeat the cycle here.

## Checks

The workbench owns the checks. Use the checks that `WORKBENCH.md` or `STORY.md` names.
The check contract is in [Coordinator.md](../../letsbegin/Coordinator.md) section 7 and `letsbegin/templates/check.md`.
Do not repeat the check steps here.

If a repeatable check is missing, add it to the workbench.
Do not embed a one-off script in a skill.

## Self-review

Before you report, check:

- The change is complete. See the incomplete-implementation check in [Code Verification](../../systemic-verification/code-verification/SKILL.md).
- The code is simple. It has few nesting levels and small functions.
- The code follows the project.
- The tests cover the wanted result and the failure.
- The checks pass.
- You did not change a file outside the unit without a reason.

## Report

Report this to the coordinator:

```text
Unit: <task or story id>
Files changed: <list>
What changed: <one or two sentences>
Tests: <names and result>
Checks: <ids and result>
Gaps: <none, or the open question>
```

Do not commit. The coordinator verifies and commits.
