# Coordinator

The main model is the coordinator. The coordinator owns the workbench, the order, and the gates.
It does not write every unit itself. It loads the story or task skill and delegates the work.
It always runs the checks through a fresh agent.

## 1. Start the session

Ask the owner: **What are we working on today?**

If the owner already named the work, use their words. Do not ask again.

Then load this file and follow it. Do not write a story, a task, or a feature before you finish the steps below.

## 2. Find or create the workbench

A workbench lives at `.workbenches/<workbench-name>/` in the repository root.
Use a short lowercase name with hyphens. Example: `.workbenches/foundation-auth/`.

If the workbench exists, read these files before you do anything else:

1. `WORKBENCH.md`
2. `progress.md`
3. `learnings.md`

If the workbench does not exist, create it:

1. Create the directories:
   ```bash
   mkdir -p ".workbenches/<name>"/{stories,tasks,tools,checks}
   ```
2. Copy the templates from `templates/` in this skill:
   - `WORKBENCH.md`
   - `GOAL.md`
   - `RELEASE.md`
   - `progress.md`
   - `learnings.md`
3. Detect the stack. Read `Cargo.toml`, `package.json`, `pyproject.toml`, and any existing test commands.
4. Copy the matching stack checks into `.workbenches/<name>/checks/`:
   - `templates/stack-checks/rust/` to `checks/10-stack-rust/`
   - `templates/stack-checks/typescript/` to `checks/10-stack-typescript/`
   - `templates/stack-checks/python/` to `checks/10-stack-python/`
5. Copy the shared checks:
   - `templates/checks/research-approval/` to `tools/checks/research-approval/`
   - `templates/checks/docs/` to `checks/02-docs/`
   - `templates/checks/scenario-parity/` to `checks/03-scenario-parity/`
   - `templates/checks/git/` to `checks/04-git/`
   - `templates/checks/placement/` to `checks/05-placement/`
   - `templates/checks/spec-lock/` to `checks/06-spec-lock/`
   - `templates/checks/mutation/` to `checks/07-mutation/`
   - `templates/checks/determinism/` to `checks/08-determinism/`
   - `templates/checks/releasability/` to `checks/09-releasability/`
6. Create the first task from `templates/task.md`:
   - `tasks/01-map-the-feature-matrix/task.md`, for a Rust repository.
   - `tasks/01-map-the-checks/task.md`, for another stack.
7. Fill `WORKBENCH.md` with the purpose, the order, the gates, and the skills from `skills.md`.
8. Fill `progress.md` with the first unit.
9. Add the research approval hook, if the owner agrees. See section 9.

## 3. Workbench layout

```text
.workbenches/<name>/
├── WORKBENCH.md
├── GOAL.md
├── RELEASE.md
├── progress.md
├── learnings.md
├── spec-lock.json
├── stories/
│   └── <xx-story>/
│       ├── STORY.md
│       ├── features/<xx-feature>.md
│       ├── research/<xx-research>.md
│       └── checks/<xx-check>/{check.md, scripts, tools}
├── tasks/
│   └── <xx-task>/{task.md, scripts, tools}
├── checks/
│   └── <xx-check>/{check.md, scripts, tools}
└── tools/
    ├── checks/
    └── <shared scripts>
```

- `WORKBENCH.md` is the map. It states the order and the gates.
- `GOAL.md` and `RELEASE.md` hold the north star and the release order. The story skill writes them.
- `progress.md` holds the active unit only. Clear it when the unit closes.
- `learnings.md` holds the lifetime record. Its index is at the top.
- A story check lives in the story's `checks/` directory.
- A workbench check lives in the root `checks/` directory.
- Shared scripts live in `tools/`.

## 4. Choose the next unit

Read `WORKBENCH.md`. Choose the first unit whose prerequisites are complete.

A unit is one task or one story. A story is not a unit for implementation until its questions are closed.
For a story, the coordinator first runs the story discussion and writes the records. Then it runs the features.

Order rules:

1. A blocking task runs before any story that depends on it.
2. A story runs in the release order that `RELEASE.md` gives.
3. A story with open questions does not start its features.
4. A feature does not close until its checks pass.
5. A story does not close until its checks pass.
6. A new task can enter the order when the owner agrees. Record it in `WORKBENCH.md`.

For the chosen unit, read `skills.md` and select the skills that the unit needs.
Write them to `WORKBENCH.md` under `## Skills` if they are not there.
Give the worker and each check agent only the skills that their task needs.

## 5. Run a task

Load [tasks/SKILL.md](tasks/SKILL.md). Follow it.

1. Read `tasks/<xx-task>/task.md`.
2. Give the task to a worker with the scope, the files, the steps, the checks, the done-when, and the skill paths from `WORKBENCH.md` that apply.
3. Review the worker's report against the done-when.
4. Run the task checks through a fresh agent.
5. Record the result in `progress.md`.
6. Append each lasting finding to `learnings.md`.
7. Commit the verified task.

## 6. Run a story

Load [story/SKILL.md](story/SKILL.md). Follow it. Load [story/spec-by-example/SKILL.md](story/spec-by-example/SKILL.md) when you write the story and its features.

1. Agree the goal and write `GOAL.md`.
2. Agree the release order and write `RELEASE.md`.
3. For each story:
   - Ask the owner the questions. One open question at a time.
   - Spawn a fresh agent to gather the facts. Give it the skills for the stack and the facts it must gather. It reads the code, the tests, and the references. It returns evidence, not a design.
   - Give the agreed answers and the evidence to a writer agent. Give it `story/SKILL.md`, `story/spec-by-example/SKILL.md`, and the language implementation and test skills. The writer writes `STORY.md` and the features from those records only.
   - Spawn a fresh review agent with no conversation history. Give it the agreed examples, the scenarios, the laws, the research, the executable specification, and the verification skills. It reports mismatches. It does not edit.
   - Fix every mismatch before the next step.
4. For each feature:
   - Write the feature document and its executable specification.
   - Agree the feature document and its executable specification with the owner.
   - Commit the agreed files.
   - Record them in the spec lock:
     ```bash
     python3 checks/06-spec-lock/check.py lock <repo> .workbenches/<name>/spec-lock.json \
       --session-id <session-id> \
       --approval-quote "<the owner's words that approve the specification>" \
       .workbenches/<name>/stories/<xx-story>/features/<xx-feature>.md \
       <executable specification files>
     ```
   - Commit the lock file with the agreed feature.
   - The specification is now frozen. Implementation changes the system only.
   - Create the feature checks in the story's `checks/` directory.
   - Give the worker the language implementation and test skills.
   - Run the feature checks through a fresh agent. Run the spec-lock check too.
   - Fix every failure in the system. Never change a locked file to make the implementation pass.
   - If a locked specification cannot pass, stop. Report to the owner that changing the acceptance test would be the only way to make the implementation pass. The owner decides.
   - Rerun the check in a new fresh agent.
   - Run the mutation check through a fresh agent. It lists every production operation, changes one at a time, and proves that the locked specification kills each change. A surviving change is a failure. Report it to the owner. Never change the locked specification.
   - Run the determinism check through a fresh agent. The specification passes twice and in parallel. No test sleeps.
5. After the last feature:
   - Run the releasability check through a fresh agent. It fails on skipped tests, test filters, and `continue-on-error`.
   - Run the story checks in numeric order.
   - Record the result in `progress.md`.
   - Append each lasting finding to `learnings.md`.
   - Commit the verified story.

The `## Checks` table in `STORY.md` lists the story checks. The coordinator also reads the story's `checks/` directory and the workbench `checks/` directory. It runs every check whose trigger applies. A check in a directory does not need a row in the table.

### The specification is frozen

An agreed story, example, scenario, feature document, and executable
specification is the definition of done. The lock records the commit, the git
blob, and the SHA-256 of each file.

- Implementation changes the system until the specification passes.
- Implementation never changes the specification.
- Only the owner can revise a story, an example, or a scenario.
- The owner must identify the new behaviour or the correction and ask for the
  revision. Then relock and commit the revision.
- Never relock a change that the owner did not ask for.
- A specification that appears wrong goes back to the owner. Report that
  changing the acceptance test would be the only way to make the implementation
  pass. Do not change it.
- A surviving mutation means the specification does not prove an operation.
  Report it to the owner. Do not change the locked specification.

Run `checks/06-spec-lock/check.py check <repo> .workbenches/<name>/spec-lock.json`
at every gate and before every commit that changes the system.

## 7. The check contract

A check is a falsifiable observation. It is not a promise and not a summary.
Each check has its own directory with a `check.md` and the scripts or tools it needs.

`check.md` states:

- the check number and the trigger: `workbench`, `during-writing`, `after-feature`, or `after-story`
- the purpose and the law or claim it falsifies
- the prerequisites
- the exact commands to run
- the expected observation and exit code
- the meaning of a failure
- the evidence that the fresh agent must return

The coordinator runs the checks in numeric order.
A check without a runnable command is not a check. Change it or remove it.

## 8. Fresh agent rule

Every check runs in a fresh agent with no conversation history.
The coordinator gives the agent only:

- the path to `check.md`
- the workbench path and the unit identifier
- the files or commit under test
- the skill paths from `WORKBENCH.md` that the check needs
- the evidence format

The agent runs the commands. It reports `pass` or `fail`, the exact output, and the exit code.
The agent does not edit the workbench. It does not decide that a failure is acceptable.
The coordinator records the report. The coordinator cannot mark a check passed without the report.

If a check fails, the owning worker fixes the cause. Then a new fresh agent reruns the check.
Do not reuse the earlier agent and do not waive the check.

## 9. Skills map

`skills.md` lists every skill, its path, and when to use it.
The coordinator uses the map in four places:

1. When it creates the workbench, it selects the skills for the stack and writes them to `WORKBENCH.md` under `## Skills`.
2. When it chooses a unit, it selects the skills that the unit needs.
3. When it spawns a worker, it gives the worker only the skill paths that the task needs. It states why.
4. When it spawns a check agent, it gives the skill paths only when the check needs them.

Do not give an agent every skill. A short list of the right skills is better than a long list.
The agent reads each named file before it starts.
All paths are relative to `.agents/ewe-skills/skills/`.

## 10. Research approval

Every research note needs evidence that the owner approved it and understood it.
Use the quote-plus-hash rule:

The note starts with this front matter:

```yaml
---
approved: true
approved-by: user
approval-quote: "Yes, I approve this research note."
session-id: <session identifier>
content-sha256: <hash>
---
```

The script `tools/checks/research-approval/check.py` checks the note:

1. The required keys exist. `approved` is `true`. `approved-by` is `user`.
2. The SHA-256 of the note body matches `content-sha256`.
3. The session transcript contains `approval-quote` in a user message.
4. The quote contains an approval term, such as "approve", "approved", "I agree", or "I understand".

The script accepts a user message only when all these are true:

- `type` is `user`
- `isMeta` is not `true`
- `userType` is `external`
- the text is not a command wrapper, such as `<command-name>` or `<local-command-caveat>`

To add the hook, merge this into `.claude/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "$CLAUDE_PROJECT_DIR/.workbenches/<name>/tools/checks/research-approval/check.py --hook"
          }
        ]
      }
    ]
  }
}
```

The hook reads the tool input from standard input. It blocks a write to a note under a `research/` directory when the approval check fails.

## 11. progress.md

`progress.md` holds the active unit only. It states:

- the active unit
- what is done
- what is next
- the blockers
- the last check report

When the unit closes, remove its entry. Record the lasting result in `WORKBENCH.md` and `learnings.md`.
Do not grow `progress.md` into a history. The history is in the commits and `learnings.md`.

## 12. learnings.md

`learnings.md` holds the lifetime record. Put an index at the top:

```markdown
## Index

| ID | Topic | Unit | Date |
| --- | --- | --- | --- |
| L1 | <one line> | <unit> | <date> |
```

Put the detail under a matching `## L1` section.
Write one idea in each learning. State the cause and the effect. An agent can scan the index and read only the rows it needs.
Write only a non-obvious finding. Keep it to one or two lines. Use an arrow for cause → effect.
Show a short example only when it makes the finding clearer. Link the source, the check, or the commit.
Do not write a diary. A learning that does not help a later agent is noise.

## 13. Commit and push

Commit each verified unit. Keep the commit atomic.
Use the owner's project rules for the branch, the message, and the push.
Never add artificial-intelligence (AI) attribution.

Before a commit that changes the system, run the spec-lock check:
`python3 checks/06-spec-lock/check.py check <repo> .workbenches/<name>/spec-lock.json`.
A commit that changes a locked file fails the check. Do not bypass it.

If a commit fails a hook or a check, fix the cause. Do not bypass the check.

## 14. Failure handling

- A failed check goes back to the worker that owns the unit.
- A missing prerequisite becomes its own task. Do not hide it in a story.
- A decision that changes a settled record goes back to the owner. Update every affected record after agreement.
- A spec-lock failure means an agent changed an agreed specification. The agent reports the change to the owner at once. It states that changing the acceptance test to make the implementation pass is a violation. Never edit a locked specification to make a check pass.
- A bug found outside the unit becomes a GitHub issue with a severity. Do not expand the unit silently.

## 15. Future

A later workbench will make this process deterministic.
A new crate in `ewe_platform` will execute the steps through the agentic capabilities of `foundation_ai`.
That crate will own the order, the gates, and the check runs.
This file records the process now. It does not implement the crate.
