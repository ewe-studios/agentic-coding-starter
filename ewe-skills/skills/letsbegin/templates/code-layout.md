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
| Service-only tests | `tests/` | Unit or integration tests. |

`src/` holds production code only. It has no `#[scenario]`, no `#[specification]`,
no protocol trait, no protocol driver, no DSL, and no test values.

`tests/` holds the executable specification. It uses the service trait from `src/`.
Put the protocol trait and each protocol driver in `tests/protocol_drivers/`, one file per protocol.
The spec and its DSL stay in `tests/`.

Show the code in three blocks. Label each block with its path.

### `src/`

```rust
// The service trait, the domain types, and the production implementation.
```

### `tests/protocol_drivers/`

```rust
// The protocol trait and one file per protocol driver.
```

### `tests/`

```rust
// The spec, the DSL, and the test values.
```

The protocol trait is not a production interface. The service trait is.
The protocol driver is not the business interface. It implements the business
interface, or a protocol trait that extends it, to reach the system under test.
