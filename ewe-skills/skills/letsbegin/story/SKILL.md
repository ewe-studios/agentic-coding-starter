---
name: lets-begin-story
description: Run a story inside a workbench. Agree the north star and each term with the owner. Write GOAL.md, then break each want into stories, features, and releases.
metadata:
  law: Always interact in ASD-STE-100 Simplified Technical English (STE)
---

# Story

The coordinator loads this skill for a story. The workbench is `.workbenches/<name>/`.
All paths in this file are relative to the workbench root. Do not create the workbench here.
The coordinator owns the order and the checks. This skill owns the story discussion and the records.

Help the owner explain what they want to make possible. Start with their words and their experience.

## The chain

The story moves from the vague to the concrete in this order:

1. Goal: the lasting outcome the owner wants.
2. Examples: the concrete stories in the owner's words. They make the goal real.
3. Narratives: the atomic events in each example, in order.
4. Activities: the groups of narratives that serve one purpose.
5. Behaviours: what the system does to make the outcome possible.
6. Features: the state, the laws, and the scenarios for a group of behaviours.
7. Executable specification: the scenarios, run as tests.
8. Protocol driver: the adapter the executable specification uses to reach the system. Implementation only.

Do not start at step 5. The examples and their narratives make the behaviours concrete.
The protocol driver is last. It is not a story, a feature, or a behaviour.

## The specification is frozen

The agreed story, examples, narratives, activities, behaviours, and scenarios
define what done means. Once the owner agrees to them, they are frozen.
Implementation changes the system to meet them. Implementation never changes
them.

Only the owner can revise a story, an example, or a scenario. The owner must
identify the new behaviour or the correction and ask for the revision. Never
revise the specification on your own. If it is wrong, stop and report it to the
coordinator. State that changing the acceptance test would be the only way to
make the implementation pass, and that doing so is a violation.

The [spec-lock check](../templates/checks/spec-lock/check.md) records the agreed
files and proves that they did not change.

## Read the assigned skills

The coordinator gives you the skill paths from `WORKBENCH.md` `## Skills` that this story needs.
Read each named file before you write or review the story.
Do not read every skill. Read only the skills that the task needs.
For Rust code, read the Rust skill. In `ewe_platform` or a related project, follow the platform rules as well.

## Record only settled work

Discuss each idea, goal, story, feature, and research question with the owner before you record it.
Keep unresolved questions and possible future work in the conversation.
For unknowns, ask one open question at a time. Discuss every known question that affects the current scope.
An item is settled when you and the owner agree on its meaning and outcome, with all known questions answered.

## Confirm clear answers

Always write questions in bold. Always write each suggested or default answer in bold.
When the earlier conversation gives clear answers, group two or three related confirmations in scope.
State that the owner may agree with or correct each suggested answer.
Treat every suggested or default answer as provisional until the owner confirms it.
For unknowns, ask one open question at a time. Do not lead with choices, suggestions, or a default answer.
Record the agreed item and finish the current scope before you start the next scope.
If new facts change a decision, discuss the change with the owner. Revise affected records when you agree again.

## Find the goal together

Read the owner's own account first, if they have one. Use the confirmation rule for clear earlier answers. Let each answer guide the next question.

Start with the outcome. Who wants it? What can that person do when they achieve it?
Ask what each term central to the story means to the owner, even when the word seems familiar.
If two people use the same word differently, agree on its meaning before using it in a story.

Describe the lasting outcome and why it matters in the owner's words. This is the north star.
Ask whether the goal still fits if the tools change tomorrow.

## Write and review GOAL.md

Keep `GOAL.md` at the root of the workbench. For a workbench, use its root directory.
Describe the outcome, who wants it, and why it matters. Use their words for the people and things involved.
List the wants that you and the owner agree belong to the goal.

For example, neighbours who lend tools might agree on this `GOAL.md`.

```markdown
# Share tools with neighbours

## North star

We want to borrow tools from each other so we can do occasional jobs without each buying the same tool.

## What we want

- As a borrower, I want to know which tools my neighbours are willing to lend.
- As an owner, I want to know who has my tool until I get it back.
- When we agree on a loan, we both want to know when the tool is due back.
- As an owner, I want to confirm when I have my tool back.
```

Review the proposed wording with the owner in conversation. Ask whether it captures what they want.
Write `GOAL.md` after you agree on the goal. Then start the first story discussion.

## Give each want an example

A story is a vague goal or wish. It needs an example to make it concrete.
Discuss one want with the owner. Ask for a concrete example: who wanted what, what happened, and in what order.
Write the example story in the owner's words first. Do not split it into parts yet.

Then extract from that example:

A narrative is one event in the example. It is specific, atomic, and in order.
For example: wake up, brush the teeth, take a bath, go downstairs, cook breakfast.

An activity groups the narratives that serve one higher-level purpose.
For example: get up, get clean, prepare for the day, get to work, deliver a package.
An activity is not a narrative.

Show the example story first. Under it, show the narratives in order, grouped by their activities.

[Example story]
[Activity 1]
[[Narrative] [Narrative] [Narrative]]
[Activity 2]
[[Narrative] [Narrative] [Narrative]]

The narratives and the activities give the words for the story.
Use story mapping to show which stories use an activity and its narratives.
One story can use more than one activity. The story then shows how several parts work together.

A story is the slice of work that makes the want possible.
It uses the activities and the narratives to reach the outcome.
The story breaks into features.
Each feature is a part of the story that a reader can follow from start to end.
Keep related work together in one feature. Do not make a feature for each small step.

This lets you and the owner agree on what the story covers.
It also lets you set the priority of the story.
Then you can group stories into releases and decide what to ship first.

Link each want in `GOAL.md` to its story after you write that story.
Finish the current story scope, including its features and research, before you start the next scope.

## Arrange stories into releases

Put `RELEASE.md` beside `GOAL.md`.
Write one section for each release. Give each section a number in ship order.
The release number is not a story number.
List the stories in the release. Add the estimate and the deadline.
For example:

```markdown
# Releases

## 01 - Foundations

This release delivers the foundations. It delivers these stories.

- [Story title]
- [Story title]
- [Story title]
- [Story title]

### Estimation

The work we estimate for these stories.

### Deadline

The date we want this release.

```

Move a story to another release when its priority changes.
Add a release when a story becomes more important.
A release shows the product state when it ships. It also shows the product capability.

## Resolve a missing story first

When a question reveals a missing prerequisite, tell the owner what the current story assumes.
Pause that story. Ask one open question at a time until the owner confirms the missing outcome.
Treat the prerequisite as part of resolving the current scope. Record the prerequisite story once it is settled.
Return to the original story and check its starting conditions with the owner.

## Follow the story and feature process

Load [spec-by-example/SKILL.md](spec-by-example/SKILL.md) when you write the story and its features.
It writes `STORY.md` and each feature document in the story's `features/` directory.

## Write the story before its features

Record the agreed story in `stories/<number>-<scope>/STORY.md`.
Use `00` for the overall journey. Use the other numbers to show the reading order.
Name the story after an outcome that a person wants. Put standards that explain that outcome in the story's research.
Link to the part of `GOAL.md` that explains the want. Name the person, their situation, and their desired outcome.
Ask what changes for that person and what must stay true. Use their answers to define the focus.

For example, “As a tool owner, I want to know who has my drill until I get it back.”
The borrower changes when the owner lends the drill. The drill still belongs to the same owner.

Keep each feature document in `stories/<number>-<scope>/features/`. Name each one `<number>-<feature>.md`.
Keep their supporting evidence in `research/`.
Keep the story's checks in `stories/<number>-<scope>/checks/`.
The `## Checks` section of `STORY.md` lists each story check in numeric order. It states the trigger: `during-writing`, `after-feature`, or `after-story`. Workbench checks live in the workbench `checks/` directory.
Create each check directory with the check contract in `../Coordinator.md` section 7.

## Define the terms together

Start each `STORY.md` with `## Context` after its title. Define the terms the reader needs to understand this story.
For each term, explain who or what it names and how it relates to the other people or things.
The owner supplies the meaning. Ask one open question and wait for the owner's words.
Avoid suggested definitions, choices, and examples that imply an answer.
If the owner needs help, ask them to describe a familiar case in their own words.
Reflect their answer using their terms. Ask them to clarify anything you still do not understand.
Keep two terms separate until the owner explains their relationship.

If the story says “platform owner,” first ask, “What is a platform in this story?”
Discuss the term before you continue with any scenario that depends on it.
Include the shared definition when you record the story.

Start each feature description with `Context:` directly below the feature title.
Use plain sentences before any background, rule, or scenario. Include the agreed meanings the reader needs for that feature.
When you agree that a definition changes, update the story and every feature that uses it.

## Clarify one law at a time

Ask what is true at the start, who acts, and what happens next.
Ask what the person can observe afterwards. Which things change? Which things must stay the same?
Explore a second case when it helps define a limit. Review the law with the owner.

Write the feature after you agree on its laws and scenarios.
Write one Gherkin `Rule` for each law in the feature document. Keep the related scenarios in that document.
Use the law statement in the `Rule` line. Do not repeat the law ID; the `Laws` table holds it.
Use `Given` for the context before the trigger, `When` for the trigger, and `Then` for the observable result.
Use `And` for another condition or result. Describe the experience in language the person would use.

Do not fix a value in the scenario when the value is not the behaviour.
Name the role of the value: "the configured owner address", "the correct secret", "an incorrect secret".
The test or the scenario DSL chooses the concrete value.
Use a literal only when the literal is the behaviour: a boundary, a format rule, or the exact case the scenario is about.
Do not name the interface. Say "enters the email address", not "types into the email field".
Use "I" for one actor. Name the actors when two people interact.

`Given` and `When` are not "state versus action". They are context versus trigger.
A step can change state in either block. Choose by the scenario's purpose, not by whether the step changes state.
Put the action under test in `When`. Do not hide it in `Given`.
If a step is only a precondition, prefer `Given`. If it is part of the event under test, `When` is fine.
Keep one trigger block. The `Then` observes the result of that block.
The `Then` never repeats the action. It asserts on the state that the `When` produced.
Every claim has at least one assertion. Never write an empty step.
If a step only sets context, assert that context. If it has nothing to assert, remove it.

For example, an owner says, “I want to lend my tools and still know which ones belong to me.”
Ask, “When Lee lends Jo a drill, what changes for each person?”

```gherkin
Feature: Lend a tool

  Background:
    Given Lee owns a drill

  Rule: Lending a tool preserves ownership

    Scenario: Jo borrows Lee's drill
      When Lee lends the drill to Jo
      Then Jo has the drill
      And Lee still owns it
```

## Place research with the story

Agree on the goal and the focus of the current story before you inspect code or present a design.
Investigate the question from the current discussion. Share the findings with the owner in conversation before writing the research note.
Explain what you needed to learn, what the evidence shows, and why it matters for this story.
Use a concrete example from the story to show which outcome or decision the finding affects.
Ask how the owner understands the finding and its effect. Discuss any doubts or corrections one at a time.
Wait until the owner confirms the shared understanding and decision. Then record the research and update the affected story and features.
Write the research note after you agree on what the evidence establishes and which decision it supports.
Write the note in Simplified Technical English. Start with the specific question the owner needs to answer.
Review the note against all five requirements before you record it.

1. Clarify the question in the owner's terms. Explain why its answer matters here.
2. Ground the explanation in evidence. Show how the relevant part of the subject works in this case.
3. Resolve doubts that affect the answer. Use a concrete example to distinguish plausible interpretations.
4. Close the knowledge gap. State what the evidence establishes and where that result applies.
5. Explain the agreed decision. Show how the evidence supports it.

Use these requirements to judge the content. Choose headings that suit the question.
Use factual prose for research. Reserve personal accounts for stories and Gherkin for feature files.
Record findings under `stories/<number>-<scope>/research/`. Group findings that support the same law or related scenarios.
Link each finding to its source and the feature it supports. Record relevant code locations and observed results here.
Explain which unusual case the evidence supports. Verify results that affect the decision before you record them.
Keep the story and its features focused on people, actions, and observable results.
When earlier research exists, identify its related stories first. Move those notes when the owner asks.
Record what you researched and what the owner said when you shared it.
If you did not share it, state that. Never claim the owner accepted it.
