# Code layout

Use this table in each feature. State the file for each item.

| Item | Where | Why |
| --- | --- | --- |
| Service trait | `src/` | The production contract. |
| Domain types and errors | `src/` | The production model. |
| Production implementation | `src/` | The system under test. |
| Protocol trait | `tests/` | The test seam. It defines the state the specification observes. |
| Protocol driver | `tests/` | The test adapter. It drives the system under test. |
| Spec struct and `#[scenario]` methods | `tests/` | The executable specification. |
| DSL structs | `tests/` | The test's business language. |
| Test values (secrets, addresses, ids) | `tests/` | Test data. |
| Service-only tests | `tests/` | Unit or integration tests. |

`src/` holds production code only. It has no `#[scenario]`, no `#[specification]`,
no protocol trait, no protocol driver, no DSL, and no test values.

`tests/` holds the executable specification. It uses the service trait from `src/`.

The protocol trait is not a production interface. The service trait is.
The protocol driver is not the business interface. It implements the business
interface, or a protocol trait that extends it, to reach the system under test.
