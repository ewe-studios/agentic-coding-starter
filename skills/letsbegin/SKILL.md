---
name: lets-begin
description: How do we begin any project, feature, idea or plan, whats our north star and how to do ensure its clear, concise, accurate and has clear context, words that clearly describe the entities, the relationships, so its all understandable and durable (changes in technical details does not change what we understood).
metadata:
  law: Always interact in ASD-STE-100 Simplified Technical English (STE)
---

# Let's begin

Help the owner explain what they want to make possible. Start with their words and their experience.

## When the work is clear

Keep each idea, goal, story, and scenario open until you and the owner agree on its meaning and intended outcome.
If either person has a question that affects that understanding, record it with the item.
Ask the owner one open question at a time. Update the item as you resolve each question together.
Reopen an item if a later discussion reveals a gap in that understanding.

## Find the goal together

Read the owner's own account first, if they have one. Ask one question at a time. Let each answer guide the next question.

Start with the outcome. Who wants it? What can that person do when they achieve it?
Ask what each term central to the story means to the owner, even when the word seems familiar.
If two people use the same word differently, agree on its meaning before using it in a story.

Write the north star in the owner's words. It describes the lasting outcome and why it matters.
Ask whether the goal still fits if the tools change tomorrow.

## Write and review GOAL.md

Keep `GOAL.md` at the root of the work. For a specification, use its root directory.
Describe the outcome, who wants it, and why it matters. Use their words for the people and things involved.
List the wants that follow from the goal. Record any question that still needs an answer.

For example, neighbours who lend tools might agree on this `GOAL.md`.

```markdown
# Share tools with neighbours

## North star

We want to borrow tools from each other so we can do occasional jobs without each buying the same tool.

## What we want

- As a borrower, I want to know which tools my neighbours are willing to lend.
- As an owner, I want to know who has my tool until I get it back.
- When we agree on a loan, we both want to know when the tool is due back.

## Open question

Who can confirm that the owner has the tool back?
```

Show the owner the draft. Ask whether it captures what they want in their own words.
Revise it together. Start the stories when the owner agrees on the goal.

## Give each want a scope

Discuss one want with the owner. Create its numbered story directory when that conversation begins.
Use the first draft to record what you have discussed and which question remains open.
A brief mention, an inference, or an idea for later belongs with the goal until that discussion begins.
Update the same story as the owner answers. Ask what unfamiliar words mean in this particular story.
Record scenarios the discussion establishes. Record research after investigating a question that arises from the discussion.
Use `00` for the overall journey. Link each want in `GOAL.md` to the scope that explains it.
The numbers give the reading order.

## Resolve a missing story first

When a question reveals a missing prerequisite, tell the owner what the current story assumes.
Pause that story. Ask one question at a time until the owner confirms the missing outcome.
Write the prerequisite story together. Return to the original story and check its starting conditions.

## Write the story before its features

Write `stories/<number>-<scope>/STORY.md` with the owner.
Name the story after an outcome that a person wants. Put standards that explain that outcome in the story's research.
Link to the part of `GOAL.md` that explains the want. Name the person, their situation, and their desired outcome.
Ask what changes for that person and what must stay true. Use their answers to define the focus.

For example, “As a tool owner, I want to know who has my drill until I get it back.”
The borrower changes when the owner lends the drill. The drill still belongs to the same owner.

Keep related feature files in `features/` beside `STORY.md`. Keep their supporting evidence in `research/`.

## Define the terms together

Start each `STORY.md` with `## Context` after its title. Define the terms the reader needs to understand this story.
For each term, explain who or what it names and how it relates to the other people or things.
The owner supplies the meaning. Ask one open question and wait for the owner's words.
Avoid suggested definitions, choices, and examples that imply an answer.
If the owner needs help, ask them to describe a familiar case in their own words.
Reflect their answer using their terms. Ask them to clarify anything you still do not understand.
Keep two terms separate until the owner explains their relationship.

If the story says “platform owner,” first ask, “What is a platform in this story?”
Record the open question in the story context. Pause any scenario that depends on the answer.
Once you agree, replace the question with the shared definition.

Start each feature description with `Context:` directly below the feature title.
Use plain sentences before any background, rule, or scenario. Include the agreed meanings the reader needs for that feature.
When the owner clarifies a term, update the story and every feature that uses it.

## Clarify one rule at a time

Ask what is true at the start, who acts, and what happens next.
Ask what the person can observe afterwards. Which things change? Which things must stay the same?
Explore a second case when it helps define a limit. Review the rule with the owner.

Write one Gherkin rule per `.feature` file. Keep related scenarios in that file.
Use `Given` for the situation, `When` for the action, and `Then` for the observable result.
Use `And` for another condition or result. Describe the experience in language the person would use.

For example, an owner says, “I want to lend my tools and still know which ones belong to me.”
Ask, “When Lee lends Jo a drill, what changes for each person?”

```gherkin
Feature: Lend a tool

  Context:
    The owner is the person the tool belongs to.
    The borrower is the person who takes the tool and agrees to return it.

  Rule: Lending a tool preserves ownership

    Scenario: Jo borrows Lee's drill
      Given Lee owns a drill
      When Lee lends the drill to Jo
      Then Jo has the drill
      And Lee still owns it
```

## Place research with the story

Establish the goal and story scopes with the owner before inspecting code or presenting a design.
Write each research note in Simplified Technical English. Start with the specific question the owner needs to answer.
Review the note against all five requirements before sharing it.

1. Clarify the question in the owner's terms. Explain why its answer matters here.
2. Ground the explanation in evidence. Show how the relevant part of the subject works in this case.
3. Resolve doubts that affect the answer. Use a concrete example to distinguish plausible interpretations.
4. Close a knowledge gap. State what the evidence establishes and what still needs investigation.
5. Support a decision. Explain why the findings support a choice, narrow the options, or justify deferring a decision.

Use these requirements to judge the content. Choose headings that suit the question.
Use factual prose for research. Reserve personal accounts for stories and Gherkin for feature files.
Record findings under `stories/<number>-<scope>/research/`. Group findings that support the same rule or related scenarios.
Link each finding to its source and the feature it supports. Record relevant code locations and observed results here.
Explain which unusual case the evidence supports. Identify any result that still needs a check.
Keep the story and its features focused on people, actions, and observable results.
When earlier research exists, identify its related stories first. Move those notes when the owner asks.
