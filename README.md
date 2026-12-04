# Ewe Skills

> Skills and a workbench coordinator for AI coding agents.

This repository holds the `ewe-skills` plugin.
It gives an agent a workbench: a place for stories, tasks, checks, and shared tools.
The main model is the coordinator. It decides the order and guards each step.

## What is here

- **`AGENTS.md`** is the entry point. It sends the main model and the worker to their role guide.
- **`agents/`** holds the main agent and worker agent guides.
- **`ewe-skills/skills/`** holds the skills. A skill is a directory with a `SKILL.md` file.
- **`ewe-skills/skills/letsbegin/`** holds the coordinator, the story skill, the task skill, and the workbench templates.
- **`templates/`** holds older specification templates. New work uses `letsbegin/templates/`.

## Structure

```text
.
├── README.md
├── AGENTS.md
├── CHANGELOG.md
├── agents/
│   ├── main-agent.md          # The coordinator role
│   └── worker-agent.md        # The worker role
├── ewe-skills/
│   ├── .claude-plugin/plugin.json
│   ├── .codex-plugin/plugin.json
│   └── skills/
│       ├── letsbegin/         # Coordinator, story, tasks, templates
│       ├── rust/              # Rust skills
│       ├── python/            # Python skills
│       ├── systemic-implementation/
│       ├── systemic-verification/
│       ├── mobile-designing/
│       ├── games/
│       ├── researching/
│       └── git-workflow/
└── templates/                 # Older specification templates
```

## Install

Install `ewe-skills` from the `ewe-studios` marketplace.

### Codex

```sh
codex plugin marketplace add ewe-studios/ewe-skills
codex plugin add ewe-skills@ewe-studios
```

Start a session and enter `$ewe-skills:lets-begin`.

### Claude Code

```sh
claude plugin marketplace add ewe-studios/ewe-skills
claude plugin install ewe-skills@ewe-studios --scope project
```

Start a session and enter `/ewe-skills:letsbegin`.

### Local checkout

In either marketplace command, replace `ewe-studios/ewe-skills` with the absolute path to this checkout.
Then run the plugin install command for your client.

## Use the workbench

1. Start a session in your project.
2. Enter the coordinator skill: `/ewe-skills:letsbegin` in Claude Code, or `$ewe-skills:lets-begin` in Codex.
3. Answer **What are we working on today?**
4. The coordinator creates `.workbenches/<name>/` with:
   - `WORKBENCH.md` — the order and the gates
   - `GOAL.md` and `RELEASE.md`
   - `progress.md` and `learnings.md`
   - `stories/`, `tasks/`, `checks/`, and `tools/`
5. The coordinator detects the stack, copies the stack checks, creates the first task, and starts the first unit.

A workbench holds one outcome. A story is a user outcome. A task is work outside a story, such as continuous integration (CI), tooling, dependencies, migrations, or hooks.
A check is a runnable observation. A fresh agent runs every check.

## How it works

### The coordinator

The main model is the coordinator.
It reads `WORKBENCH.md`, chooses the first unit whose prerequisites are complete, and runs the unit.
It does not write every unit itself. It loads the story skill or the task skill and delegates the work.
It starts the story process, the fact gathering, the writing, the fresh review, and the checks.

### Stories

A story has an outcome, examples, terms, behaviours, features, laws, and scenarios.
The coordinator asks the owner the questions one at a time.
A writer agent records only the agreed answers.
A fresh review agent checks the records against the agreed examples.
Each feature has an executable specification and checks.

### Tasks

A task has an outcome with no user story: a CI fix, a dependency pin, a migration, a hook, or a tool.
It has `task.md`, optional scripts, and checks.
A blocking task runs before the story that needs it.

### Checks

Each check has a directory with `check.md` and the script or tool it needs.
`check.md` states the trigger, the prerequisites, the exact command, the expected observation, and the failure meaning.
The coordinator runs the checks in numeric order.
A fresh agent runs each check and returns the evidence.
The coordinator cannot mark a check passed without that report.

### Research approval

A research note needs an owner approval.
The note stores an exact quote, the session identifier, and a hash of the note body.
The check finds the quote in a user message in the session transcript.
The check can run as a `PreToolUse` hook on writes to `research/*.md`.

### Skills map

`ewe-skills/skills/letsbegin/skills.md` maps every skill to its path and the task that needs it.
The coordinator selects the rows for the workbench and writes them to `WORKBENCH.md` under `## Skills`.
It gives an agent only the skills that its task needs.

## Discovery

Claude Code scans one level under `skills/` and reads the `skills` list in `.claude-plugin/plugin.json`.
Codex scans the `skills/` tree recursively.
Both clients require the exact file name `SKILL.md`.

When you add a nested skill, add its directory to the Claude `skills` list.
Run `claude plugin validate .agents/ewe-skills` to see the list of skills that the plugin provides.

## Core principles

1. **Record only agreed work.** Do not record a story, a task, or research that the owner did not settle.
2. **One unit at a time.** Finish the current story, task, or feature before the next.
3. **A fresh agent runs every check.** The coordinator records the evidence.
4. **A check is a runnable observation.** A promise is not a check.
5. **One owner per topic.** A skill that repeats another skill points to it instead.
6. **Stack examples live in stack skills.** A process skill stays stack-neutral.
7. **No artificial-intelligence attribution.** No commit or pull request names a tool.
8. **Short progress, indexed learnings.** `progress.md` holds the active unit. `learnings.md` holds the lifetime record.

## Customize

### Add a skill

1. Create `ewe-skills/skills/<group>/<name>/SKILL.md`.
2. Write the front matter: `name`, `description`, and `metadata.law`.
3. Add the skill to `ewe-skills/skills/letsbegin/skills.md`.
4. If the skill is nested, add its directory to the `skills` list in `.claude-plugin/plugin.json`.
5. Run `claude plugin validate .agents/ewe-skills`.

### Add a group index

A group of related skills can have a `SKILL.md` at the group level.
The index states which sub-skill to read and in what order.
Do not add an index that only repeats the index one level down.

### Add an agent role

Create `agents/<role>.md` and follow the format of `main-agent.md` or `worker-agent.md`.

## Key documents

| Document | Purpose |
| --- | --- |
| `AGENTS.md` | The entry point and the role guide selection |
| `agents/main-agent.md` | The coordinator role |
| `agents/worker-agent.md` | The worker role |
| `ewe-skills/skills/letsbegin/SKILL.md` | The coordinator skill |
| `ewe-skills/skills/letsbegin/Coordinator.md` | The order, the gates, and the check contract |
| `ewe-skills/skills/letsbegin/skills.md` | The skills map |
| `ewe-skills/skills/letsbegin/templates/README.md` | The workbench templates |

## Troubleshooting

### A skill is not listed

- Check the file name. It must be `SKILL.md`, exactly.
- Check the folder. Claude Code scans one level under `skills/`.
- Add a nested skill directory to the Claude `skills` list.
- Run `claude plugin validate .agents/ewe-skills`.

### A check fails

1. Read `check.md`.
2. Run the command yourself.
3. Fix the cause in the owning unit.
4. Rerun the check in a new fresh agent.

Do not waive the check and do not reuse the earlier agent.

### A research note is blocked

Add the approval metadata to the note:
`approved`, `approved-by`, `approval-quote`, `session-id`, and `content-sha256`.
Run the check with `--hash` to get the body hash.
The quote must be an owner message in the session transcript.

### The workbench is missing

Run the coordinator. It creates `.workbenches/<name>/` from the templates.

## Contributing

1. Report an issue on GitHub.
2. Suggest an improvement.
3. Open a pull request.
4. Share a learning that helps a later agent.

Repository: https://github.com/ewe-studios/ewe-skills

## License

This repository is released under the MIT License.

## Credits

Developed by [Ewe Studios](https://github.com/ewe-studios).

---

**Version**: 8.4.0
**Last Updated**: 2026-12-04
**Repository**: https://github.com/ewe-studios/ewe-skills
