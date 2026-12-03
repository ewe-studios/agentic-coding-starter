---
name: spec-by-example
description: Turn an agreed story into STORY.md and feature documents with laws, scenarios, verification evidence, and an executable specification.
metadata:
  law: Always interact in ASD-STE-100 Simplified Technical English (STE)
---

# Specification by example

## Overview

`letsbegin` agrees the goal and the story with the owner. It starts from `GOAL.md`, then extracts the story through its narratives, activities, and examples.

This skill turns that story into these records:

- `stories/<number>-<scope>/STORY.md`
- one feature document for each feature, in `stories/<number>-<scope>/features/<number>-<feature>.md`

A feature document holds the Gherkin scenarios, the laws, the invariants, the verification evidence, and the executable specification. Confirm each detail with the owner before you record it.

## The iron rule

Every record contains only what the owner discussed and agreed.
The owner must recognise every item in the record.
If an item was not discussed, remove it.
The owner must understand every item.

## Examples

Discuss the examples with the owner. Two values that test the same behaviour are one example. A calculator that adds 10 and 20, then 30 and 10, is one example.

Each story needs one positive example and one negative example.

1. The positive example shows the wanted outcome.
2. The negative example shows what must not happen. State the condition that makes it negative.

Every example must be precise and testable. It must describe a business function. It must not describe software or technical design.

## The method: six steps, in this order

Do not start with types or files. Start with sentences.

### Step 1: Write the story in STORY.md

Take the agreed story from the letsbegin discussion. Record it in `stories/<number>-<scope>/STORY.md`. Use the template below.

List the behaviours that the story must demonstrate. Write each behaviour as one sentence with a subject, a verb, and an object. A reader who does not know the code must understand it.

```
B1: A caller starts a sandbox from a root file system.
B2: A caller runs a command and reads its output while it runs.
B3: The guest stops answering during a command.
```

Rules:

- One behaviour is one thing that an actor wants. Take it from the examples, narratives, and activities that you agreed with the owner.
- Write the failing behaviours too ("the payment fails", "the guest stops answering"). A failed operation is a state. It needs its own law.
- Give each behaviour an ID (`B1`, `B2`). The scenarios and tests refer to it.

### Step 2: Extract the nouns and the verbs

- The nouns of the behaviours are the entities and the value objects.
- The verbs are the operations.
- Do not cut a real verb to keep a list short. A missing verb becomes a special case in the code, and special cases hide bugs.

Separate two kinds of verb:

| Kind | Meaning | Example |
|---|---|---|
| Entity verb | Changes one entity. It has a clear guard or a clear inverse. | `spawn`, `signal`, `debit` |
| Behaviour verb | Changes several entities for one behaviour. It owns the step order and the failure result. | `create sandbox`, `checkout` |

Expose the verbs through a small interface. A fat interface exposes more than the feature needs.
A small interface forces a clear decision about the code and the driver.
The driver uses the same interface.

### Step 3: Define the scope

The scope is the set of things that work together for one feature. It has a clear edge.

Write:

1. **Inside**: the entities that the feature owns.
2. **Outside**: the things that the feature uses and does not own. Name the owner of each one.
3. **One writer for each piece of data.** For each entity, name the one module that can change it. Other code reads a view or calls a verb.
4. **The words**: one word for one thing. The code uses the same words. If two scopes use one word for two things, say so.

Use a table for the entities (name, meaning, owner) and a table for the verbs (verb, trigger, effect).

### Step 4: Find the laws

A law is a sentence that is true for every valid input and every valid sequence of operations. A law does not call the implementation.

Ask **five questions of each verb**:

1. What does it change?
2. What must it never change?
3. What is its inverse? If it has none, say so.
4. What happens when it is applied two times? (rejected, ignored, or applied again)
5. What happens when it is reordered with a **different** verb? Run both orders.

A pair of verbs is **independent** (both orders agree), **enabling** (the first makes the second possible) or **competing** (both want one limited thing; the first wins).

Ask **three questions of each entity**:

1. What is conserved? (a total that cannot change)
2. What is bounded? (a value that must stay in a range)
3. What is linked to another entity? (a fact that is in two places and must agree)

The answers are the laws. Name each kind:

| Kind | Shape |
|---|---|
| Conservation | A total does not change. |
| Bound | A value stays in a range. |
| Inverse | Verb B undoes verb A. |
| Idempotence | A second call has no more effect, or is rejected. |
| Ordering | Verb A must come before verb B. |
| Monotone | A value only moves one way. |
| Freeze | A value does not change after a point. |
| Linkage | Two entities agree about a fact. |
| Atomicity | A failed behaviour leaves no partial change. |

Fill in the law worksheet for each entity before you write a scenario:

```
Entity: ____________________
Conserved value:         ____________________
Bound:                   ____________________
Inverse pairs:           ____________________
Idempotent verbs:        ____________________
Ordering pairs:          ____________________
Monotone values:         ____________________
Freeze points:           ____________________
Links to other entities: ____________________
```

Answer all the questions clearly.

**Bad laws.** Do not write these:

- A tautology: "the function returns what it returns".
- A copy of the code. Write the law from the requirement, not from the implementation.
- An end-state-only law: "after `pay` two times, the status is PAID". It cannot see the second call. Say what the second call must do.
- A vague subject: "the system works". Name the value, the operation and the relation.

### Step 5: Write the law lists

From the laws and the behaviours, write four short lists. Each line is one sentence that you discussed and agreed with the owner. The record contains nothing that the owner did not discuss or agree with.

| List | Content |
|---|---|
| **Invariants** | The laws that are true at every moment. Number them (`I1`, `I2`). |
| **Must have** | The things that must exist when the feature is done (a type, a mode, a limit). |
| **Must do** | The actions that the feature must take in each case (clean up, report, reject). |
| **Must not** | The actions that are forbidden, also when they look useful. |

### Step 6: Write each feature document

Write each feature in `stories/<number>-<scope>/features/<number>-<feature>.md`. Use the template below.

Write acceptance scenarios in Given / When / Then form (Gherkin).

```gherkin
Scenario: A missing program does not start
  Given a ready sandbox
  When the caller runs ["/no/such/program"]
  Then the call fails with NotFound
  And no process started in the guest
```

Rules:

- One scenario checks one behaviour. Its name is the behaviour.
- Use one Gherkin `Rule` for each law. Put the scenarios for that law under the rule.
- `Given` is state. `When` is one action. `Then` is what an outside observer sees. Use `And` for another condition or result.
- Use `Background:` for the steps that every scenario needs. Do not write `Context:` inside Gherkin.
- Check the outcome of the call, not only the end state. A rejection that returns quietly is not a rejection.
- Write one scenario for each failing behaviour.
- Use real values (`exit 7`, `4096 bytes`), not "some value".
- Each scenario becomes one named test. The scenario text and the test name match.
- A driver (the code under `Given` and `When`) translates. It does not decide. A driver that hides a law moves the law out of the system.

## Executable specifications

An executable specification uses runnable scenarios as tests. Each scenario defines the behaviour the user needs. Use terms from the user's work.
A driver translates each scenario step into operations on the system. Keep interface details, such as which button to click, in the driver.

This scenario describes how to use a specific sign-in form. A change to the form can require changes to the scenario.

Wrong specification:

```gherkin
Scenario: A user signs in through the login form
  Given the application is ready
  And "scott" is an authorized user
  When I enter "scott" into the username field
  And I enter the correct password into the password field
  And I click the "Log in" button
  Then the application opens the home page
```

This scenario describes the access the user needs. The driver can change how the user signs in while the scenario stays the same.

Correct specification:

```gherkin
Scenario: An authorized user gets access to their accounts
  Given the application is ready
  And "scott" is an authorized user
  When "scott" signs in with valid credentials
  Then "scott" can access their accounts
```

### Executable specification checks

- Write short, precise scenarios that a reader can understand.
- Work from the outside in. Start with the behaviour the user needs to reach the goal.
- A specification tests each behaviour clearly, not every variation. Use unit tests and integration tests for the larger variation checks from test-driven development (TDD).
- State the user need, the business action, and one observable outcome.
- Start each scenario with the system ready for use.
- Write each scenario first. Keep it small, simple, and fast to run. It must be easy to write, read, and follow. A small scenario keeps its test small. A large scenario is a bad smell.
- Run scenarios against the system or a simulation that represents production behaviour.
- Use the scenarios to guide development and define when the feature is complete.
- Keep the specification stable when the implementation changes. Update it when the user or the business need changes.
- When a scenario fails, check whether the driver mistranslates a step or the system fails to meet the specification.

### Executable specifications and unit tests

Start with behaviour-driven development (BDD). Write a failing scenario that captures a user outcome.
Keep the scenario as a specification that runs as the system changes.

Then use test-driven development. Write unit tests to guide the design and verify the code that makes the scenario pass.
A unit test checks a small part of the implementation. It gives fast feedback on a return value, state change, or interaction.

Keep both checks when the overlap makes the result clearer or increases confidence. Let user outcomes guide which implementation details need unit tests.


## The STORY.md record

Use this template for `stories/<number>-<scope>/STORY.md`.

```markdown
# Become the sole platform owner

## Product goals

- [First-time setup](../../GOAL.md#first-time-setup)
- [Separate sign-in and administration apps](../../GOAL.md#separate-apps)

## Context

The marketplace is the platform in this example. The platform owner runs the marketplace and grants access to market providers.
A market provider can register and create a market. The provider signs in to perform actions on their own shop.
The marketplace checks whether the provider may perform each requested action. Access to one shop gives no access to another shop's information.

## Owner's outcome

As the person who sets up the marketplace, I want to become its sole owner.
I can then manage the marketplace before any shop exists. The platform calls this owner the SuperAdmin.

## Start

The new platform is available. It has no owner and no shops.
I have the setup secret and control the email address configured for the owner.

## Behaviours

- B1: I become the sole platform owner.
- B2: First-time setup closes after I become the owner.
- B3: I cannot become the owner with an incorrect setup secret.

## Examples

The examples we extracted from the owner during the conversation.
Each example lists its narratives in order, grouped by activity.

### Prove control of the owner address

1. I sign in to the platform.
2. I supply the setup secret.
3. I receive a verification message at the configured owner's email address.
4. I use the message to prove I control that address.

### Become the owner

1. I become the sole owner and can use the platform administration app.

### Fail to prove control of the owner address

1. I sign in to the platform.
2. I supply an incorrect setup secret.
3. I do not gain owner authority. First-time setup remains open.

## Entities and aggregates

The entities we extracted from the examples.
Name the aggregate that works across several entities.

## End

The platform establishes my ownership and closes first-time setup together.
I can manage the platform without a shop account. The platform still has no shops.

## Authority and boundaries

The things I own and the things I do not own.
```

## The feature document

Each feature document has these sections, in this order.

1. `Context`: the agreed meanings of the terms this feature uses.
2. `Scenarios`: the Gherkin rules and scenarios.
3. `Verbs (actions)`: the operations this feature owns.
4. `Scope`: the edge of the feature. State what it owns and what it must not touch.
5. `Laws`: the laws that every input and every sequence must obey.
6. `Invariants`: the laws that are true at every moment.
7. `Verification`: the decision for each check. List the deterministic checks first. List the agentic checks last.
8. `Implementation`: the executable specification and the expected results. Do not include the implementation.

Use this template.

````markdown
# Feature: Establish the platform owner

## Context

The platform in this example is the marketplace. Its owner runs the marketplace and grants access to market providers.
A provider can register and create a market. Each shop keeps its own information.

## Scenarios

```gherkin
Feature: Establish the platform owner

  Rule: Only one person can become the platform owner

    Scenario: I establish ownership before any shop exists
      Given the new platform is available and has no owner
      And there are no shops
      When I sign in to the platform
      And I supply the correct setup secret
      And I complete verification at the configured owner's email address
      Then I become the sole platform owner
      And first-time setup closes
      And I can use the platform administration app
      And there are still no shops

    Scenario: I supply an incorrect setup secret
      Given the new platform is available and has no owner
      And I sign in to the platform
      When I supply an incorrect setup secret
      Then I do not gain owner authority
      And first-time setup remains open

    Scenario: I do not complete verification at the owner's email address
      Given the new platform is available and has no owner
      And I sign in to the platform
      And I supply the correct setup secret
      When I leave verification at the configured owner's email address incomplete
      Then I do not gain owner authority
      And first-time setup remains open

    Scenario: I try first-time setup after the platform establishes its owner
      Given the platform has an owner
      When I try to start first-time setup
      Then I cannot start first-time setup
      And the existing owner keeps sole owner authority

    Scenario: I try first-time setup while the platform is unavailable
      Given the platform cannot confirm whether it has an owner
      When I try to start first-time setup
      Then I cannot start first-time setup
      And I gain no owner authority

    Scenario: Two people try to finish first-time setup together
      Given the platform has no owner
      And two people have each met the setup requirements
      When both try to claim ownership at the same time
      Then only one person becomes the owner
      And first-time setup closes
```

## Verbs (actions)

The operations this feature owns.

| Verb | Kind | Trigger | Effect |
|---|---|---|---|
| `establish_owner` | Behaviour | a person supplies the setup secret and proves the owner address | the person becomes the only owner; setup closes; a failure changes nothing |
| `verify_address` | Entity | the person uses the setup message | the platform records that this setup proved the owner address |
| `read_owner` | Entity | a caller asks for the owner | the platform returns the owner identity; it never returns the setup secret |

## Scope

The scope and edges of this feature. It shows what the feature owns and what it must not touch.

**Inside:** `Owner`, `OwnerView`, `OwnerAddress`, `SetupSecret`, `SetupToken`, and the setup state.

**Outside:**

- the email sender, owned by the notification feature
- the sign-in session, owned by the session feature

**One writer:** `Ownership` is the only module that changes `Owner`. Other code reads `OwnerView` or calls a verb.

**Words:** "owner" means the person with authority over the whole platform. "Administrator" means a person with authority in one company.

## Laws

The laws that every input and every sequence must obey. Code and tests can change. The laws stay.

| Law | Kind | Statement |
|---|---|---|
| L1 | Ordering | `establish_owner` succeeds only while setup is open. |
| L2 | Freeze | After the platform has an owner, setup stays closed. |
| L3 | Idempotence | A second `establish_owner` call fails and changes nothing. |
| L4 | Atomicity | A failed `establish_owner` leaves no owner and keeps setup open. |
| L5 | Linkage | The owner identity and the proven address always agree. |
| L6 | Bound | The platform has one owner at most. |
| L7 | Bound | The setup secret stays inside the setup path. |

## Invariants

The laws that are true at every moment. Number them (`I1`, `I2`).

| Invariant | Statement |
|---|---|
| I1 | The platform has zero owners or one owner. It never has two. |
| I2 | After the platform has an owner, first-time setup stays closed. |
| I3 | The setup secret never appears in `OwnerView` or in a log. |

## Verification

Record each check as a decision. State the check that we will run.
If a check does not fit this feature, write "Not applicable" and the reason.
The deterministic checks run first. The agentic checks run last.

### Deterministic and agentic checks

#### Deterministic checks

**Formal proof.** Not applicable. The laws are simple state conditions, and the executable specification covers them.

**Driver checks.** A business behaviour has one concrete interface. The interface states the expected behaviour.
For example, the `Establish the platform owner` feature has this interface:

```rust
pub trait OwnerService {
    fn establish_owner(
        &mut self,
        address: OwnerAddress,
        secret: SetupSecret,
    ) -> Result<OwnershipEstablished, OwnerError>;

    fn verify_address(
        &mut self,
        token: SetupToken,
    ) -> Result<AddressVerified, OwnerError>;

    fn read_owner(&self) -> OwnerView;
}
```

The `Ownership` service implements this trait. The specification calls it in process.
`HttpOwnerDriver`, `RpcOwnerDriver`, and `PageOwnerDriver` also implement it.
The executable specification uses any implementation.
See the [Rust example](examples/rust.md) and the [Python example](examples/python.md) for the code.

**Stack tools.** `cargo check` and `cargo clippy` run locally and in CI.

**Syntax tree checks.** A Tree-sitter check rejects a direct write to the owner record. It runs locally and in CI.

#### Agentic behaviour checks

An agent runs all six scenarios against the page. It checks the owner badge, the setup message, and the closed setup page.

#### Agentic code checks

An agent checks the change after the deterministic checks pass. It checks the style, the structure, the required features, and the coding rules in `AGENTS.md`.

## Implementation

The executable specification defines what the agent must build.
It matches the feature, the laws, the verbs, and the entities. It states the expected result for each check.
Each scenario takes one driver. The test runner calls every scenario with every driver.
The agent writes the code in the selected coding standards to pass this specification. This document does not contain the implementation.

### Executable specification that proves this

| Law or behaviour | Verb or entity | Executable specification | Expected result |
|---|---|---|---|
| I1 | `Owner` | `ownership_never_has_two_owners` | the platform has one owner at most |
| I2 | `establish_owner` | `establish_owner_rejects_second_owner` | the call fails; the first owner keeps authority |
| B3 | `establish_owner` | `establish_owner_rejects_bad_secret` | no owner authority; setup stays open |

```rust
pub struct OwnershipSpec<D> {
    driver: D,
}

impl<D> OwnershipSpec<D>
where
    D: OwnerService,
{
    pub fn new(driver: D) -> Self {
        Self { driver }
    }

    pub fn run(&mut self) {
        self.ownership_never_has_two_owners();
        self.establish_owner_rejects_second_owner();
        self.establish_owner_rejects_bad_secret();
    }

    pub fn establish_owner_rejects_second_owner(&mut self) {
        self.driver
            .establish_owner(
                OwnerAddress::new("lee@example.com"),
                SetupSecret::new(SETUP_SECRET),
            )
            .unwrap();

        let result = self.driver.establish_owner(
            OwnerAddress::new("jo@example.com"),
            SetupSecret::new(SETUP_SECRET),
        );

        assert_eq!(result, Err(OwnerError::OwnerExists));
        assert_eq!(self.driver.read_owner().email, "lee@example.com");
    }
}
```

The other scenarios follow the same shape.
The full specification is in `tests/ownership_spec.rs`.
The `run` method calls every scenario in order.

For one test for each driver and scenario, see the [Rust example](examples/rust.md) and the [Python example](examples/python.md).
````

## Common mistakes

1. **Starting with the types.** The types then decide the behaviours. Start with sentences.
2. **Merging the story into an entity.** The story is a process, not a thing. Keep the entities separate and put the step order in one place.
3. **Two writers for one piece of data.** The invariant then has no owner.
4. **Checking only the end state.** Two systems can reach one end state through different meanings.
5. **Forgetting the failed operation.** Write its scenario.
6. **A law that calls the implementation.** It agrees with the bug.
7. **A scenario with no observable result.** If an outside observer cannot see it, it is not a `Then`.
8. **A guard around the assertion.** An `if` that skips the check makes a weak input look like a pass. Put the condition in the generator.
9. **"Measure later" in a feature.** Find each fact that the design depends on before the hand-off. Or change the design so that it does not depend on the fact.
