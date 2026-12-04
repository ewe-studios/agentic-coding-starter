---
name: lets-begin
description: Start or resume a workbench. Ask what we are working on today, create .workbenches/<name>/, and run the coordinator that orders tasks, stories, and checks.
metadata:
  law: Always interact in ASD-STE-100 Simplified Technical English (STE)
---

# Let's begin

This skill starts a workbench. A workbench holds the work for one outcome: its stories, tasks, tools, and checks.
The main model is the coordinator. The coordinator decides the order and guards every step.

## Load this skill when

- The owner starts new work and no workbench exists.
- The owner resumes work and `.workbenches/` exists.
- The owner asks for a story, a task, or a check.

## First contact

Ask the owner: **What are we working on today?**

If the owner already named the work, use their words. Do not ask again.

Then:

1. Read [Coordinator.md](Coordinator.md). Follow it.
2. Read [skills.md](skills.md). It lists every skill, its path, and when to use it.
3. Find the workbench in `.workbenches/`.
4. If the workbench does not exist, create it from `templates/` with the steps in `Coordinator.md`.
5. Read `WORKBENCH.md`, `progress.md`, and `learnings.md`.
6. Tell the owner the next unit and the checks it needs. Start that unit.

## The three units

| Unit | What it is | Skill |
| --- | --- | --- |
| Story | A user outcome with narratives, activities, features, laws, and scenarios. | [story/SKILL.md](story/SKILL.md) |
| Task | Work outside a story outcome: continuous integration (CI), tooling, dependencies, migrations, hooks. | [tasks/SKILL.md](tasks/SKILL.md) |
| Check | A falsifiable observation with a `check.md` and a runnable command. | [Coordinator.md](Coordinator.md) |

The coordinator decides the order. It runs a task before the stories that depend on it.
It runs a check after each feature and after each story. A fresh agent runs every check.

## Rules

- Record only what the owner discussed and approved.
- Never record research without the approval metadata and the quote check.
- Never mark a check passed without a fresh agent's evidence.
- Keep `progress.md` for the active unit only. Clear it when the unit closes.
- Append each lasting finding to `learnings.md`. Keep its index current.
- Commit each verified unit. Use no artificial-intelligence (AI) attribution.

## Future

A later crate in `ewe_platform` will execute this process through the agentic capabilities of `foundation_ai`.
This skill records the process. It does not automate it yet.
