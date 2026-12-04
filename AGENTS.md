---
purpose: Central entry point for AI agent configuration
description: Simplified agent system with skill-based architecture
version: 6.2.0
last_updated: 2026-11-01
---

# Agent Configuration

1. If you are started by the user, then read [./agents/main-agent.md]
1. If you are started by another agent then read [./agents/worker-agent.md]

## Core Principle

Read your role guide in `agents/`. Load only the skills your task requires.
All skills belong in `ewe-skills/skills/`. Read each skill from `ewe-skills/skills/<name>/SKILL.md`.

---

## Critical Reminders

1. **Retrieval-Led Reasoning**: Read codebase FIRST, follow discovered patterns, verify assumptions
2. **Skills-Based**: Load only required skills, not everything
3. **Main Agent**: Orchestrator only - delegates ALL work
4. **Verification Required**: NO commits without verification passing
5. **Incomplete Implementation Check**: MANDATORY first check in verification
6. **Sub-agents**: Report changes and checks to the coordinator.
7. **Context Optimization**: Load ONLY what you need
8. **Write in ASD-STE100 Simplified Technical English (STE)**: every response, specification, document, code comment, commit message and pull request uses STE. Use at most 20 words in a step sentence and 25 words in a description sentence. Use the active voice and the simple present tense. Give one idea in each sentence. Spell out each abbreviation at its first use in each document. 
9. Add hooks that remind you to only respond in ASD-STE-100 gramma level if missing.

**Enforcement**: Before any implementation, agents MUST demonstrate retrieval by:
1. Searching for similar implementations
2. Reading relevant existing code
3. Checking project conventions
4. Following discovered patterns

## Context Management

**When approaching 80% token context usage**:

1. Write summary to PROGRESS.md (what's done, what's next)
3. Clear context, reload from saved files
4. Continue work

**PROGRESS.md must include**:
- Completed work list
- Files modified with specific changes
- Remaining tasks (numbered steps)
- Next immediate action

---

## Directory Structure

```
.agents/
├── AGENTS.md           # This file
├── agents/             # Agent documentation (read your own)
├── ewe-skills/         # Shared skill package
│   └── skills/         # One directory per skill
└── templates/          # File templates

.workbenches/           # Workbenches: WORKBENCH.md, stories, tasks, checks, tools
specifications/         # Legacy specifications. Move one only when the owner touches it.
documentation/          # Read for modules you're changing
```
