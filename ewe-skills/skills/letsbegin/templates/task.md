---
id: task-<nn>
status: pending
depends-on: []
blocks: []
checks: []
---

# <Task name>

## Outcome

<What is true when the task is complete. State the observable result.>

## Why this is not a story

<Who would use the result? Why is there no user outcome with narratives, laws, and scenarios?>

## Dependencies

- <The task or story that must finish first, or "None".>
- <The story or task that this work blocks, or "None".>

## Steps

1. <One action. State the file and the change.>
2. <One action.>

## Checks

| Check | Command | Expected |
| --- | --- | --- |
| <id> | `<command>` | exit 0; <observation> |

## Done when

- <The observable condition.>
- Every check passes in a fresh agent.
- `progress.md` and `learnings.md` are current.

## Risks and rollback

- Risk: <what can go wrong>. Mitigation: <what prevents it>.
- Rollback: <the exact reverse change>.
