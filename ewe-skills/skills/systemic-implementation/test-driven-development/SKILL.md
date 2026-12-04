---
name: "Test-Driven Development (TDD)"
description: "Write one failing test at a time, then the minimum code that passes it."
approved: Yes
created: 2026-02-27
license: "MIT"
metadata:
  author: "Main Agent"
  version: "4.0"
  last_updated: "2026-12-04"
  tags: [tdd, testing, test-first, quality, workflow, one-at-a-time]
tools: []
files:
  - examples/tdd-workflow-examples.md: "Complete TDD cycle examples in Rust, TypeScript, Python"
  - examples/tdd-patterns.md: "Common patterns for features, edge cases, refactoring"
  - examples/test-documentation.md: "WHY/WHAT documentation standards and templates"
---

# Test-Driven Development (TDD)

Read when you write implementation code with tests.
The coordinator assigns this skill to the worker.

## One test at a time

Write one test. Make it pass. Then write the next test.

The cycle:

1. Write one test.
2. Run it. It fails.
3. Write the minimum code that passes it.
4. Run it. It passes.
5. Refactor with the test green.
6. Write the next test.

Do not write several tests at once. Do not write the implementation before the test.
Do not skip the failure check. The failure proves that the test checks the new behaviour.

## Test documentation

Every test states WHY and WHAT:

- WHY: the business reason, the requirement, or the bug.
- WHAT: the specific behaviour that the test checks.

Keep the two lines above the test.
A later reader must understand the purpose without opening the story.

## A good test

- Has a descriptive name.
- States WHY and WHAT.
- Checks exact values.
- Checks one behaviour.
- Runs independently.
- Fails when the behaviour is wrong.

## A bad test

- Has no WHY or WHAT.
- Uses a vague assertion, such as `assert!(result)`.
- Checks several behaviours.
- Discards the result, such as `let _ = call();`.
- Has an empty body.
- Depends on another test.

## Examples

- Multi-stack cycle examples: [`examples/tdd-workflow-examples.md`](examples/tdd-workflow-examples.md), for Rust, TypeScript, and Python.
- Patterns: [`examples/tdd-patterns.md`](examples/tdd-patterns.md).
- Test documentation: [`examples/test-documentation.md`](examples/test-documentation.md).

## Stack skills

The stack skill owns the language-specific patterns and commands:

- Rust: [Rust Testing Excellence](../../rust/testing/SKILL.md).
- Python: [Python Testing Excellence](../../python/python-clean-code/testing/SKILL.md).

Use the stack skill for the test framework, the mocking rules, and the commands.
Use this skill for the cycle.

## Common pitfalls

1. Writing all tests first.
2. Skipping the failure check.
3. Writing more code than the test needs.
4. A vague test name.
5. No WHY or WHAT.
6. Testing an internal detail instead of the behaviour.
7. A test that depends on another test.

## Checklist

- [ ] The test is written before the code.
- [ ] The test states WHY and WHAT.
- [ ] The test fails before the code.
- [ ] The code is the minimum that passes.
- [ ] The test passes.
- [ ] The code is refactored with the test green.
- [ ] The next test starts only after this one passes.

## Related

- [Implementation Practices](../implementation-practices/SKILL.md).
