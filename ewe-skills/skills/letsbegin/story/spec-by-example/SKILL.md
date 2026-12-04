---
name: spec-by-example
description: Turn an agreed story into STORY.md and feature documents with laws, scenarios, verification evidence, and an executable specification.
metadata:
  law: Always interact in ASD-STE-100 Simplified Technical English (STE)
---

# Specification by example

## Overview

`letsbegin` agrees the goal and the story with the owner. It starts from `GOAL.md`, then extracts the story through its narratives, activities, and examples.

The chain is: goal -> examples -> narratives -> activities -> behaviours -> features -> executable specification -> protocol driver.

## Language and platform

The language skill owns the language rules. For Rust, read `rust/SKILL.md` (the index), then the
sub-skill for the task: `rust/implementation/SKILL.md`, `rust/testing/SKILL.md`,
`rust/tokio/SKILL.md`, or `rust/valtron/SKILL.md`.

In `ewe_platform` or a related project, follow the platform rules as well. The Rust skills and the
project `AGENTS.md` own them: `foundation_errstacks` for errors, `derive_more`, the `Ctx` bundle for
side effects, tests in `tests/`, and the platform's continuous integration (CI) commands.

The letsbegin skill does not repeat the language or platform rules. It points to them.

This skill turns that story into these records:

- `stories/<number>-<scope>/STORY.md`
- one feature document for each feature, in `stories/<number>-<scope>/features/<number>-<feature>.md`

A feature document holds the Gherkin scenarios, the laws, the invariants, the verification evidence, and the executable specification. Confirm each detail with the owner before you record it.

## The iron rule

Every record contains only what the owner discussed and agreed.
The owner must recognise every item in the record.
If an item was not discussed, remove it.
The owner must understand every item.

## The specification is frozen

The agreed story, examples, scenarios, feature document, and executable
specification define what done means. Once the owner agrees, they are frozen.
Implementation changes the system until the specification passes. Implementation
never changes the specification.

Only the owner can revise a story, an example, or a scenario. The owner must
identify the new behaviour or the correction and ask for the revision. An agent
never revises the specification on its own.

The coordinator locks the agreed files with the
[spec-lock check](../../templates/checks/spec-lock/check.md) before implementation.
The lock records the commit, the git blob, and the SHA-256 of each file. The
check fails when a locked file changes, when a later commit touches it, or when
the working tree differs.

A wrong specification goes to the owner. Report that changing the acceptance
test would be the only way to make the implementation pass. State that changing
the acceptance test to make the implementation pass is a violation. Do not
change it.

The mutation check changes each production operation and proves that the locked
specification fails. A surviving mutation means the specification does not prove
that operation. Report it to the owner.

## The review law

After you write a feature, start a fresh agent with new context.
Give it these records:

- the owner's agreed summary of the discussion, in the owner's words;
- the scenarios created from that discussion;
- the laws;
- the research summary, with what the owner said when you shared it;
- the executable specification.

The summary is the agreed `## Examples` in `STORY.md`. Write it in the owner's words, not your interpretation.
It does not see this conversation. It does not edit the documents.
Ask it to check these points:

1. The specification matches the scenarios and the laws.
2. A required value is not optional.
3. The specification contains no test that the discussion and the scenarios do not support.
4. Each scenario has a test, and each test proves a law.
5. The specification tests only what the scenarios describe.
6. The specification contains no research the owner did not see and accept.

The review agent does not edit. It reports each mismatch.
You fix every mismatch before the owner agrees and before you set the spec lock.
After the lock, a mismatch goes to the owner. The worker does not edit a locked
specification.
Do not record research the owner did not see. If you did not share it, say so. Never claim the owner accepted it.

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
A small interface forces a clear decision about the code and the protocol driver.
The service interface exposes only the verbs and their typed results. Do not add a method to it to
fit a scenario or a test. Return a typed result, not a `bool`.
Error types use `derive_more`: derive `Debug`, `Display`, and `Error` on the error enum.

### Step 3: Define the scope

The scope is the set of things that work together for one feature. It has a clear edge.

Write:

1. **Inside**: the entities that the feature owns.
2. **Outside**: the things that the feature uses and does not own. Name the owner of each one.
   For each outside system, define a port trait in `src/` and a stub in `tests/stubs/`.
   The stub records requests and returns the programmed response.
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
  Use the law statement in the `Rule` line. The `Laws` table holds the law ID; do not repeat it.
- `Given` is the context before the trigger. `When` is the trigger. `Then` is what an outside observer sees.
  A step can change state in either block. Choose by the scenario's purpose, not by whether the step changes state.
  Put the action under test in `When`. If a step is only a precondition, prefer `Given`.
  Keep one trigger block. The `Then` observes the result of that block and never repeats the action.
- Name the role of a value when the value is not the behaviour: "the configured owner address", "the correct secret", "an incorrect secret".
  The test or the DSL chooses the concrete value.
  Use a literal when the literal is the behaviour: a boundary (`exit 7`, `4096 bytes`), a format rule, or the exact case.
- Do not name the interface. Say "enters the email address", not "types into the email field".
- Every claim has at least one assertion. Never write an empty step. If a step has nothing to assert, remove it.
- Use `Background:` for the steps that every scenario needs. Do not write `Context:` inside Gherkin.
- Check the outcome of the call, not only the end state. A rejection that returns quietly is not a rejection.
- Write one scenario for each failing behaviour.
- Each scenario becomes one named test. The scenario text and the test name match.
- A protocol driver (the code under `Given` and `When`) translates. It does not decide. A driver that hides a law moves the law out of the system.

## Executable specifications

An executable specification uses runnable scenarios as tests. Each scenario defines the behaviour the user needs. Use terms from the user's work.
A protocol driver translates each scenario step into operations on the system. Keep interface details, such as which button to click, in the driver.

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

This scenario describes the access the user needs. The protocol driver can change how the user signs in while the scenario stays the same.

Correct specification:

```gherkin
Scenario: An authorized user gets access to their accounts
  Given the application is ready
  And "scott" is an authorized user
  When "scott" signs in with valid credentials
  Then "scott" can access their accounts
```

## Scenario values

A scenario names the role of a value. The test or the DSL chooses the concrete value.
The value can change without changing the scenario.

Wrong:

```gherkin
Rule: L1 The correct secret starts setup for the configured mailbox
  Scenario: Correct secret starts mailbox verification
    Given the platform is ready and has no owner
    And Lee is signed in and the configured owner address is "owner@example.com"
    When Lee starts setup with "test-setup-secret"
    Then Lee's setup enters mailbox verification at "owner@example.com"
```

Correct:

```gherkin
Rule: The correct secret starts setup for the configured mailbox
  Scenario: Correct secret starts mailbox verification
    Given the platform is ready and has no owner
    And I am signed in with the configured owner address
    When I start setup with the correct secret
    Then my setup enters mailbox verification at the address I entered
```

The test or the DSL chooses `owner@example.com` and the secret. The scenario names only their roles.
Use "I" for one actor. Name the actors when two people interact.

## Isolation

Each test creates its own data. It does not share writable data with another test.
The DSL aliases each value. Each alias instance gives a value unique in the run. Two tests in one run never collide. The same test must pass twice against the same system. Tests must pass in parallel.

The scenario names the role. The DSL maps the role to an alias:

```rust
pub struct OwnershipDsl<'a, D> {
    protocol_driver: &'a mut D,
    alias: Alias,
    owner: Option<OwnerAddress>,
}

impl<'a, D: OwnershipProtocol> OwnershipDsl<'a, D> {
    fn new(protocol_driver: &'a mut D) -> Self {
        Self {
            protocol_driver,
            alias: Alias::new("owner"),
            owner: None,
        }
    }

    fn owner_address(&mut self) -> OwnerAddress {
        self.owner
            .get_or_insert_with(|| OwnerAddress::new(self.alias.email("example.test")))
            .clone()
    }
}
```

`Alias` is test infrastructure under `tests/`. Each alias instance gives a unique value, such as `owner-4f2a-01@example.test`.
Use a fixed literal only when the literal is the behaviour: a boundary, a format rule, or the exact case.
Do not clean up after a test. The next run uses fresh aliases.

The isolation entity is the natural thing the test owns: a new tenant, a new account, a new platform.
State it in the feature `## Scope` section.

## Stubs

An external system sits outside the system under test. The feature uses a port trait for it.
The test supplies a stub. The stub holds the programmed response and records what the system sent.

```rust
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct MailError;

pub trait MailSender {
    fn send(&mut self, mail: Mail) -> Result<(), MailError>;
}

pub struct MailStub {
    sent: Vec<Mail>,
    response: Result<(), MailError>,
}

impl MailStub {
    pub fn respond_with(&mut self, response: Result<(), MailError>) {
        self.response = response;
    }

    pub fn sent(&self) -> &[Mail] {
        &self.sent
    }
}

impl MailSender for MailStub {
    fn send(&mut self, mail: Mail) -> Result<(), MailError> {
        self.sent.push(mail);
        self.response.clone()
    }
}
```

The DSL calls `respond_with` before the action. The stub answers from that response.
A stub is a translator, not a simulation of the external system.

## Scenario DSL

The scenario reads as the Gherkin. The DSL holds the business words. It calls the protocol driver,
which adapts to the system under test.
The DSL holds the state that the `When` produces. The `Then` asserts on that state. The `Then` does
not repeat the action.

Every claim has at least one assertion. A `given_` method asserts the context. A `when_` method performs the action and captures its result.
A `then_` method asserts the observation. Never write an empty method. A step with zero assertions is wrong; remove it or assert the claim.

The story spec is generic over the protocol trait. The protocol driver implements the protocol
trait. The protocol trait may extend the service trait. A spec over the service trait alone is a
unit or integration test, not a story spec.

### Shared steps (default)

Share the steps by default. Put a step that two or more scenarios use in one place.
The step does one thing and asserts its result. It can be a module-level function or a shared DSL struct.

```rust
fn assert_signed_in<D: OwnershipProtocol>(driver: &D, actor: Actor) {
    assert!(driver.is_signed_in(actor));
}

fn pending_setup<D: OwnershipProtocol>(
    driver: &mut D,
    actor: Actor,
    secret: &str,
) -> SetupStarted {
    driver
        .start_setup(actor.user_id(), secret)
        .expect("the setup starts")
}
```

### Scenario local DSL

Keep a local DSL when it makes the scenario easy to read. The local DSL shows the steps for this
scenario. It holds the state that the steps produce. It calls the shared steps. A step that only
this scenario uses may call the protocol driver directly.
The scenario calls the shared steps and the local DSL. It never calls the protocol driver directly.

```rust
#[scenario]
pub fn correct_secret_starts_mailbox_verification(&mut self) {
    let mut dsl = MailboxDsl::new(&mut self.protocol_driver);
    dsl.given_the_platform_is_ready_and_has_no_owner();
    dsl.and_i_am_signed_in_with_the_configured_owner_address();
    dsl.when_i_start_setup_with_the_correct_secret();
    dsl.then_my_setup_enters_mailbox_verification_at_the_address_i_entered();

    struct MailboxDsl<'a, D> {
        protocol_driver: &'a mut D,
        address: String,
        secret: String,
        setup: Option<SetupStarted>,
    }

    impl<'a, D: OwnershipProtocol> MailboxDsl<'a, D> {
        fn new(protocol_driver: &'a mut D) -> Self {
            let alias = Alias::new("owner");
            Self {
                protocol_driver,
                address: alias.email("example.test"),
                secret: alias.secret(),
                setup: None,
            }
        }

        fn given_the_platform_is_ready_and_has_no_owner(&mut self) {
            platform_is_ready_and_has_no_owner(self.protocol_driver);
        }

        fn and_i_am_signed_in_with_the_configured_owner_address(&mut self) {
            assert_signed_in(self.protocol_driver, Actor::Lee);
        }

        fn when_i_start_setup_with_the_correct_secret(&mut self) {
            self.setup = Some(pending_setup(
                self.protocol_driver,
                Actor::Lee,
                &self.secret,
            ));
        }

        fn then_my_setup_enters_mailbox_verification_at_the_address_i_entered(&mut self) {
            let setup = self.setup.as_ref().expect("the setup started");
            assert_eq!(setup.recipient, self.address);
        }
    }
}
```

The local struct declares its own generics. It cannot capture the outer function's type parameters implicitly.

### Spec methods

Add the steps to the spec impl. The scenario calls `self.given_...()`, `self.when_...()`, and `self.then_...()`.
Use this only for a small spec.

A step used by a second scenario moves to the shared steps. Do not copy a step.

### Protocol driver contract

Each step is atomic. If the step returns, it happened. If it cannot complete, it fails with a
domain-level error message.

Wait for the concluding event:

- If the system gives a future or a stream, await it inside a timeout.
- If the system gives an event, listen for it inside a timeout.
- If the system gives only state, poll the state inside a timeout.

Never sleep. The timeout is a field on the driver with a documented default. It is not a constant
in the step.

```rust
async fn await_mail_for(&mut self, actor: Actor) -> Result<Mail, DriverError> {
    match timeout(self.timeout, self.mail_for(actor)).await {
        Ok(Ok(mail)) => Ok(mail),
        Ok(Err(error)) => Err(error),
        Err(_) => Err(DriverError::Timeout),
    }
}
```

The driver waits for the concluding event, not for the send.

### Executable specification checks

- Write short, precise scenarios that a reader can understand.
- Always write from the perspective of the user of the system.
- **Law:** Every statement is clear. The verification states the checks we run. The implementation expresses the same executable specification.
- A type admits only the values the scenario allows. A required value is not `Option`.
- Assess Lean and Bend for each feature. The assessment is required. Record the decision and the reason.
- Run `cargo hack --feature-powerset` locally before you push. CI runs it as a backstop.
- List the feature groups that must not be enabled together.
- List the groups where at least one feature is required. Pass both lists to `cargo hack`.
- Work from the outside in. Start with the behaviour the user needs to reach the goal.
- A specification tests each behaviour clearly, not every variation. Use unit tests and integration tests for the larger variation checks from test-driven development (TDD).
- State the user need, the business action, and one observable outcome.
- Start each scenario with the system ready for use.
- Our Specifications may include technical details that are relevant to the problem but never the details of the solution, they help  us precisely talk about the user, their outcomes and the behaviour that makes that possible in the system.
- Write each scenario first. Keep it small, simple, and fast to run. It must be easy to write, read, and follow. A small scenario keeps its test small. A large scenario is a bad smell.
- Run scenarios against the real system. Stub only the systems outside its boundary.
- Never discard a result. `let _ =` around a step hides a failure. Assert the result or handle the error.
- Use the scenarios to guide development and define when the feature is complete.
- Ensure your scenarios cover both positive and negative parts 
- Ensure they generally tests for a specific outcome, its rare to test different outcomes together infact its discoverage because single outcomes means generally there is one reason to fail.
- Stories should never be overly precise, the examples of the stories are where precision lies and lets us see the story more clearly and refine it more properly.
- Stories should never have implementation details in them
- Keep the specification stable when the implementation changes. Update it when the user or the business need changes.
- When a scenario fails, check whether the protocol driver mistranslates a step or the system fails to meet the specification.

An important thing we must keep in mind always:

We use our Executable Specifications to guide our development, since they define the outcomes that our users want, when our specifications are met our user needs are met, so we are done. There may be other things that we, as software professionals, want to add: cross-cutting concerns like meeting our user’s needs while remaining secure and resilient, and we should include these into our work. We shouldn’t rely on every last detail of this being in the requirements or in our specifications though. That is part of our professional duty and responsibility.

The specifications are obviously not enough alone. We need the software that does what they specify too.

If all tests pass, and “all tests” includes “all specifications” then we could imagine this being the same as the correct answer, but the correct answer is a better, more accurate, explanation, and being pedantic, “all tests passing” is not the same as “there are no bugs”, there may be lots of bugs for things that our tests don’t test.

So we must always use a combination of tests (unit, integration, acceptance tests via our executable specification) and any other tooling to ensure our systems meet the goals across both the user and our facet such as:

- Code Quality
- Proper structure
- Thin Interfaces, Fat Implementation where interfaces are small and exact with details hidden behind implementations and abstractions
- Correct Boundaries and Adapters.


### Executable specifications as part of Acceptance testing

The primary goals of Acceptance Testing are:

- To specify our system: to define the functional needs in a way that is clear to everyone involved in its creation.
- To defend the system from changes that stop it meeting its specification.

So our Executable Specifications define our development goals with the specified feature being developed, and then, later, we use those same specifications to validate that our behavioural goals continue to be met as the system is changed to meet the needs of other, newer, features.

Our specifications don’t “prove” that our system is correct, though they do increase our confidence that it is. They are best thought of as a falsification mechanism, rather than proof. They do their job when our spec is NOT met, and our test fails (including ensuring if done well that we meet regulatory compliance when correctly specified).

Coverage is not the aim here, if we do our jobs well, we will get great test coverage as a side-effect of how we work, but our aim is to specify what we want more clearly.

### Executable specifications and unit tests

Start with behaviour-driven development (BDD). Write a failing scenario that captures a user outcome.
Keep the scenario as a specification that runs as the system changes.

Then use [Test-Driven Development](../../../systemic-implementation/test-driven-development/SKILL.md). It owns the test cycle and the rules.

Keep both checks when the overlap makes the result clearer or increases confidence. Let user outcomes guide which implementation details need unit tests.


## The STORY.md record

Use this template for `stories/<number>-<scope>/STORY.md`.
The `## Examples` section is the discussion record for the review law. Write it in the owner's words.

```markdown
# Become the sole platform owner

## Product goals

- `../../GOAL.md#first-time-setup`
- `../../GOAL.md#separate-apps`

## Context

The marketplace is the platform in this example. The platform owner runs the marketplace and grants access to market providers.
A market provider can register and create a market. The provider signs in to perform actions on their own tenant.
The marketplace checks whether the provider may perform each requested action. Access to one tenant gives no access to another tenant's information.

## Owner's outcome

As the person who sets up the marketplace, I want to become its sole owner.
I can then manage the marketplace before any tenant exists. The platform calls this owner the SuperAdmin.

## Start

The new platform is available. It has no owner and no tenants.
I have the setup secret and control the email address configured for the owner.

## Behaviours

- B1: I become the sole platform owner.
- B2: First-time setup closes after I become the owner.
- B3: I cannot become the owner with an incorrect setup secret.

## Examples

The examples we extracted from the owner during the conversation.
Each example starts with the story in the owner's words. Under it are the narratives, then the activities.
The examples make the vague goal concrete.

### Example: Prove control of the owner address

I am the person who sets up the platform. I sign in, supply the setup secret, and receive a verification message at the configured owner address. I use the message to prove that I control that address.

#### Narratives

1. I sign in to the platform.
2. I supply the setup secret.
3. I receive a verification message at the configured owner address.
4. I use the message to prove that I control that address.

#### Activities

- Start setup: I sign in, I supply the setup secret.
- Prove control of the owner address: I receive the message, I use the message.

### Example: Become the owner

I submit the token from the verification message. I become the only SuperAdmin. I can use the platform administration app before any tenant exists.

#### Narratives

1. I submit the token from the verification message.
2. I become the only SuperAdmin.
3. I use the platform administration app before any tenant exists.

#### Activities

- Become the owner: I submit the token, I become the only SuperAdmin, I use the administration app.

### Example: Fail to prove control of the owner address

I sign in and supply an incorrect setup secret. The platform rejects the attempt. First-time setup stays open, and I gain no owner authority.

#### Narratives

1. I sign in with a supported method.
2. I supply an incorrect setup secret.
3. The platform rejects the attempt.
4. First-time setup stays open, and I gain no owner authority.

#### Activities

- Fail to prove control: I sign in, I supply an incorrect setup secret, the platform rejects the attempt.
- Keep setup open: setup stays open, I gain no owner authority.

## Entities and aggregates

The entities we extracted from the examples.
Name the aggregate that works across several entities.

## End

The platform establishes my ownership and closes first-time setup together.
I can manage the platform without a tenant account. The platform still has no tenants.

## Checks

| Order | Check | Trigger | Purpose |
| --- | --- | --- | --- |
| 01 | research-approval | during-writing | Every research note has the owner's approval. |
| 02 | <feature-check> | after-feature | <the behaviour the check proves> |
| 03 | <story-check> | after-story | <the outcome the check proves> |

## Authority and boundaries

The things I own and the things I do not own.
```

List the story checks in numeric order. State the trigger for each one: `during-writing`, `after-feature`, or `after-story`. Workbench checks live in the workbench `checks/` directory; `WORKBENCH.md` lists their order.
Create each check under `stories/<number>-<scope>/checks/` with the check contract in `../../Coordinator.md` section 7.

## The feature document

Each feature document has these sections, in this order.

1. `Context`: the agreed meanings of the terms this feature uses.
2. `Scenarios`: the Gherkin rules and scenarios.
3. `Verbs (actions)`: the operations this feature owns.
4. `Scope`: the edge of the feature. State what it owns and what it must not touch.
5. `Laws`: the laws that every input and every sequence must obey.
6. `Invariants`: the laws that are true at every moment.
7. `Verification`: the decision for each check. List the deterministic checks first. List the agentic checks last.
8. `Code layout`: where the production code and the test code live.
9. `Implementation`: the expectations and the executable specification. Show every scenario's test. The template below shows two scenarios as the pattern; repeat it for each scenario.

State each check exactly. Do not write guidance in the feature.
For each check, give the setup, the action, and the expected observation.

The durable specification is the Context, the Scenarios, the Laws, and the Invariants.
The code listing shows how the scenarios run. It is supporting evidence, not the specification.
When the implementation changes, the scenarios and laws stay true.

Use this template.

````markdown
# Feature: Establish the platform owner

## Context

The platform in this example is the marketplace. Its owner runs the marketplace and grants access to market providers.
A provider can register and create a market. Each tenant keeps its own information.

## Scenarios

```gherkin
Feature: Establish the platform owner

  Rule: The correct secret starts setup for the configured mailbox

    Scenario: Correct secret starts mailbox verification
      Given the platform is ready and has no owner
      And I am signed in with the configured owner address
      When I start setup with the correct secret
      Then my setup enters mailbox verification at the address I entered

  Rule: Mailbox proof establishes and links sole ownership in one operation

    Scenario: Verified deployer becomes owner before any tenant exists
      Given the platform is ready with no owner or tenant
      And I am signed in and hold the token for my eligible setup
      When I claim ownership with that token
      Then setup grants me sole platform administration authority

    Scenario: Ownership closes first-time setup
      Given I have just claimed ownership with my token
      When I check the ownership state
      Then first-time setup is closed

  Rule: An incorrect secret cannot start setup

    Scenario: Incorrect secret leaves setup open
      Given the platform is ready and has no owner
      And I am signed in
      When I start setup with an incorrect secret
      Then the platform rejects setup and preserves the open ownership state

  Rule: Incomplete mailbox verification grants no owner authority

    Scenario: Incomplete verification leaves setup open
      Given the platform is ready and I am signed in and hold the token for my eligible setup
      When I check ownership before completing verification
      Then the platform still has open setup and no owner

  Rule: Establishing an owner permanently closes first-time setup for that instance

    Scenario: Existing owner blocks first-time setup
      Given Lee is the owner of the platform
      And Jo is signed in
      When Jo starts setup with the correct secret
      Then the platform rejects setup and preserves Lee's sole ownership

  Rule: An unknown ownership state cannot open setup

    Scenario: Unconfirmed ownership blocks first-time setup
      Given the platform is ready to receive requests and Jo is signed in
      And the platform cannot confirm whether the instance already has an owner
      When Jo starts setup with the correct secret
      Then the platform rejects setup without granting Jo owner authority

  Rule: Concurrent claims compete for one owner record

    Scenario: Concurrent claims establish one owner
      Given the platform is ready and has no owner
      And Lee and Jo each hold the token for their eligible setup
      When Lee and Jo claim ownership together
      Then exactly one claim succeeds

    Scenario: The losing concurrent claim is rejected
      Given the platform is ready and has no owner
      And Lee and Jo each hold the token for their eligible setup
      When Lee and Jo claim ownership together
      Then the other claim fails with OwnershipClosed

  Rule: First-time setup uses a startup-only secret

    Scenario: Setup does not reveal the setup secret
      Given the platform is ready and I am signed in and hold the token for my eligible setup
      When I complete first-time setup
      Then my owner view contains no setup secret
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

- the email sender, owned by the notification feature. It has a port trait in `src/` and a stub in `tests/stubs/`.
- the sign-in session, owned by the session feature. It has a port trait in `src/` and a stub in `tests/stubs/`.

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

**Formal proof.** Answer this question for the feature: can Lean or Bend prove a law? Record the tool, the law, and the result. If neither applies, state why.
For example: Not applicable. We assessed Lean and Bend. The laws are access rules that the executable specification checks.

**Protocol driver checks.** These are three different things:

- `OwnerService` is the production contract. The production implementation implements it.
- `OwnerProtocol` is the test seam in `tests/protocol_drivers/`. It may extend `OwnerService` with the state that the specification observes.
- `HttpOwnerProtocolDriver`, `RpcOwnerProtocolDriver`, and `PageOwnerProtocolDriver` are protocol drivers. They drive the system under test. Each implements `OwnerProtocol`, so it also implements `OwnerService`.

The specification binds to `OwnerProtocol`. It never binds to `OwnerService` or to a driver type.
For example, the `Establish the platform owner` feature has these interfaces:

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

pub trait OwnerProtocol: OwnerService {
    fn is_signed_in(&self, actor: Actor) -> bool;
    fn sent_mail(&self) -> Vec<SetupMail>;
}
```

The `Ownership` service implements `OwnerService`.
The three protocol drivers implement `OwnerProtocol`.
The executable specification uses any driver.
See the [Rust example](examples/rust.md) and the [Python example](examples/python.md) for the code.

**Stack checks.** The stack check runs format, lint, tests, and the feature sweep. The exact commands are in the check's `check.md`.

**Structure checks.** The structure check rejects a direct write to the owner record. The exact command is in the check's `check.md`.

#### Agentic behaviour checks

An agent runs all six scenarios against the page. It checks the owner badge, the setup message, and the closed setup page.

#### Agentic code checks

An agent checks the change after the deterministic checks pass. It checks the style, the structure, the required features, and the coding rules in `AGENTS.md`.

## Code layout

| Item | Where | Why |
| --- | --- | --- |
| Service trait, domain types, production implementation | `src/` | Production code. |
| Protocol trait, protocol driver, spec, DSL, test values | `tests/` | The executable specification. |

`src/` holds production code only. It has no `#[scenario]`, no `#[specification]`,
no protocol trait, no protocol driver, no DSL, and no test values.
`tests/` holds the executable specification. It uses the service trait from `src/`.
Use `templates/code-layout.md` for the full table.

## Implementation

The implementation must meet these expectations:

1. Every scenario is in this feature's specification. Confirm it.
2. Every scenario passes.
3. Every scenario tests the verbs.

The executable specification below shows two scenarios. Each other scenario has the same shape.
Review it against the scenarios and the laws.

The service trait, the domain types, and the production implementation live in `src/`.
The protocol trait, the protocol driver, the spec, the DSL, and the test values live in `tests/`.

### `src/`

```rust
/// The production interface. It lives in `src/`.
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

The domain types, `OwnerAddress`, `SetupSecret`, `SetupToken`, `OwnerView`, and `OwnerError`, also live in `src/`.

### `tests/support.rs`

```rust
use std::sync::atomic::{AtomicU64, Ordering};

/// A unique value for this run.
pub struct Alias(String);

impl Alias {
    pub fn new(name: &str) -> Self {
        static NEXT: AtomicU64 = AtomicU64::new(0);
        let suffix = NEXT.fetch_add(1, Ordering::Relaxed);
        Self(format!("{name}-{suffix}"))
    }

    pub fn email(&self, domain: &str) -> String {
        format!("{}@{domain}", self.0)
    }

    pub fn secret(&self) -> String {
        format!("{}-secret", self.0)
    }

    pub fn wrong_secret(&self) -> String {
        format!("{}-wrong", self.0)
    }
}
```

### `tests/`

The executable specification lives in `tests/`. It uses the service trait from `src/`.
Put the protocol trait and each protocol driver in `tests/protocol_drivers/`.
The scenario calls the DSL and the shared step functions. It never calls the protocol driver directly.

```rust
mod protocol_drivers;
mod support;

use ewe_specs::{scenario, specification};

use crate::ownership::{OwnerError, SetupStarted};
use crate::support::Alias;
use protocol_drivers::owner::{AcmeOwnerProtocolDriver, Actor, OwnerProtocol};

/// Shared steps. Each function does one thing.
fn platform_is_ready_and_has_no_owner<D: OwnerProtocol>(driver: &mut D) {
    assert_eq!(driver.read_owner().owner, None);
}

fn assert_signed_in<D: OwnerProtocol>(driver: &D, actor: Actor) {
    assert!(driver.is_signed_in(actor));
}

fn start_setup<D: OwnerProtocol>(
    driver: &mut D,
    actor: Actor,
    secret: &str,
) -> SetupStarted {
    driver
        .start_setup(actor.user_id(), secret)
        .expect("the setup starts")
}

pub struct OwnershipSpec<D> {
    protocol_driver: D,
}

#[specification(tests = ownership_spec_tests)]
impl<D> OwnershipSpec<D>
where
    D: OwnerProtocol,
{
    pub fn new(protocol_driver: D) -> Self {
        Self { protocol_driver }
    }

    #[scenario]
    pub fn correct_secret_starts_mailbox_verification(&mut self) {
        platform_is_ready_and_has_no_owner(&mut self.protocol_driver);

        let mut dsl = MailboxDsl::new(&mut self.protocol_driver);
        dsl.and_i_am_signed_in_with_the_configured_owner_address();
        dsl.when_i_start_setup_with_the_correct_secret();
        dsl.then_my_setup_enters_mailbox_verification_at_the_address_i_entered();

        struct MailboxDsl<'a, D> {
            protocol_driver: &'a mut D,
            alias: Alias,
            address: String,
            secret: String,
            setup: Option<SetupStarted>,
        }

        impl<'a, D: OwnerProtocol> MailboxDsl<'a, D> {
            fn new(protocol_driver: &'a mut D) -> Self {
                let alias = Alias::new("owner");
                let address = alias.email("example.test");
                let secret = alias.secret();
                Self {
                    protocol_driver,
                    alias,
                    address,
                    secret,
                    setup: None,
                }
            }

            fn and_i_am_signed_in_with_the_configured_owner_address(&mut self) {
                assert_signed_in(self.protocol_driver, Actor::Lee);
            }

            fn when_i_start_setup_with_the_correct_secret(&mut self) {
                self.setup = Some(start_setup(
                    self.protocol_driver,
                    Actor::Lee,
                    &self.secret,
                ));
            }

            fn then_my_setup_enters_mailbox_verification_at_the_address_i_entered(&mut self) {
                let setup = self.setup.as_ref().expect("the setup started");
                assert_eq!(setup.recipient, self.address);
            }
        }
    }

    #[scenario]
    pub fn incorrect_secret_leaves_setup_open(&mut self) {
        platform_is_ready_and_has_no_owner(&mut self.protocol_driver);

        let mut dsl = WrongSecretDsl::new(&mut self.protocol_driver);
        dsl.given_i_am_signed_in();
        dsl.when_i_start_setup_with_an_incorrect_secret();
        dsl.then_the_platform_rejects_setup_and_preserves_the_open_ownership_state();

        struct WrongSecretDsl<'a, D> {
            protocol_driver: &'a mut D,
            secret: String,
        }

        impl<'a, D: OwnerProtocol> WrongSecretDsl<'a, D> {
            fn new(protocol_driver: &'a mut D) -> Self {
                Self {
                    protocol_driver,
                    secret: Alias::new("owner").wrong_secret(),
                }
            }

            fn given_i_am_signed_in(&mut self) {
                assert_signed_in(self.protocol_driver, Actor::Lee);
            }

            fn when_i_start_setup_with_an_incorrect_secret(&mut self) {
                assert_eq!(
                    self.protocol_driver
                        .start_setup(Actor::Lee.user_id(), &self.secret),
                    Err(OwnerError::IncorrectSecret)
                );
            }

            fn then_the_platform_rejects_setup_and_preserves_the_open_ownership_state(&mut self) {
                let owner = self.protocol_driver.read_owner();
                assert_eq!(owner.owner, None);
            }
        }
    }
}

ownership_spec_tests!(acme, AcmeOwnerProtocolDriver, AcmeOwnerProtocolDriver::new());
```

The full specification is in `tests/ownership_spec.rs`.
For one test for each protocol driver and scenario, see the [Rust example](examples/rust.md) and the [Python example](examples/python.md).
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
