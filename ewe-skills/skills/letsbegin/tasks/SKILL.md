---
name: lets-begin-task
description: Run a task in a workbench. A task is work outside a story outcome, such as continuous integration, tooling, dependencies, migrations, or hooks.
metadata:
  law: Always interact in ASD-STE-100 Simplified Technical English (STE)
---

# Tasks

A task is work that does not have a user outcome in a story.
The coordinator loads this skill when the next unit in `WORKBENCH.md` is a task.

## Task or story

| Question | Task | Story |
| --- | --- | --- |
| Does a person use the result? | No, or not directly. | Yes. The story names the person and the outcome. |
| Does it need narratives, activities, laws, and Gherkin scenarios? | No. | Yes. |
| Examples | Feature matrix, dependency pin, continuous integration (CI) wiring, migration, hook, release tool, repository cleanup. | Invite a member, sign in to an app, transfer a tenant owner. |

Do not hide a user outcome in a task. If a person receives a new result, write a story.
Do not hide a task in a story. If the work has no user outcome, make a task.

## When to create a task

Create a task when:

- the work blocks a story, such as a missing check or a broken build
- the work keeps the repository healthy, such as a dependency upgrade or a CI fix
- the work changes the process, such as a hook or a workbench tool
- the owner asks for work that has no story outcome

A task that blocks a story goes before the story in `WORKBENCH.md`.
A task that does not block a story goes after the current release, unless the owner moves it.

## Task directory

```text
tasks/<xx-task>/
├── task.md
├── scripts/        # optional
└── tools/          # optional
```

Number the tasks in the order the coordinator runs them. Use two digits: `01-`, `02-`.
Use a short lowercase name with hyphens.

## Write task.md

Copy [../templates/task.md](../templates/task.md). Fill every section.

`task.md` states:

- the task identifier and status
- the outcome
- why the work is not a story
- the dependencies and what the task blocks
- the exact steps
- the checks, with commands and expected results
- the done-when
- the risks and the rollback

Do not write a step that has no check or no observable result.

## Run a task

1. Read `task.md` and the skill paths that the coordinator gives you from `WORKBENCH.md` `## Skills`.
   For Rust code, read the Rust skill. In `ewe_platform` or a related project, follow the platform rules as well.
2. Confirm the dependencies are complete. If one is missing, stop and make it a task.
3. Give the work to a worker with the scope, the files, the steps, the done-when, and the skill paths that apply.
4. Review the worker report against the done-when.
5. Run every check through a fresh agent. See `../Coordinator.md` section 8.
6. If a check fails, send the cause back to the worker. Rerun the check in a new fresh agent.
7. Record the result in `progress.md`.
8. Append each lasting finding to `learnings.md`.
9. Commit the verified task.

## Task checks

A short check can live in `task.md` under `## Checks`.
A long check gets its own directory:

```text
tasks/<xx-task>/checks/<xx-check>/{check.md, scripts, tools}
```

Use the same check contract as a story check. A check is a runnable observation, not a promise.

## Sample tasks

- **Map the feature matrix.** Read every crate's features. Declare the combinations that fail or are mutually exclusive. Run every valid combination.
- **Pin a tool.** Set one exact version in the tool configuration and in the CI image. Prove both use the same version.
- **Wire a hook.** Add the hook to the project settings. Prove that it blocks the forbidden write.
- **Move a legacy specification.** Create the workbench from the old specification only when the owner touches it. Keep the old record until the move is verified.

See [examples/task.md](examples/task.md) and [examples/check.md](examples/check.md).

## Completion

A task is complete only when:

- every step is done
- every check passes in a fresh agent
- the worker report matches the done-when
- `progress.md` and `learnings.md` are current
- the verified task is committed

Do not mark a task complete because the code compiles. Mark it complete because the checks observed the result.
