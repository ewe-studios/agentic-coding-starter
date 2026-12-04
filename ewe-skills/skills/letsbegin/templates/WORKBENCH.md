---
workbench: <name>
created: <YYYY-MM-DD>
status: active
stack: [rust]
---

# Workbench: <name>

## Purpose

<The owner's outcome in one or two sentences. Link GOAL.md when it exists.>

## Order

| Step | Unit | Kind | Depends on | Checks |
| --- | --- | --- | --- | --- |
| 01 | Map the feature matrix | task | - | 01-feature-map |
| 02 | <Story name> | story | 01 | 10-stack-rust, story checks 01-03 |

Update this table when the order changes. The coordinator runs the first unit whose prerequisites are complete.

## Skills

The coordinator copies the rows from `letsbegin/skills.md` that this workbench needs.
It gives an agent only the skills its task needs.
All paths are relative to `.agents/ewe-skills/skills/`.

| Skill | Path | Use when |
| --- | --- | --- |
| <name> | <path> | <reason> |

## Gates

- A task check passes before a dependent story starts.
- A research note has approval metadata and a matching user quote before it is recorded.
- A story closes its questions before a feature starts.
- A feature check passes after the feature.
- A story check passes after the story.
- A fresh agent runs every check.

## Current focus

<One line. Keep it identical to the active unit in progress.md.>

## Notes

<Constraints, decisions, or links that apply to the whole workbench.>
