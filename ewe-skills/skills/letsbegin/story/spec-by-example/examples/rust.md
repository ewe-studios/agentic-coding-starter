# Rust example

Use this shape for the executable specification in Rust.

There are two modes:

1. A plain protocol driver. The spec holds the protocol driver.
2. A fixture. The fixture owns the protocol driver and adds setup and shutdown.

## Dependency

Add `ewe_specs` to `Cargo.toml`.

```toml
[dependencies]
ewe_specs = "0.1.0"
```

## The interface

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

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Actor {
    Lee,
    Jo,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct SetupMail {
    pub recipient: String,
}

pub struct Alias(String);

impl Alias {
    pub fn new(name: &str) -> Self {
        use std::sync::atomic::{AtomicU64, Ordering};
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
}
```

## Mode 1: A plain protocol driver

### The specification

Write each scenario as a normal method. Annotate it with `#[scenario]`.
Annotate the impl with `#[specification]`.
The struct holds any `D`. The impl adds the bound it needs.

```rust
use ewe_specs::{specification, scenario};

/// Shared steps. Each function does one thing.
pub struct OwnershipDsl<'a, D> {
    protocol_driver: &'a mut D,
    first_owner: String,
    second_owner: String,
    secret: String,
    result: Option<Result<OwnershipEstablished, OwnerError>>,
}

impl<'a, D: OwnerProtocol> OwnershipDsl<'a, D> {
    pub fn new(protocol_driver: &'a mut D) -> Self {
        let alias = Alias::new("owner");
        Self {
            protocol_driver,
            first_owner: alias.email("example.test"),
            second_owner: alias.email("second.example.test"),
            secret: alias.secret(),
            result: None,
        }
    }

    fn given_i_established_ownership(&mut self) {
        self.protocol_driver
            .establish_owner(
                OwnerAddress::new(&self.first_owner),
                SetupSecret::new(&self.secret),
            )
            .expect("the first owner is established");
    }

    fn when_another_person_claims_ownership(&mut self) {
        self.result = Some(self.protocol_driver.establish_owner(
            OwnerAddress::new(&self.second_owner),
            SetupSecret::new(&self.secret),
        ));
    }

    fn then_the_platform_keeps_the_first_owner(&mut self) {
        assert_eq!(self.result, Some(Err(OwnerError::OwnerExists)));
        assert_eq!(self.protocol_driver.read_owner().email, self.first_owner);
    }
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
    pub fn establish_owner_rejects_second_owner(&mut self) {
        let mut dsl = OwnershipDsl::new(&mut self.protocol_driver);
        dsl.given_i_established_ownership();
        dsl.when_another_person_claims_ownership();
        dsl.then_the_platform_keeps_the_first_owner();
    }

    #[scenario]
    pub fn establish_owner_rejects_bad_secret(&mut self) {
        // ...
    }

    #[scenario]
    pub fn ownership_never_has_two_owners(&mut self) {
        // ...
    }
}
```

The other scenarios follow the same shape.

### What the macro generates

`ewe_specs` generates this code.

```rust
impl<D> OwnershipSpec<D>
where
    D: OwnerProtocol,
{
    pub fn run(&mut self) {
        self.establish_owner_rejects_second_owner();
        self.establish_owner_rejects_bad_secret();
        self.ownership_never_has_two_owners();
    }
}

macro_rules! ownership_spec_tests {
    ($module:ident, $protocol_driver:ty, $make:expr) => {
        mod $module {
            use super::*;

            #[test]
            fn establish_owner_rejects_second_owner() {
                let mut spec = OwnershipSpec::<$protocol_driver>::new($make);
                spec.establish_owner_rejects_second_owner();
            }

            #[test]
            fn establish_owner_rejects_bad_secret() {
                let mut spec = OwnershipSpec::<$protocol_driver>::new($make);
                spec.establish_owner_rejects_bad_secret();
            }

            #[test]
            fn ownership_never_has_two_owners() {
                let mut spec = OwnershipSpec::<$protocol_driver>::new($make);
                spec.ownership_never_has_two_owners();
            }
        }
    };
}
```

### Use it

```rust
ownership_spec_tests!(entity, EntityOwnerProtocolDriver, EntityOwnerProtocolDriver::new());
ownership_spec_tests!(http, HttpOwnerProtocolDriver, HttpOwnerProtocolDriver::new(BASE_URL));
ownership_spec_tests!(rpc, RpcOwnerProtocolDriver, RpcOwnerProtocolDriver::new(CHANNEL));
ownership_spec_tests!(page, PageOwnerProtocolDriver, PageOwnerProtocolDriver::new(PAGE));
```

`cargo test` runs 12 cases: 4 protocol drivers × 3 scenarios.
Each case creates a fresh protocol driver.

## Mode 2: A fixture

A fixture owns the protocol driver. It adds `setup` and `shutdown`.
The `Fixture` trait has no bound. It does not know `OwnerService`.
The spec adds the bound it needs.

### The fixture trait

`ewe_specs` provides `Fixture`. This is its definition:

```rust
pub trait Fixture {
    type ProtocolDriver;

    fn setup() -> Self;
    fn protocol_driver(&mut self) -> &mut Self::ProtocolDriver;
    fn shutdown(self);
}
```

### An example fixture

```rust
use ewe_specs::Fixture;

pub struct HttpFixture {
    ctx: Ctx,
    protocol_driver: HttpOwnerProtocolDriver,
}

impl Fixture for HttpFixture {
    type ProtocolDriver = HttpOwnerProtocolDriver;

    fn setup() -> Self {
        let ctx = Ctx::new();
        let protocol_driver = HttpOwnerProtocolDriver::new(BASE_URL);
        Self { ctx, protocol_driver }
    }

    fn protocol_driver(&mut self) -> &mut Self::ProtocolDriver {
        &mut self.protocol_driver
    }

    fn shutdown(self) {
        self.ctx.shutdown();
    }
}
```

`shutdown` releases real external resources only: a server, a connection, a
process. It never resets shared data. Tests isolate by alias, not by teardown.

### The specification

The spec borrows the fixture. The impl adds `F::ProtocolDriver: OwnerProtocol`.

```rust
use ewe_specs::{specification, scenario, Fixture};

pub struct OwnershipSpec<'a, F: Fixture> {
    fixture: &'a mut F,
}

#[specification(tests = fixture_ownership_spec_tests, fixture)]
impl<'a, F> OwnershipSpec<'a, F>
where
    F: Fixture,
    F::ProtocolDriver: OwnerProtocol,
{
    pub fn new(fixture: &'a mut F) -> Self {
        Self { fixture }
    }

    fn protocol_driver(&mut self) -> &mut F::ProtocolDriver {
        self.fixture.protocol_driver()
    }

    #[scenario]
    pub fn establish_owner_rejects_second_owner(&mut self) {
        let mut dsl = OwnershipDsl::new(self.protocol_driver());
        dsl.given_i_established_ownership();
        dsl.when_another_person_claims_ownership();
        dsl.then_the_platform_keeps_the_first_owner();
    }

    #[scenario]
    pub fn establish_owner_rejects_bad_secret(&mut self) {
        // ...
    }

    #[scenario]
    pub fn ownership_never_has_two_owners(&mut self) {
        // ...
    }
}
```

The other scenarios follow the same shape.

### What the macro generates

`ewe_specs` generates this code.

```rust
impl<'a, F> OwnershipSpec<'a, F>
where
    F: Fixture,
    F::ProtocolDriver: OwnerProtocol,
{
    pub fn run(&mut self) {
        self.establish_owner_rejects_second_owner();
        self.establish_owner_rejects_bad_secret();
        self.ownership_never_has_two_owners();
    }
}

macro_rules! fixture_ownership_spec_tests {
    ($module:ident, $fixture:ty) => {
        mod $module {
            use super::*;
            use std::panic::{catch_unwind, resume_unwind, AssertUnwindSafe};

            #[test]
            fn establish_owner_rejects_second_owner() {
                let mut fixture = <$fixture as Fixture>::setup();

                let outcome = {
                    let mut spec = OwnershipSpec::new(&mut fixture);
                    catch_unwind(AssertUnwindSafe(|| {
                        spec.establish_owner_rejects_second_owner();
                    }))
                };

                fixture.shutdown();

                if let Err(payload) = outcome {
                    resume_unwind(payload);
                }
            }

            #[test]
            fn establish_owner_rejects_bad_secret() {
                let mut fixture = <$fixture as Fixture>::setup();

                let outcome = {
                    let mut spec = OwnershipSpec::new(&mut fixture);
                    catch_unwind(AssertUnwindSafe(|| {
                        spec.establish_owner_rejects_bad_secret();
                    }))
                };

                fixture.shutdown();

                if let Err(payload) = outcome {
                    resume_unwind(payload);
                }
            }

            #[test]
            fn ownership_never_has_two_owners() {
                let mut fixture = <$fixture as Fixture>::setup();

                let outcome = {
                    let mut spec = OwnershipSpec::new(&mut fixture);
                    catch_unwind(AssertUnwindSafe(|| {
                        spec.ownership_never_has_two_owners();
                    }))
                };

                fixture.shutdown();

                if let Err(payload) = outcome {
                    resume_unwind(payload);
                }
            }
        }
    };
}
```

### Use it

```rust
fixture_ownership_spec_tests!(entity, EntityFixture);
fixture_ownership_spec_tests!(http, HttpFixture);
fixture_ownership_spec_tests!(rpc, RpcFixture);
fixture_ownership_spec_tests!(page, PageFixture);
```

`cargo test` runs 12 cases: 4 fixtures × 3 scenarios.
Each case calls `setup` before the scenario and `shutdown` after it.
`shutdown` also runs when the scenario fails.

## Notes

- `ewe_specs` provides `#[specification]`, `#[scenario]`, `Fixture`, and the generated test macro.
- The `Fixture` trait has no bound. Any type can implement it.
- The spec adds `F::ProtocolDriver: OwnerProtocol`. The fixture stays reusable.
- Mode 1 holds the protocol driver. Mode 2 borrows the fixture.
- `catch_unwind` runs `shutdown` on failure. `resume_unwind` keeps the failure visible.
- The scenario methods are normal Rust. The editor type-checks them.
