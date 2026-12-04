# Rust example

Use this shape for the executable specification in Rust.

There are two modes:

1. A plain driver. The spec holds the driver.
2. A fixture. The fixture owns the driver and adds setup and shutdown.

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
```

## Mode 1: A plain driver

### The specification

Write each scenario as a normal method. Annotate it with `#[scenario]`.
Annotate the impl with `#[specification]`.
The struct holds any `D`. The impl adds the bound it needs.

```rust
use ewe_specs::{specification, scenario};

pub struct OwnershipSpec<D> {
    driver: D,
}

#[specification(tests = ownership_spec_tests)]
impl<D> OwnershipSpec<D>
where
    D: OwnerService,
{
    pub fn new(driver: D) -> Self {
        Self { driver }
    }

    #[scenario]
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
    D: OwnerService,
{
    pub fn run(&mut self) {
        self.establish_owner_rejects_second_owner();
        self.establish_owner_rejects_bad_secret();
        self.ownership_never_has_two_owners();
    }
}

macro_rules! ownership_spec_tests {
    ($module:ident, $driver:ty, $make:expr) => {
        mod $module {
            use super::*;

            #[test]
            fn establish_owner_rejects_second_owner() {
                let mut spec = OwnershipSpec::<$driver>::new($make);
                spec.establish_owner_rejects_second_owner();
            }

            #[test]
            fn establish_owner_rejects_bad_secret() {
                let mut spec = OwnershipSpec::<$driver>::new($make);
                spec.establish_owner_rejects_bad_secret();
            }

            #[test]
            fn ownership_never_has_two_owners() {
                let mut spec = OwnershipSpec::<$driver>::new($make);
                spec.ownership_never_has_two_owners();
            }
        }
    };
}
```

### Use it

```rust
ownership_spec_tests!(entity, EntityOwnerDriver, EntityOwnerDriver::new());
ownership_spec_tests!(http, HttpOwnerDriver, HttpOwnerDriver::new(BASE_URL));
ownership_spec_tests!(rpc, RpcOwnerDriver, RpcOwnerDriver::new(CHANNEL));
ownership_spec_tests!(page, PageOwnerDriver, PageOwnerDriver::new(PAGE));
```

`cargo test` runs 12 cases: 4 drivers × 3 scenarios.
Each case creates a fresh driver.

## Mode 2: A fixture

A fixture owns the driver. It adds `setup` and `shutdown`.
The `Fixture` trait has no bound. It does not know `OwnerService`.
The spec adds the bound it needs.

### The fixture trait

`ewe_specs` provides `Fixture`. This is its definition:

```rust
pub trait Fixture {
    type Driver;

    fn setup() -> Self;
    fn driver(&mut self) -> &mut Self::Driver;
    fn shutdown(self);
}
```

### An example fixture

```rust
use ewe_specs::Fixture;

pub struct HttpFixture {
    ctx: Ctx,
    driver: HttpOwnerDriver,
}

impl Fixture for HttpFixture {
    type Driver = HttpOwnerDriver;

    fn setup() -> Self {
        let ctx = Ctx::new();
        let driver = HttpOwnerDriver::new(BASE_URL);
        Self { ctx, driver }
    }

    fn driver(&mut self) -> &mut Self::Driver {
        &mut self.driver
    }

    fn shutdown(self) {
        self.ctx.shutdown();
    }
}
```

### The specification

The spec borrows the fixture. The impl adds `F::Driver: OwnerService`.

```rust
use ewe_specs::{specification, scenario, Fixture};

pub struct OwnershipSpec<'a, F: Fixture> {
    fixture: &'a mut F,
}

#[specification(tests = fixture_ownership_spec_tests, fixture)]
impl<'a, F> OwnershipSpec<'a, F>
where
    F: Fixture,
    F::Driver: OwnerService,
{
    pub fn new(fixture: &'a mut F) -> Self {
        Self { fixture }
    }

    fn driver(&mut self) -> &mut F::Driver {
        self.fixture.driver()
    }

    #[scenario]
    pub fn establish_owner_rejects_second_owner(&mut self) {
        let driver = self.driver();

        driver
            .establish_owner(
                OwnerAddress::new("lee@example.com"),
                SetupSecret::new(SETUP_SECRET),
            )
            .unwrap();

        let result = driver.establish_owner(
            OwnerAddress::new("jo@example.com"),
            SetupSecret::new(SETUP_SECRET),
        );

        assert_eq!(result, Err(OwnerError::OwnerExists));
        assert_eq!(driver.read_owner().email, "lee@example.com");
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
    F::Driver: OwnerService,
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
- The spec adds `F::Driver: OwnerService`. The fixture stays reusable.
- Mode 1 holds the driver. Mode 2 borrows the fixture.
- `catch_unwind` runs `shutdown` on failure. `resume_unwind` keeps the failure visible.
- The scenario methods are normal Rust. The editor type-checks them.
