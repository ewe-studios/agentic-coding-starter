# Templates

Copy these files when the coordinator creates a workbench.

## Workbench root

| Template | Copy to | Purpose |
| --- | --- | --- |
| `WORKBENCH.md` | `.workbenches/<name>/WORKBENCH.md` | Order, gates, current focus. |
| `GOAL.md` | `.workbenches/<name>/GOAL.md` | North star and wants. |
| `RELEASE.md` | `.workbenches/<name>/RELEASE.md` | Release order and deadlines. |
| `progress.md` | `.workbenches/<name>/progress.md` | The active unit only. |
| `learnings.md` | `.workbenches/<name>/learnings.md` | Lifetime record with an index. |
| `task.md` | `.workbenches/<name>/tasks/<xx-task>/task.md` | One task. |
| `check.md` | `.workbenches/<name>/checks/<xx-check>/check.md` | One check. |
| `code-layout.md` | the feature document, or `.workbenches/<name>/code-layout.md` | State where production code and test code live. |

The story skill fills `GOAL.md` and `RELEASE.md` with the owner. Create them when the owner agrees the goal and the release order.

## Shared checks

| Template | Copy to | Purpose |
| --- | --- | --- |
| `checks/research-approval/` | `tools/checks/research-approval/` | Quote plus hash approval. |
| `checks/docs/` | `checks/02-docs/` | Local links and code fences. |
| `checks/scenario-parity/` | `checks/03-scenario-parity/` | Every scenario has a test. |
| `checks/git/` | `checks/04-git/` | No artificial-intelligence attribution. |
| `checks/placement/` | `checks/05-placement/` | Test code stays in `tests/`. |
| `checks/spec-lock/` | `checks/06-spec-lock/` | The agreed specification does not change. |
| `checks/mutation/` | `checks/07-mutation/` | Every operation is covered. |
| `checks/determinism/` | `checks/08-determinism/` | Two runs, a parallel run, and no sleeps. |
| `checks/releasability/` | `checks/09-releasability/` | No skipped or hidden tests. |

## Stack checks

Copy only the stacks the repository uses.

| Template | Copy to | Purpose |
| --- | --- | --- |
| `stack-checks/rust/` | `checks/10-stack-rust/` | Format, lint, test, feature sweep. |
| `stack-checks/typescript/` | `checks/10-stack-typescript/` | Typecheck, lint, test, build. |
| `stack-checks/python/` | `checks/10-stack-python/` | Pytest, lint, types. |

## Hook

`hooks/settings.snippet.json` adds the research approval check to `.claude/settings.json`.

Replace `<name>` with the workbench name. Merge the `hooks` object. Do not replace other hooks.
