---
name: "Git Workflow"
description: "Commit and push a verified unit with no artificial-intelligence attribution."
approved: Yes
created: 2026-02-27
license: "MIT"
metadata:
  author: "Main Agent"
  version: "2.0"
  last_updated: "2026-12-04"
  tags: [git, version-control, workflow, commit, push, safety]
tools: [Bash]
files: []
---

# Git Workflow

## Commit and push

1. Verify the unit with the workbench checks.
2. Stage only the files for the unit.
3. Commit with a short subject and a short body.
4. Push the branch.
5. Confirm the commit on the remote.

Do not commit on the default branch. Create a branch first.
Commit one unit at a time. Do not mix two units in one commit.

## Commit message

```text
<Short summary, at most 50 characters>

<What changed and why, in one or two sentences.>
```

Example:

```text
Add the tenant ownership transfer

The SuperAdmin can transfer the sole TenantOwner. The transfer replaces
the former owner's policies in one transaction.
```

No artificial-intelligence attribution. Do not add `Co-Authored-By: Claude`, `Co-Authored-By: Codex`, `Generated with Claude Code`, `Generated with Codex`, or a tool link.
Write the commit as a person wrote it.

## Safety

Forbidden:

- `git push --force` or `-f`
- `git reset --hard`
- history rewriting that changes a shared branch
- `git rebase -i`
- `git commit --amend` on a shared branch

Allowed:

- `git add`, `git commit`, `git status`, `git push`
- `git pull`, `git fetch`, `git log`, `git diff`
- `git branch`, `git checkout`, `git stash`, `git merge`

## Correct your own commit

Before the push:

1. `git reset --soft HEAD~1`. The changes stay staged.
2. Make the fix.
3. `git add` the files.
4. Commit again.
5. Push.

After the push on your own feature branch:

1. Amend the commit.
2. `git push --force-with-lease`.

Do not rewrite a branch that another person uses.

## Merge conflict

1. `git pull`.
2. Resolve the conflict.
3. `git add` the resolved files.
4. Commit.
5. Push.

## Push failure

Read the cause. A network error, an expired credential, and a protected branch need different fixes.
Report a failure that you cannot fix. Do not retry without end and do not force.

## Confirm

After the push, run `git status` and `git log origin/<branch>..HEAD`.
An empty log means the remote has the commit.
