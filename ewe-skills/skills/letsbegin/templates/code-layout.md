# Code layout

Use this table in each feature. State the file for each item.

| Item | Where | Why |
| --- | --- | --- |
| Service trait | `src/` | The production contract. |
| Domain types and errors | `src/` | The production model. |
| Production identifiers (for example `UserId`) | `src/` | The production model. |
| Production implementation | `src/` | The system under test. |
| Protocol trait | `tests/protocol_drivers/` | The test seam. It defines the state the specification observes. |
| Protocol driver | `tests/protocol_drivers/` | The test adapter. It drives the system under test. |
| Spec struct and `#[scenario]` methods | `tests/` | The executable specification. |
| DSL structs | `tests/` | The test's business language. |
| Test actor names (for example `Actor::Lee`) | `tests/` | Test data. The test maps each name to a production identifier. |
| Test values (secrets, addresses, ids) | `tests/` | Test data. |
| Alias helper | `tests/support.rs` | Test data unique in the run. |
| Service-only tests | `tests/` | Unit or integration tests. |
| External-system port trait | `src/` | The production boundary for a system outside the SUT. |
| External-system stub | `tests/stubs/` | The test adapter. It records requests and returns a programmed response. |

`src/` holds production code only. It has no `#[scenario]`, no `#[specification]`,
no protocol trait, no protocol driver, no DSL, and no test values.

`tests/` holds the executable specification. It uses the service trait from `src/`.
Put the protocol trait and each protocol driver in `tests/protocol_drivers/`, one file per protocol.
The spec and its DSL stay in `tests/`.

Show the code in four blocks. Label each block with its path.

### `src/`

```rust
// The service trait, the domain types, and the production implementation.
```

### `tests/protocol_drivers/`

```rust
// The protocol trait and one file per protocol driver.
```

### `tests/stubs/`

```rust
// One stub for each external-system port. It records requests and returns the programmed response.
```

### `tests/`

```rust
// The spec, the DSL, and the test values.
```

The protocol trait is not a production interface. The service trait is.
The protocol driver is a separate adapter. It drives the system under test. It
implements the protocol trait, which extends the service trait, or the service
trait directly when the specification needs no extra observation.

## Test isolation

Each test creates its own data. It does not share writable data with another test.
The DSL aliases each value, so the same test passes twice against the same system.
Tests must pass in parallel. Do not clean up after a test; use a fresh alias in the next run.
State the isolation entity in the feature `## Scope` section: a new tenant, a new account, a new platform.

## Protocol driver contract

Each step is atomic. If the step returns, it happened. If it cannot complete, it fails with a
domain-level error message.

Wait for the concluding event:

- If the system gives a future or a stream, await it inside a timeout.
- If the system gives an event, listen for it inside a timeout.
- If the system gives only state, poll the state inside a timeout.

Never sleep. The timeout is a field on the driver with a documented default.

## Stubs

A stub is a protocol driver for an external system. It implements a production port trait from `src/`.
It records what the system sent and returns the programmed response. Key each response on the DSL alias.
A stub is a translator, not a simulation.
